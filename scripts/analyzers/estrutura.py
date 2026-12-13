"""Per-norm structural numbering, LC 95 formatting, and duplicate/gap detectors."""

from __future__ import annotations

import re

from scripts.analyze import (
    LC95_EFFECTIVE_DATE,
    Achado,
    EvidenciaFonte,
    _find_dups,
    _scope_label,
    _try_append_structural_slice,
    catalog_field_evidence,
    decode_lc95_article_heading_strict,
    decode_sanction_date_strict,
    text_span_evidence,
    verify_coexistencia_paragrafo_unico_strict,
    verify_duplicado_recorte_strict,
    verify_paragrafo_unico_numerado_strict,
    verify_salto_recorte_strict,
)
from scripts.analyzers.context import CorpusContext
from scripts.desig import (
    decode_alinea,
    decode_artigo,
    decode_inciso,
    decode_paragrafo,
    roman_to_int,
)
from scripts.parse_norma import (
    _INCISO_AMBIGUOUS_PROSE,
    RE_ALINEA_HEAD,
    RE_ARTIGO_HEAD,
    RE_ARTIGO_REF_LINE,
    RE_ARTIGO_WRAPPED_CITATION,
    RE_INCISO_HEAD,
    RE_PARAGRAFO_HEAD,
    RE_PARAGRAFO_HEAD_FEM,
    ParsedArtigoOccurrence,
    ParsedNorma,
    TextSpan,
)
from scripts.sources.sapl import NormaMeta

_HEADING_RE_BY_TYPE = {
    "artigo": RE_ARTIGO_HEAD,
    "paragrafo": RE_PARAGRAFO_HEAD,
    "inciso": RE_INCISO_HEAD,
    "alinea": RE_ALINEA_HEAD,
}
_RE_ART_LINE_CANDIDATE = re.compile(
    r"(?m)^[ \t]*\.?[ \t]*(?:Artigo|Art|Ar)[.,]?[ \t]*(\d{1,4})"
    r"(?:\s*\.?\s*[º°o])?(?:-[A-Z](?![A-Za-zÀ-ÖØ-öø-ÿ]))?"
    r"(?:[\s.,\-–—]|(?<=[º°])[A-ZÀ-Ú])"
)
_RE_ART_MIDLINE_CANDIDATE = re.compile(
    r"[ \t]{2,}(?:Artigo|Art)\.?[ \t]*(\d{1,4})(?:\s*\.?[º°])?"
    r"(?:-[A-Z](?![A-Za-zÀ-ÖØ-öø-ÿ]))?"
    r"(?:(?P<dash>\s*[-–—]\s+[A-ZÀ-Ú])|\s*\.\s+[A-ZÀ-Ú]|\s+[A-ZÀ-Ú])"
)
_RE_ART_INLINE_REF_LEAD = re.compile(
    r"\b(?:d[oa]s?|n[oa]s?|a[oa]s?|pel[oa]s?|conforme)\s*$",
    re.IGNORECASE,
)
_RE_ART_INLINE_REF_TAIL = re.compile(
    r"^[\s,]*(?:(?:Par\.?|§|inciso|al[íi]nea|[IVXLCDM]+\s*,)\s*)*"
    r"(?:d[ao]\s+(?:Constitui[çc][ãa]o|Lei|Decreto|C[óo]digo|Estatuto|LRF)|desta\s+Lei)\b",
    re.IGNORECASE,
)
_RE_CLOSING_HEADING_ELIDED = re.compile(
    r"^\s*(?:Artigo|Art\.?)\s*\d+[º°o]?(?:-[A-Z])?\s*"
    r"(?:[-–—.]\s*)?(?:\.{3,}|…|\(\.\.\.\)|\[…\]|\[\.\.\.\])\s*$",
    re.IGNORECASE,
)
_RE_PAR_LINE_CANDIDATE = re.compile(
    r"(?m)^[ \t]*\.?[ \t]*§[ \t]*(\d{1,3})"
    r"(?:\s*[º°ªo])?(?:-[A-Z](?![A-Za-zÀ-ÖØ-öø-ÿ]))?"
    r"(?:[\s.\-–—]|(?<=[º°ª])[A-ZÀ-Ú])"
)
_RE_PAR_MIDLINE_CANDIDATE = re.compile(
    r"[ \t]{2,}§[ \t]*(\d{1,3})(?:\s*[º°ª])?(?:[\s.\-–—]|(?<=[º°ª])[A-ZÀ-Ú])"
)
_RE_PAR_REF_TAIL = re.compile(r"^[\s,]*(?:d[oa]s?|dest[ea]s?)\b", re.IGNORECASE)
_RE_INC_LINE_CANDIDATE = re.compile(
    r"(?m)^[ \t]*([IVXLCDMivxlcdm|]{1,15}|H[lI]{1,4})"
    r"(?:-[A-Z](?![A-Za-zÀ-ÖØ-öø-ÿ]))?[ \t]*([-–—.)])(?=\s|$)"
)
_RE_ALI_LINE_CANDIDATE = re.compile(
    r"(?m)^[ \t]*([a-z])(?:-[A-Z](?![A-Za-zÀ-ÖØ-öø-ÿ]))?\)\.?(?=\s|$)"
)


def _iter_bounded_gap_pairs(items: list, max_step: int = 10) -> list[tuple]:
    """Return consecutive item pairs whose designations form a bounded gap."""
    seq = [it.desig for it in items]
    if len(seq) < 2 or (seq[0] // 100) != 1:
        return []
    pairs: list[tuple] = []
    for i in range(len(seq) - 1):
        na, nb = seq[i] // 100, seq[i + 1] // 100
        prev_n = (seq[i - 1] // 100) if i > 0 else 0
        next_n = (seq[i + 2] // 100) if i + 2 < len(seq) else 0
        if (prev_n and na < prev_n) or (next_n and next_n < nb):
            continue
        if na >= 1 and nb > na + 1 and (nb - na) <= max_step:
            pairs.append((items[i], items[i + 1]))
    return pairs


def _gap_interval_slices(
    text: str, tipo: str, a_span: TextSpan | None, end_pos: int | None
) -> tuple[str, str]:
    """Return (lines_slice, mid_slice) strictly between start span and end_pos."""
    if a_span is None or end_pos is None or end_pos <= a_span.inicio:
        return "", ""
    line_start_a = text.rfind("\n", 0, a_span.inicio) + 1
    m0 = _HEADING_RE_BY_TYPE[tipo].match(text, line_start_a)
    if m0 is None and tipo == "paragrafo":
        m0 = RE_PARAGRAFO_HEAD_FEM.match(text, line_start_a)
    mid_start = m0.end() if m0 is not None and m0.end() > a_span.inicio else a_span.fim
    mid_slice = text[mid_start:end_pos] if mid_start < end_pos else ""
    line_start = (
        a_span.fim + 1
        if a_span.fim < len(text) and text[a_span.fim] == "\n"
        else a_span.fim
    )
    lines_slice = text[line_start:end_pos] if line_start < end_pos else ""
    return lines_slice, mid_slice


def _has_paragraph_candidate(
    lines_slice: str, mid_slice: str, min_num: int, max_num: int | None
) -> bool:
    for pattern, chunk in (
        (_RE_PAR_LINE_CANDIDATE, lines_slice),
        (_RE_PAR_MIDLINE_CANDIDATE, mid_slice),
    ):
        for m in pattern.finditer(chunk):
            n = int(m.group(1))
            if n < min_num or (max_num is not None and n > max_num):
                continue
            if _RE_PAR_REF_TAIL.match(chunk[m.end() : m.end() + 24]):
                continue
            return True
    return False


def _has_gap_counterevidence(
    text: str,
    tipo: str,
    a_span: TextSpan | None,
    b_span: TextSpan | None,
    a_desig: int,
    b_desig: int,
) -> bool:
    """Return True if the source interval between endpoints contains a plausible intermediate heading."""
    na, nb = a_desig // 100, b_desig // 100
    if nb <= na + 1:
        return False
    lines_slice, mid_slice = _gap_interval_slices(
        text, tipo, a_span, b_span.inicio if b_span is not None else None
    )
    if not lines_slice and not mid_slice:
        return False

    if tipo == "artigo":
        for m in _RE_ART_LINE_CANDIDATE.finditer(lines_slice):
            n = int(m.group(1))
            if not (na < n < nb):
                continue
            line_end = lines_slice.find("\n", m.start())
            full_line = lines_slice[
                m.start() : (line_end if line_end != -1 else len(lines_slice))
            ]
            if RE_ARTIGO_REF_LINE.match(full_line) or RE_ARTIGO_WRAPPED_CITATION.match(
                full_line
            ):
                continue
            if _RE_ART_INLINE_REF_TAIL.match(lines_slice[m.end() : m.end() + 48]):
                continue
            return True
        for m in _RE_ART_MIDLINE_CANDIDATE.finditer(mid_slice):
            if not (na < int(m.group(1)) < nb):
                continue
            if _RE_ART_INLINE_REF_TAIL.match(mid_slice[m.end() : m.end() + 48]):
                continue
            if not m.group("dash") and _RE_ART_INLINE_REF_LEAD.search(
                mid_slice[max(0, m.start() - 24) : m.start()]
            ):
                continue
            return True
        return False

    if tipo == "paragrafo":
        return _has_paragraph_candidate(lines_slice, mid_slice, na + 1, nb - 1)

    if tipo == "inciso":
        for m in _RE_INC_LINE_CANDIDATE.finditer(lines_slice):
            tok = m.group(1)
            delim = m.group(2)
            if delim == ")" and len(tok) == 1:
                continue
            if len(tok) == 1 and tok.islower() and delim == ".":
                continue
            if tok in _INCISO_AMBIGUOUS_PROSE:
                continue
            if tok.startswith("H"):
                tail = tok[1:].replace("l", "I").upper()
                candidates = ("I" + tail, "II" + tail)
            else:
                norm = tok.replace("l", "I").replace("|", "I").upper()
                candidates = (
                    (norm, tok.replace("l", "II").replace("|", "I").upper())
                    if "l" in tok
                    else (norm,)
                )
            for cand in candidates:
                val = roman_to_int(cand, strict=True)
                if val is not None and na < val < nb:
                    return True
        return False

    if tipo == "alinea":
        for m in _RE_ALI_LINE_CANDIDATE.finditer(lines_slice):
            n = ord(m.group(1)) - ord("a") + 1
            if na < n < nb:
                return True
        return False

    return False


def _has_lone_paragraph_counterevidence(text: str, occ: ParsedArtigoOccurrence) -> bool:
    """Return True if a lone-§ 1º candidate is truncated at its closing boundary or contains § 2+."""
    if occ.closing_boundary_span is not None:
        closing_line = text[
            occ.closing_boundary_span.inicio : occ.closing_boundary_span.fim
        ]
        if _RE_CLOSING_HEADING_ELIDED.match(closing_line):
            return True
    occ_end = (
        occ.closing_boundary_span.inicio
        if occ.closing_boundary_span is not None
        else len(text)
    )
    lines_slice, mid_slice = _gap_interval_slices(text, "artigo", occ.span, occ_end)
    return _has_paragraph_candidate(lines_slice, mid_slice, min_num=2, max_num=None)


def analyze_paragrafo_unico_com_numerado(
    meta: NormaMeta,
    parsed: ParsedNorma,
    label_origem: str,
    achados: list[Achado],
) -> None:
    """Detect LC 95/1998 art. 10, II coexistence of Parágrafo único and numbered §."""
    if parsed.has_consolidated_history:
        return
    for art in parsed.artigos:
        if art.revogado:
            continue
        active_pars = sorted(
            {p for p in art.paragrafos if p not in art.paragrafos_revogados}
        )
        if 1 in active_pars and any(p >= 100 for p in active_pars):
            evidencias: list[EvidenciaFonte] = []
            if art.span is not None:
                evidencias.append(
                    text_span_evidence(meta, parsed, art.span, "artigo_conflitante")
                )
            evidencias.append(
                text_span_evidence(
                    meta, parsed, art.paragrafo_spans.get(1), "paragrafo_unico"
                )
            )
            for p in active_pars:
                if p >= 100 and p in art.paragrafo_spans:
                    evidencias.append(
                        text_span_evidence(
                            meta, parsed, art.paragrafo_spans[p], "paragrafo_numerado"
                        )
                    )
            trecho = " | ".join(ev.trecho_exato for ev in evidencias[:3])
            extracao_mode = "nao_verificada"
            for occ in parsed.artigo_ocorrencias:
                if occ.desig != art.desig or occ.span is None:
                    continue
                occ_end = (
                    occ.closing_boundary_span.inicio
                    if occ.closing_boundary_span is not None
                    else len(parsed._source_text)
                )
                while (
                    occ_end > occ.span.inicio
                    and parsed._source_text[occ_end - 1].isspace()
                ):
                    occ_end -= 1
                extracao_mode = _try_append_structural_slice(
                    meta,
                    parsed,
                    evidencias,
                    occ.span.inicio,
                    occ_end,
                    lambda q, ps=active_pars: (
                        verify_coexistencia_paragrafo_unico_strict(q, ps)
                    ),
                )
                if extracao_mode == "verificada_no_kernel":
                    break
            achados.append(
                Achado(
                    prefixo="par_conf",
                    categoria="paragrafo_unico_com_numerado",
                    grau="certo",
                    urn_origem=meta.urn,
                    norma_origem=label_origem,
                    url_origem=meta.url_norma,
                    urn_alvo=meta.urn,
                    norma_alvo=label_origem,
                    url_alvo=meta.url_norma,
                    artigo=art.desig,
                    paragrafo=1,
                    detalhe=f"{decode_artigo(art.desig)} declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)",
                    trecho=trecho,
                    payload={"paragrafos": active_pars},
                    evidencias=evidencias,
                    extracao=extracao_mode,
                )
            )


def analyze_norma_estrutura(
    ctx: CorpusContext,
    meta: NormaMeta,
    parsed: ParsedNorma,
    label_origem: str,
    data_sancao_int: int | None,
    achados: list[Achado],
) -> None:
    """Run duplicate article numbering and post-LC 95 formatting/numbering checks."""
    urn_source_ids = ctx.urn_source_ids

    # 2. Duplicate article numbering (skip consolidated texts, double-scanned PDFs, and OCR misreads)
    dups: list[int] = []
    mono_ordem_spans: list[tuple[int, TextSpan]] = []
    if not parsed.has_consolidated_history and not parsed.has_duplicate_scan:
        ordem_pairs = parsed.artigos_ordem_spans
        ordem = [d for d, _ in ordem_pairs]
        filtered_pairs: list[tuple[int, TextSpan]] = []
        for idx, (desig, sp) in enumerate(ordem_pairs):
            n = desig // 100
            prev_n = (ordem[idx - 1] // 100) if idx > 0 else 0
            next_n = (ordem[idx + 1] // 100) if idx + 1 < len(ordem) else 0
            is_ocr_misread = False
            if (desig % 100) == 0:
                if n >= 10 and (n % 10) in (0, 2, 8, 9):
                    base = n // 10
                    if (prev_n and base == prev_n + 1) or (
                        next_n and base == next_n - 1
                    ):
                        is_ocr_misread = True
                    elif idx == 0 and base in (1, 4) and next_n and next_n <= 5:
                        is_ocr_misread = True
                if prev_n > 0 and next_n == prev_n + 2 and n != prev_n + 1:
                    is_ocr_misread = True
            if not is_ocr_misread:
                filtered_pairs.append((desig, sp))
        for idx, (desig, sp) in enumerate(filtered_pairs):
            n = desig // 100
            prev_n = (filtered_pairs[idx - 1][0] // 100) if idx > 0 else 0
            next_n = (
                (filtered_pairs[idx + 1][0] // 100)
                if idx + 1 < len(filtered_pairs)
                else 0
            )
            if (prev_n and n < prev_n) or (next_n and n > next_n):
                continue
            mono_ordem_spans.append((desig, sp))
        mono_ordem = [d for d, _ in mono_ordem_spans]
        all_desigs = set(parsed.artigos_ordem)
        dups = [
            desig
            for desig in _find_dups(mono_ordem)
            if (desig // 100) <= 1 or (((desig // 100) - 1) * 100) in all_desigs
        ]
        ordem_for_lean = mono_ordem
    else:
        ordem_for_lean = parsed.artigos_ordem
    if dups:
        dup_set = set(dups)
        dup_spans = [sp for d, sp in mono_ordem_spans if d in dup_set]
        evidencias = [
            text_span_evidence(meta, parsed, sp, "artigo_duplicado") for sp in dup_spans
        ]
        trecho = " | ".join(ev.trecho_exato for ev in evidencias[:3])
        extracao_mode = _try_append_structural_slice(
            meta,
            parsed,
            evidencias,
            min((sp.inicio for sp in dup_spans), default=None),
            max((sp.fim for sp in dup_spans), default=None),
            lambda q, ds=dups: verify_duplicado_recorte_strict(q, "artigo", ds),
        )
        achados.append(
            Achado(
                prefixo="dup",
                categoria="numeracao_duplicada",
                grau="provavel",
                urn_origem=meta.urn,
                norma_origem=label_origem,
                url_origem=meta.url_norma,
                urn_alvo=meta.urn,
                norma_alvo=label_origem,
                url_alvo=meta.url_norma,
                artigo=dups[0],
                paragrafo=0,
                detalhe=f"Artigo duplicado: {', '.join(decode_artigo(d) for d in dups)}",
                trecho=trecho,
                payload={"artigos_ordem": ordem_for_lean, "duplicados": dups},
                evidencias=evidencias,
                extracao=extracao_mode,
            )
        )

    # 2b. Expanded LC 95/1998 numbering & formatting checks (post-LC 95 norms with known date, confidence-gated)
    post_lc95 = data_sancao_int is not None and data_sancao_int >= LC95_EFFECTIVE_DATE
    clean_lc95_norm = (
        post_lc95
        and not parsed.has_consolidated_history
        and not parsed.has_duplicate_scan
        and not parsed.has_ocr_noise
    )
    if not clean_lc95_norm:
        return

    occs = parsed.artigo_ocorrencias

    # 2b.1 Article ordinal/cardinal formatting and Art. prefix (LC 95/1998, art. 10, I)
    seen_fmt: set[tuple[int, bool, bool]] = set()
    for occ in occs:
        if occ.suspect_ocr or occ.has_ocr_noise or occ.numero == 0:
            continue
        valid_fmt = occ.usa_prefixo_art and (
            (occ.numero <= 9 and occ.usa_ordinal)
            or (occ.numero >= 10 and not occ.usa_ordinal)
        )
        if valid_fmt:
            continue
        fmt_key = (occ.desig, occ.usa_prefixo_art, occ.usa_ordinal)
        if fmt_key in seen_fmt:
            continue
        seen_fmt.add(fmt_key)
        if not occ.usa_prefixo_art:
            detalhe_fmt = (
                f"{occ.raw_head}: LC 95/1998, art. 10, I prevê a abreviatura 'Art.' "
                f"em vez de '{occ.prefix}'"
            )
        elif occ.numero <= 9:
            detalhe_fmt = f"{occ.raw_head}: LC 95/1998, art. 10, I prevê numeração ordinal até o 9º"
        else:
            detalhe_fmt = f"{occ.raw_head}: LC 95/1998, art. 10, I prevê numeração cardinal a partir do 10"
        evidencias_fmt: list[EvidenciaFonte] = []
        if occ.span is not None:
            evidencias_fmt.append(
                text_span_evidence(meta, parsed, occ.span, "artigo_formatacao")
            )
        sancao_ev = catalog_field_evidence(meta, "data", "metadado_sancao")
        evidencias_fmt.append(sancao_ev)
        decoded_head = (
            decode_lc95_article_heading_strict(evidencias_fmt[0].trecho_exato)
            if occ.span is not None
            else None
        )
        decoded_sancao = decode_sanction_date_strict(sancao_ev.trecho_exato)
        unambiguous_urn = len(urn_source_ids.get(meta.urn, ())) == 1
        extracao_fmt = (
            "verificada_no_kernel"
            if (
                unambiguous_urn
                and occ.span is not None
                and decoded_head == (occ.numero, occ.usa_prefixo_art, occ.usa_ordinal)
                and decoded_sancao == data_sancao_int
                and decoded_sancao is not None
                and decoded_sancao >= LC95_EFFECTIVE_DATE
            )
            else "nao_verificada"
        )
        achados.append(
            Achado(
                prefixo="fmt_art",
                categoria="formatacao_artigo_lc95",
                grau="provavel",
                urn_origem=meta.urn,
                norma_origem=label_origem,
                url_origem=meta.url_norma,
                urn_alvo=meta.urn,
                norma_alvo=label_origem,
                url_alvo=meta.url_norma,
                artigo=occ.desig,
                paragrafo=0,
                detalhe=detalhe_fmt,
                trecho=occ.snippet,
                payload={
                    "numero": occ.numero,
                    "usa_prefixo_art": occ.usa_prefixo_art,
                    "usa_ordinal": occ.usa_ordinal,
                    "data_sancao": data_sancao_int,
                },
                evidencias=evidencias_fmt,
                extracao=extracao_fmt,
            )
        )

    # 2b.2 Bounded forward article gaps (adjacent increasing base pairs with trusted endpoints)
    if (
        not parsed.has_unparsed_artigo
        and not parsed.has_truncation
        and not parsed.anexos_opacos
        and len(occs) >= 2
        and occs[0].numero == 1
        and not occs[0].suspect_ocr
    ):
        art_seq = [o.desig for o in occs]
        for i in range(len(occs) - 1):
            a_occ, b_occ = occs[i], occs[i + 1]
            if (
                a_occ.suspect_ocr
                or b_occ.suspect_ocr
                or a_occ.has_truncation
                or a_occ.has_amendment_block
                or a_occ.has_ocr_noise
                or b_occ.has_ocr_noise
            ):
                continue
            na, nb = a_occ.desig // 100, b_occ.desig // 100
            prev_n = (occs[i - 1].desig // 100) if i > 0 else 0
            next_n = (occs[i + 2].desig // 100) if i + 2 < len(occs) else 0
            if (prev_n and na < prev_n) or (next_n and next_n < nb):
                continue
            if na >= 1 and nb > na + 1 and (nb - na) <= 20:
                gap_art_evs = [
                    ev
                    for ev in (
                        text_span_evidence(meta, parsed, a_occ.span, "artigo_anterior")
                        if a_occ.span is not None
                        else None,
                        text_span_evidence(meta, parsed, b_occ.span, "artigo_posterior")
                        if b_occ.span is not None
                        else None,
                    )
                    if ev is not None
                ]
                extracao_mode = _try_append_structural_slice(
                    meta,
                    parsed,
                    gap_art_evs,
                    a_occ.span.inicio if a_occ.span is not None else None,
                    b_occ.span.fim if b_occ.span is not None else None,
                    lambda q, a=a_occ.desig, b=b_occ.desig: verify_salto_recorte_strict(
                        q, "artigo", a, b
                    ),
                )
                # Screen unverified fallbacks for source counterevidence;
                # changing what an accepted structural slice establishes requires a verifier/baseline review.
                if extracao_mode == "nao_verificada" and _has_gap_counterevidence(
                    parsed._source_text,
                    "artigo",
                    a_occ.span,
                    b_occ.span,
                    a_occ.desig,
                    b_occ.desig,
                ):
                    continue
                achados.append(
                    Achado(
                        prefixo="salto_art",
                        categoria="salto_numeracao_artigo",
                        grau="provavel",
                        urn_origem=meta.urn,
                        norma_origem=label_origem,
                        url_origem=meta.url_norma,
                        urn_alvo=meta.urn,
                        norma_alvo=label_origem,
                        url_alvo=meta.url_norma,
                        artigo=b_occ.desig,
                        paragrafo=0,
                        detalhe=(
                            f"Salto na numeração de artigos: {decode_artigo(a_occ.desig)} "
                            f"seguido de {decode_artigo(b_occ.desig)}"
                        ),
                        trecho=b_occ.snippet,
                        payload={
                            "sequencia": art_seq,
                            "anterior": a_occ.desig,
                            "posterior": b_occ.desig,
                        },
                        evidencias=gap_art_evs,
                        extracao=extracao_mode,
                    )
                )

    # 2b.3 Per-occurrence child checks: lone § 1º, paragraph/inciso/alínea duplicates & gaps
    for occ in occs:
        if occ.has_ocr_noise or occ.has_amendment_block:
            continue

        # Lone numbered paragraph (LC 95/1998, art. 10, II)
        if (
            not occ.revogado
            and not occ.has_unparsed_paragrafo
            and not occ.has_truncation
        ):
            ativos = [p.desig for p in occ.paragrafos if not p.revogado]
            revogados = [p.desig for p in occ.paragrafos if p.revogado]
            if not revogados and (1 not in ativos) and ativos == [100]:
                lone_par_evs = (
                    [
                        text_span_evidence(
                            meta, parsed, occ.paragrafos[0].span, "paragrafo_isolado"
                        )
                    ]
                    if occ.paragrafos[0].span is not None
                    else []
                )
                extracao_mode = _try_append_structural_slice(
                    meta,
                    parsed,
                    lone_par_evs,
                    occ.span.inicio if occ.span is not None else None,
                    occ.closing_boundary_span.fim
                    if occ.closing_boundary_span is not None
                    else None,
                    lambda q, art_d=occ.desig: verify_paragrafo_unico_numerado_strict(
                        q, art_d
                    ),
                )
                if not (
                    extracao_mode == "nao_verificada"
                    and _has_lone_paragraph_counterevidence(parsed._source_text, occ)
                ):
                    achados.append(
                        Achado(
                            prefixo="par_isolado",
                            categoria="paragrafo_unico_numerado",
                            grau="provavel",
                            urn_origem=meta.urn,
                            norma_origem=label_origem,
                            url_origem=meta.url_norma,
                            urn_alvo=meta.urn,
                            norma_alvo=label_origem,
                            url_alvo=meta.url_norma,
                            artigo=occ.desig,
                            paragrafo=100,
                            detalhe=(
                                f"{decode_artigo(occ.desig)} possui apenas § 1º; "
                                f"LC 95/1998, art. 10, II prevê 'Parágrafo único'"
                            ),
                            trecho=occ.paragrafos[0].snippet,
                            payload={"ativos": ativos, "revogados": revogados},
                            evidencias=lone_par_evs,
                            extracao=extracao_mode,
                        )
                    )

        # Sibling paragraph duplicates & gaps (numbered paragraphs only; include revoked slots)
        num_par_occs = [p for p in occ.paragrafos if p.desig >= 100]
        num_pars = [p.desig for p in num_par_occs]
        par_dups = _find_dups(num_pars)
        if par_dups:
            dup_par_evs = [
                text_span_evidence(meta, parsed, p.span, f"paragrafo_duplicado_{i + 1}")
                for i, p in enumerate(
                    p
                    for p in num_par_occs
                    if p.desig == par_dups[0] and p.span is not None
                )
            ]
            all_dup_par_spans = [
                p.span
                for p in num_par_occs
                if p.desig in set(par_dups) and p.span is not None
            ]
            extracao_mode = _try_append_structural_slice(
                meta,
                parsed,
                dup_par_evs,
                min((sp.inicio for sp in all_dup_par_spans), default=None),
                max((sp.fim for sp in all_dup_par_spans), default=None),
                lambda q, ds=par_dups: verify_duplicado_recorte_strict(
                    q, "paragrafo", ds
                ),
            )
            achados.append(
                Achado(
                    prefixo="par_dup",
                    categoria="paragrafo_duplicado",
                    grau="provavel",
                    urn_origem=meta.urn,
                    norma_origem=label_origem,
                    url_origem=meta.url_norma,
                    urn_alvo=meta.urn,
                    norma_alvo=label_origem,
                    url_alvo=meta.url_norma,
                    artigo=occ.desig,
                    paragrafo=par_dups[0],
                    detalhe=(
                        f"Parágrafo duplicado em {decode_artigo(occ.desig)}: "
                        f"{', '.join(decode_paragrafo(d) for d in par_dups)}"
                    ),
                    trecho=occ.snippet,
                    payload={"sequencia": num_pars, "duplicados": par_dups},
                    evidencias=dup_par_evs,
                    extracao=extracao_mode,
                )
            )

        if (
            not occ.has_unparsed_paragrafo
            and not occ.has_truncation
            and not parsed.has_truncation
        ):
            for p1, p2 in _iter_bounded_gap_pairs(num_par_occs, max_step=10):
                a, b = p1.desig, p2.desig
                gap_par_evs: list[EvidenciaFonte] = []
                gap_par_start: int | None = None
                gap_par_end: int | None = None
                if p1.span is not None:
                    gap_par_evs.append(
                        text_span_evidence(meta, parsed, p1.span, "paragrafo_anterior")
                    )
                    gap_par_start = p1.span.inicio
                if p2.span is not None:
                    gap_par_evs.append(
                        text_span_evidence(meta, parsed, p2.span, "paragrafo_posterior")
                    )
                    gap_par_end = p2.span.fim
                extracao_mode = _try_append_structural_slice(
                    meta,
                    parsed,
                    gap_par_evs,
                    gap_par_start,
                    gap_par_end,
                    lambda q, ant=a, post=b: verify_salto_recorte_strict(
                        q, "paragrafo", ant, post
                    ),
                )
                if extracao_mode == "nao_verificada" and _has_gap_counterevidence(
                    parsed._source_text, "paragrafo", p1.span, p2.span, a, b
                ):
                    continue
                achados.append(
                    Achado(
                        prefixo="salto_par",
                        categoria="salto_numeracao_paragrafo",
                        grau="provavel",
                        urn_origem=meta.urn,
                        norma_origem=label_origem,
                        url_origem=meta.url_norma,
                        urn_alvo=meta.urn,
                        norma_alvo=label_origem,
                        url_alvo=meta.url_norma,
                        artigo=occ.desig,
                        paragrafo=b,
                        detalhe=(
                            f"Salto na numeração de parágrafos em {decode_artigo(occ.desig)}: "
                            f"{decode_paragrafo(a)} seguido de {decode_paragrafo(b)}"
                        ),
                        trecho=occ.snippet,
                        payload={"sequencia": num_pars, "anterior": a, "posterior": b},
                        evidencias=gap_par_evs,
                        extracao=extracao_mode,
                    )
                )

        # Inciso scopes: article caput + each paragraph separately
        inciso_scopes = [
            (
                0,
                occ.incisos,
                occ.has_unparsed_inciso,
                occ.has_truncation,
                occ.has_ocr_noise,
                occ.snippet,
            )
        ]
        for par in occ.paragrafos:
            inciso_scopes.append(
                (
                    par.desig,
                    par.incisos,
                    par.has_unparsed_inciso,
                    par.has_truncation,
                    par.has_ocr_noise,
                    par.snippet,
                )
            )

        for (
            par_desig,
            scope_incs,
            scope_unparsed,
            scope_trunc,
            scope_ocr,
            scope_snip,
        ) in inciso_scopes:
            if scope_ocr:
                continue
            inc_seq = [inc.desig for inc in scope_incs]
            scope_str = _scope_label(occ.desig, par_desig)

            inc_dups = _find_dups(inc_seq)
            if inc_dups:
                dup_inc_evs = [
                    text_span_evidence(
                        meta, parsed, inc.span, f"inciso_duplicado_{i + 1}"
                    )
                    for i, inc in enumerate(
                        inc
                        for inc in scope_incs
                        if inc.desig == inc_dups[0] and inc.span is not None
                    )
                ]
                all_dup_inc_spans = [
                    inc.span
                    for inc in scope_incs
                    if inc.desig in set(inc_dups) and inc.span is not None
                ]
                extracao_mode = _try_append_structural_slice(
                    meta,
                    parsed,
                    dup_inc_evs,
                    min((sp.inicio for sp in all_dup_inc_spans), default=None),
                    max((sp.fim for sp in all_dup_inc_spans), default=None),
                    lambda q, ds=inc_dups: verify_duplicado_recorte_strict(
                        q, "inciso", ds
                    ),
                )
                achados.append(
                    Achado(
                        prefixo="inc_dup",
                        categoria="inciso_duplicado",
                        grau="provavel",
                        urn_origem=meta.urn,
                        norma_origem=label_origem,
                        url_origem=meta.url_norma,
                        urn_alvo=meta.urn,
                        norma_alvo=label_origem,
                        url_alvo=meta.url_norma,
                        artigo=occ.desig,
                        paragrafo=par_desig,
                        detalhe=(
                            f"Inciso duplicado em {scope_str}: "
                            f"{', '.join(decode_inciso(d) for d in inc_dups)}"
                        ),
                        trecho=scope_snip,
                        payload={"sequencia": inc_seq, "duplicados": inc_dups},
                        evidencias=dup_inc_evs,
                        extracao=extracao_mode,
                    )
                )

            if not scope_unparsed and not scope_trunc and not parsed.has_truncation:
                for i1, i2 in _iter_bounded_gap_pairs(scope_incs, max_step=10):
                    a, b = i1.desig, i2.desig
                    gap_inc_evs: list[EvidenciaFonte] = []
                    gap_inc_start: int | None = None
                    gap_inc_end: int | None = None
                    if i1.span is not None:
                        gap_inc_evs.append(
                            text_span_evidence(meta, parsed, i1.span, "inciso_anterior")
                        )
                        gap_inc_start = i1.span.inicio
                    if i2.span is not None:
                        gap_inc_evs.append(
                            text_span_evidence(
                                meta, parsed, i2.span, "inciso_posterior"
                            )
                        )
                        gap_inc_end = i2.span.fim
                    extracao_mode = _try_append_structural_slice(
                        meta,
                        parsed,
                        gap_inc_evs,
                        gap_inc_start,
                        gap_inc_end,
                        lambda q, ant=a, post=b: verify_salto_recorte_strict(
                            q, "inciso", ant, post
                        ),
                    )
                    if extracao_mode == "nao_verificada" and _has_gap_counterevidence(
                        parsed._source_text, "inciso", i1.span, i2.span, a, b
                    ):
                        continue
                    achados.append(
                        Achado(
                            prefixo="salto_inc",
                            categoria="salto_numeracao_inciso",
                            grau="provavel",
                            urn_origem=meta.urn,
                            norma_origem=label_origem,
                            url_origem=meta.url_norma,
                            urn_alvo=meta.urn,
                            norma_alvo=label_origem,
                            url_alvo=meta.url_norma,
                            artigo=occ.desig,
                            paragrafo=par_desig,
                            detalhe=(
                                f"Salto na numeração de incisos em {scope_str}: "
                                f"{decode_inciso(a)} seguido de {decode_inciso(b)}"
                            ),
                            trecho=scope_snip,
                            payload={
                                "sequencia": inc_seq,
                                "anterior": a,
                                "posterior": b,
                            },
                            evidencias=gap_inc_evs,
                            extracao=extracao_mode,
                        )
                    )

            # Alínea scopes: each inciso separately
            for inc in scope_incs:
                if inc.has_ocr_noise:
                    continue
                ali_seq = [al.desig for al in inc.alineas]
                inc_scope_str = _scope_label(occ.desig, par_desig, inc.desig)

                ali_dups = _find_dups(ali_seq)
                if ali_dups:
                    dup_ali_evs = [
                        text_span_evidence(
                            meta, parsed, al.span, f"alinea_duplicada_{i + 1}"
                        )
                        for i, al in enumerate(
                            al
                            for al in inc.alineas
                            if al.desig == ali_dups[0] and al.span is not None
                        )
                    ]
                    all_dup_ali_spans = [
                        al.span
                        for al in inc.alineas
                        if al.desig in set(ali_dups) and al.span is not None
                    ]
                    extracao_mode = _try_append_structural_slice(
                        meta,
                        parsed,
                        dup_ali_evs,
                        min((sp.inicio for sp in all_dup_ali_spans), default=None),
                        max((sp.fim for sp in all_dup_ali_spans), default=None),
                        lambda q, ds=ali_dups: verify_duplicado_recorte_strict(
                            q, "alinea", ds
                        ),
                    )
                    achados.append(
                        Achado(
                            prefixo="ali_dup",
                            categoria="alinea_duplicada",
                            grau="provavel",
                            urn_origem=meta.urn,
                            norma_origem=label_origem,
                            url_origem=meta.url_norma,
                            urn_alvo=meta.urn,
                            norma_alvo=label_origem,
                            url_alvo=meta.url_norma,
                            artigo=occ.desig,
                            paragrafo=par_desig,
                            detalhe=(
                                f"Alínea duplicada em {inc_scope_str}: "
                                f"{', '.join(decode_alinea(d) for d in ali_dups)}"
                            ),
                            trecho=inc.snippet,
                            payload={"sequencia": ali_seq, "duplicados": ali_dups},
                            evidencias=dup_ali_evs,
                            extracao=extracao_mode,
                        )
                    )

                if (
                    not inc.has_unparsed_alinea
                    and not inc.has_truncation
                    and not parsed.has_truncation
                ):
                    for a1, a2 in _iter_bounded_gap_pairs(inc.alineas, max_step=10):
                        a, b = a1.desig, a2.desig
                        gap_ali_evs: list[EvidenciaFonte] = []
                        gap_ali_start: int | None = None
                        gap_ali_end: int | None = None
                        if a1.span is not None:
                            gap_ali_evs.append(
                                text_span_evidence(
                                    meta, parsed, a1.span, "alinea_anterior"
                                )
                            )
                            gap_ali_start = a1.span.inicio
                        if a2.span is not None:
                            gap_ali_evs.append(
                                text_span_evidence(
                                    meta, parsed, a2.span, "alinea_posterior"
                                )
                            )
                            gap_ali_end = a2.span.fim
                        extracao_mode = _try_append_structural_slice(
                            meta,
                            parsed,
                            gap_ali_evs,
                            gap_ali_start,
                            gap_ali_end,
                            lambda q, ant=a, post=b: verify_salto_recorte_strict(
                                q, "alinea", ant, post
                            ),
                        )
                        if (
                            extracao_mode == "nao_verificada"
                            and _has_gap_counterevidence(
                                parsed._source_text, "alinea", a1.span, a2.span, a, b
                            )
                        ):
                            continue
                        achados.append(
                            Achado(
                                prefixo="salto_ali",
                                categoria="salto_numeracao_alinea",
                                grau="provavel",
                                urn_origem=meta.urn,
                                norma_origem=label_origem,
                                url_origem=meta.url_norma,
                                urn_alvo=meta.urn,
                                norma_alvo=label_origem,
                                url_alvo=meta.url_norma,
                                artigo=occ.desig,
                                paragrafo=par_desig,
                                detalhe=(
                                    f"Salto na numeração de alíneas em {inc_scope_str}: "
                                    f"{decode_alinea(a)} seguida de {decode_alinea(b)}"
                                ),
                                trecho=inc.snippet,
                                payload={
                                    "sequencia": ali_seq,
                                    "anterior": a,
                                    "posterior": b,
                                },
                                evidencias=gap_ali_evs,
                                extracao=extracao_mode,
                            )
                        )
