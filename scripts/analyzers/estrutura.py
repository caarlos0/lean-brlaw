"""Per-norm structural numbering, LC 95 formatting, and duplicate/gap detectors."""

from __future__ import annotations

import re
from typing import TypeVar

from scripts.analyze import (
    LC95_EFFECTIVE_DATE,
    Achado,
    EvidenciaFonte,
    _decode_inciso_heading_strict,
    _decode_paragraph_heading_strict,
    _find_dups,
    _is_norm_end_line_strict,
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
from scripts.extract_text import RE_CORRUPTED_ART_HEAD
from scripts.parse_norma import (
    _INCISO_AMBIGUOUS_PROSE,
    RE_ALINEA_HEAD,
    RE_ARTIGO_HEAD,
    RE_ARTIGO_REF_LINE,
    RE_ARTIGO_WRAPPED_CITATION,
    RE_BAD_PAR_HEAD,
    RE_INCISO_HEAD,
    RE_PARAGRAFO_HEAD,
    RE_PARAGRAFO_HEAD_FEM,
    RE_SEGUINTE_REDACAO,
    RE_TRUNCATION,
    ParsedArtigoOccurrence,
    ParsedNorma,
    TextSpan,
    _is_wrapped_child_heading,
)
from scripts.sources.sapl import NormaMeta

_HEADING_RE_BY_TYPE = {
    "artigo": RE_ARTIGO_HEAD,
    "paragrafo": RE_PARAGRAFO_HEAD,
    "inciso": RE_INCISO_HEAD,
    "alinea": RE_ALINEA_HEAD,
}
_RE_ART_LINE_CANDIDATE = re.compile(
    r"(?m)^[ \t]*(?:\.[ \t]*)?(?:Artigo|Art|Ar)[.,]?[ \t]*(\d{1,4})"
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
    r"(?m)^[ \t]*(?:\.[ \t]*)?§[ \t]*(\d{1,3})"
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
_RE_DISPLACED_DASH_INCISO_LINE = re.compile(
    r"^[ \t]*(?:\f[ \t]*)?(?P<roman>[IVXLCDM]{1,10})[ \t]+(?P<clause>[^\s\-–—\u2212.)][^\r\n\f]*)$"
)
_RE_STANDALONE_DASH_LINE = re.compile(r"^[ \t]*[-–—][ \t]*$")
_RE_STRUCTURAL_DIVISION_LINE = re.compile(
    r"^[ \t]*(?:T[ÍI]TULO|CAP[ÍI]TULO|SE[ÇC][ÃA]O|SUBSE[ÇC][ÃA]O|LIVRO)"
    r"[ \t]+[IVXLCDM\d]+[ \t]*(?:[-–—:]|$)",
    re.IGNORECASE,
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


def _has_ocr_corrupted_article_label_in_gap(
    text: str,
    a_span: TextSpan | None,
    b_span: TextSpan | None,
    a_desig: int,
    b_desig: int,
) -> bool:
    """Return True if a line-start OCR-corrupted article label (e.g. Ап. 16, Ar. 16) occupies the gap."""
    na, nb = a_desig // 100, b_desig // 100
    if nb <= na + 1:
        return False
    lines_slice, _ = _gap_interval_slices(
        text, "artigo", a_span, b_span.inicio if b_span is not None else None
    )
    if not lines_slice:
        return False
    for m in RE_CORRUPTED_ART_HEAD.finditer(lines_slice):
        n = int(m.group(1))
        if not (na < n < nb):
            continue
        if _RE_ART_INLINE_REF_TAIL.match(lines_slice[m.end() : m.end() + 48]):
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


_SpanItem = TypeVar("_SpanItem")

# Line-start unparsed article boundaries that end the parent scope
# (OCR-corrupted "Art." prefixes, unhyphenated suffixed articles like "Art. 6ºA",
# or bare suffixed article headings like "166-G.").
_RE_UNPARSED_ARTICLE_BOUNDARY = re.compile(
    r"(?:"
    r"^[ \t\u00a0]*(?:[^\w\s][^\w\n]{0,2}[ \t\u00a0]*)?(?:Art\s*,|Ar\.|Arm\.|АП\.)\s*\d+"
    r"|^[ \t\u00a0]*Art\.?\s*\d+\s*[º°o]?\s*[A-Z]\b"
    r"|^[ \t\u00a0]*(?:\|\s*)?\d{1,4}-[A-Z]\.(?:\s|$)"
    r")",
    re.MULTILINE,
)

# Mid-line article headings merged from two-column PDF layouts (e.g. "  Art. 12-D. Ficam").
_RE_MIDLINE_ARTICLE_BOUNDARY = re.compile(
    r"[ ]{2,}Art\.?\s*\d+(?:\s*[º°o])?(?:-[A-Z])?\s*(?:[.\-–—]\s*|\s+)[A-ZÁÉÍÓÚÂÊÔÃÕÇ]"
)

# Plural amendment introducer missed by the singular parser rule ("seguintes redações[:.]").
_RE_PLURAL_AMENDMENT_INTRODUCER = re.compile(
    r"seguintes\s+reda[çc][õo]es\s*[:.]",
    re.IGNORECASE,
)

# OCR-corrupted "§" paragraph headings such as "8 1º", "$ 1º", "$ 10.", "83º".
_RE_OCR_PARAGRAPH_BOUNDARY = re.compile(
    r"^\s*[^\w\n]{0,3}\s*(?:[8$]\s*\d{1,2}\s*[º°]|[8$]\s+\d{1,2}\.(?=\s+\S))",
    re.MULTILINE,
)

# OCR-corrupted Roman numeral incisos where "I" was read as "l" or "|" (e.g. "Il -", "Vl -").
_RE_OCR_INCISO_CANDIDATE = re.compile(
    r"^\s*([IVXLCDM|l]{1,8})\s*[-–—.]\s+\S",
    re.MULTILINE,
)

# Preceding line endings indicating a line-wrapped inline citation to "parágrafo único".
_RE_WRAPPED_PAR_UNICO_PREV = re.compile(
    r"(?:arts?\.?\s*\d+[º°o]?(?:-[A-Z])?\s*,|acresc(?:id[oa]s?|endo-se)\s+(?:do|da|de))\s*$",
    re.IGNORECASE,
)

# Article heading with a lowercase OCR suffix (e.g. "Art. 12-l." for "Art. 12-I.").
_RE_LOWERCASE_ARTICLE_SUFFIX = re.compile(
    r"^\s*(?i:Art\.?|Artigo)\s*\d+\s*[º°o]?\s*-[a-z]\b",
)

# Heading-line omissis markers ("..." or "(...)") characteristic of amended transcriptions.
_RE_HEADING_OMISSIS = re.compile(r"\(\.{2,}\)|\.{3,}")

# Enacting clauses that terminate an unquoted plural amendment block.
_RE_ENACTING_ARTICLE_HEAD = re.compile(
    r"(?:fica[mr]?\s+(?:alterad|revogad|acrescid)|esta\s+lei(?:\s+complementar)?\s+entra(?:r[áa])?\s+em\s+vigor)",
    re.IGNORECASE,
)

# Ambiguous single-letter ')' headings (e.g. "I)", "D)") that collide with alíneas or table options.
_RE_SINGLE_LETTER_PAREN_INCISO = re.compile(r"^\s*[IVXLCDM]\s*\)")


def _find_first_ocr_inciso_offset(text: str, start: int, end: int) -> int | None:
    """Return offset of the first OCR-corrupted inciso heading in text[start:end]."""
    for m in _RE_OCR_INCISO_CANDIDATE.finditer(text, start, end):
        tok = m.group(1)
        if "l" not in tok and "|" not in tok:
            continue
        norm = tok.replace("l", "I").replace("|", "I")
        if roman_to_int(norm, strict=True) is not None:
            return m.start()
    return None


def _first_scope_boundary(
    text: str,
    start: int,
    end: int,
    *,
    check_plural_amendment: bool = False,
    check_midline_article: bool = False,
    check_ocr_paragraph: bool = False,
    check_ocr_inciso: bool = False,
) -> int | None:
    """Return the earliest unparsed parent boundary offset in text[start:end]."""
    if start >= end:
        return None
    hits: list[int] = []
    m = _RE_UNPARSED_ARTICLE_BOUNDARY.search(text, start, end)
    if m is not None:
        hits.append(m.start())
    if check_plural_amendment:
        m = _RE_PLURAL_AMENDMENT_INTRODUCER.search(text, start, end)
        if m is not None:
            hits.append(m.start())
    if check_midline_article:
        m = _RE_MIDLINE_ARTICLE_BOUNDARY.search(text, start, end)
        if m is not None:
            hits.append(m.start())
    if check_ocr_paragraph:
        m = _RE_OCR_PARAGRAPH_BOUNDARY.search(text, start, end)
        if m is not None:
            hits.append(m.start())
    if check_ocr_inciso:
        off = _find_first_ocr_inciso_offset(text, start, end)
        if off is not None:
            hits.append(off)
    return min(hits) if hits else None


def _truncate_items_at_boundary(
    text: str,
    parent_end: int | None,
    items: list[_SpanItem],
    *,
    check_plural_amendment: bool = False,
    check_midline_article: bool = False,
    check_ocr_paragraph: bool = False,
    check_ocr_inciso: bool = False,
) -> list[_SpanItem]:
    """Keep only child items before the first unparsed parent boundary."""
    if not items or parent_end is None:
        return items
    last_end = max(
        (it.span.fim for it in items if getattr(it, "span", None) is not None),
        default=parent_end,
    )
    boundary = _first_scope_boundary(
        text,
        parent_end,
        last_end,
        check_plural_amendment=check_plural_amendment,
        check_midline_article=check_midline_article,
        check_ocr_paragraph=check_ocr_paragraph,
        check_ocr_inciso=check_ocr_inciso,
    )
    if boundary is None:
        return items
    return [
        it
        for it in items
        if getattr(it, "span", None) is None or it.span.inicio < boundary
    ]


def _has_interval_structural_boundary(
    text: str,
    mid_start: int,
    end_pos: int,
    lines: list[tuple[int, str]],
) -> bool:
    """Return True if a structural/parent boundary or truncation occurs inside an inciso gap."""
    mid_slice = text[mid_start:end_pos]
    if RE_TRUNCATION.search(mid_slice) or RE_SEGUINTE_REDACAO.search(mid_slice):
        return True
    if (
        _first_scope_boundary(
            text,
            mid_start,
            end_pos,
            check_plural_amendment=True,
            check_midline_article=True,
            check_ocr_paragraph=True,
        )
        is not None
    ):
        return True
    for line_pos, ln in lines:
        clean = ln.lstrip(" \t\f")
        if not clean:
            continue
        if _is_norm_end_line_strict(clean):
            return True
        am = RE_ARTIGO_HEAD.match(clean)
        if am is not None and not (
            RE_ARTIGO_REF_LINE.match(clean)
            or RE_ARTIGO_WRAPPED_CITATION.match(clean)
            or _RE_ART_INLINE_REF_TAIL.match(clean[am.end() : am.end() + 48])
        ):
            return True
        cm = RE_CORRUPTED_ART_HEAD.match(clean)
        if cm is not None and not _RE_ART_INLINE_REF_TAIL.match(
            clean[cm.end() : cm.end() + 48]
        ):
            return True
        head_abs = line_pos + (len(ln) - len(clean))
        pm = RE_PARAGRAFO_HEAD.match(clean)
        is_par_ref = (
            pm is not None
            and bool(pm.group(1))
            and bool(_RE_PAR_REF_TAIL.match(clean[pm.end() : pm.end() + 24]))
        )
        if (
            (pm is not None and not is_par_ref)
            or RE_PARAGRAFO_HEAD_FEM.match(clean) is not None
            or RE_BAD_PAR_HEAD.match(clean) is not None
            or _RE_STRUCTURAL_DIVISION_LINE.match(clean) is not None
        ) and not _is_wrapped_child_heading(text, head_abs, is_paragraph=True):
            return True
    return False


def _has_displaced_dash_inciso_run(
    text: str,
    a_span: TextSpan | None,
    b_span: TextSpan | None,
    a_desig: int,
    b_desig: int,
) -> bool:
    """Return True if the exact missing Roman inciso run appears with displaced next-line dashes."""
    na, nb = a_desig // 100, b_desig // 100
    if na < 1 or nb <= na + 1 or a_span is None or b_span is None:
        return False
    end_pos = b_span.inicio
    lines_slice, mid_slice = _gap_interval_slices(text, "inciso", a_span, end_pos)
    if not lines_slice or "\n" not in lines_slice:
        return False

    slice_start = end_pos - len(lines_slice)
    mid_start = end_pos - len(mid_slice)
    raw_lines = lines_slice.split("\n")
    lines: list[tuple[int, str]] = []
    pos = slice_start
    for raw in raw_lines[:-1]:
        ln = raw[:-1] if raw.endswith("\r") else raw
        lines.append((pos, ln))
        pos += len(raw) + 1

    if _has_interval_structural_boundary(text, mid_start, end_pos, lines):
        return False

    found: list[int] = []
    idx = 0
    while idx + 1 < len(lines):
        line_pos, ln = lines[idx]
        m = _RE_DISPLACED_DASH_INCISO_LINE.match(ln)
        if (
            m is not None
            and any(ch.isalnum() for ch in m.group("clause"))
            and (val := roman_to_int(m.group("roman"), strict=True)) is not None
            and _RE_STANDALONE_DASH_LINE.match(lines[idx + 1][1]) is not None
            and not _is_wrapped_child_heading(text, line_pos + m.start("roman"))
        ):
            found.append(val)
            idx += 2
            continue
        idx += 1

    return found == list(range(na + 1, nb))


def _is_wrapped_par_unico_citation(text: str, span: TextSpan | None) -> bool:
    """Return True when a Parágrafo único match continues an inline citation line."""
    if span is None or span.inicio <= 0:
        return False
    prev_text = text[: span.inicio].rstrip(" \t\r")
    if not prev_text.endswith("\n"):
        return False
    prev_line = prev_text.rstrip("\n").rsplit("\n", 1)[-1].strip()
    return bool(_RE_WRAPPED_PAR_UNICO_PREV.search(prev_line))


def _is_ambiguous_single_letter_paren_inciso(span: TextSpan | None) -> bool:
    """Return True when an inciso span is rejected as an ambiguous single-letter ')' heading."""
    if span is None:
        return False
    line = span.trecho_exato.splitlines()[0] if span.trecho_exato else ""
    return _decode_inciso_heading_strict(line) is None and bool(
        _RE_SINGLE_LETTER_PAREN_INCISO.match(line)
    )


def _build_dup_evidence_and_verify(
    meta: NormaMeta,
    parsed: ParsedNorma,
    items: list,
    dups: list[int],
    tipo: str,
    papel_prefix: str,
) -> tuple[list[EvidenciaFonte], str]:
    """Build duplicate span evidences and run strict structural slice verification."""
    evs = [
        text_span_evidence(meta, parsed, it.span, f"{papel_prefix}_{i + 1}")
        for i, it in enumerate(
            it for it in items if it.desig == dups[0] and it.span is not None
        )
    ]
    dup_set = set(dups)
    all_spans = [it.span for it in items if it.desig in dup_set and it.span is not None]
    extracao = _try_append_structural_slice(
        meta,
        parsed,
        evs,
        min((sp.inicio for sp in all_spans), default=None),
        max((sp.fim for sp in all_spans), default=None),
        lambda q, t=tipo, ds=dups: verify_duplicado_recorte_strict(q, t, ds),
    )
    return evs, extracao


def _collect_active_coexistence_pars(
    src: str,
    occ_paragrafos: list,
    limit_offset: int,
) -> tuple[list[int], dict[int, TextSpan]]:
    """Collect active paragraph designations and spans before limit_offset."""
    par_spans: dict[int, TextSpan] = {}
    active_set: set[int] = set()
    for par in occ_paragrafos:
        if par.revogado:
            continue
        if par.span is not None and par.span.inicio >= limit_offset:
            continue
        desig = par.desig
        if par.span is not None:
            strict_d = _decode_paragraph_heading_strict(par.span.trecho_exato)
            if strict_d is not None:
                desig = strict_d
        if desig == 1 and _is_wrapped_par_unico_citation(src, par.span):
            continue
        active_set.add(desig)
        if par.span is not None and desig not in par_spans:
            par_spans[desig] = par.span
    return sorted(active_set), par_spans


def analyze_paragrafo_unico_com_numerado(
    meta: NormaMeta,
    parsed: ParsedNorma,
    label_origem: str,
    achados: list[Achado],
) -> None:
    """Detect LC 95/1998 art. 10, II coexistence of Parágrafo único and numbered §."""
    if parsed.has_consolidated_history:
        return
    src = parsed._source_text
    seen_artigos: set[int] = set()
    for occ in parsed.artigo_ocorrencias:
        if occ.revogado or occ.has_amendment_block or occ.desig in seen_artigos:
            continue
        if occ.span is None:
            continue
        if _RE_PLURAL_AMENDMENT_INTRODUCER.search(occ.span.trecho_exato):
            continue
        occ_end = (
            occ.closing_boundary_span.inicio
            if occ.closing_boundary_span is not None
            else len(src)
        )
        while occ_end > occ.span.inicio and src[occ_end - 1].isspace():
            occ_end -= 1
        boundary = _first_scope_boundary(
            src, occ.span.fim, occ_end, check_plural_amendment=True
        )
        limit_offset = min(occ_end, boundary) if boundary is not None else occ_end
        active_pars, par_spans = _collect_active_coexistence_pars(
            src, occ.paragrafos, limit_offset
        )
        if not (1 in active_pars and any(p >= 100 for p in active_pars)):
            continue

        slice_end = occ_end
        if boundary is not None and any(
            p.span is not None and p.span.inicio >= boundary for p in occ.paragrafos
        ):
            slice_end = boundary
            while slice_end > occ.span.inicio and src[slice_end - 1].isspace():
                slice_end -= 1

        def _build_coexistence(
            art_span: TextSpan,
            pars: list[int],
            spans: dict[int, TextSpan],
            end_off: int,
        ) -> tuple[list[EvidenciaFonte], str]:
            evs: list[EvidenciaFonte] = [
                text_span_evidence(meta, parsed, art_span, "artigo_conflitante"),
                text_span_evidence(meta, parsed, spans.get(1), "paragrafo_unico"),
                *(
                    text_span_evidence(meta, parsed, spans[p], "paragrafo_numerado")
                    for p in pars
                    if p >= 100 and p in spans
                ),
            ]
            mode = _try_append_structural_slice(
                meta,
                parsed,
                evs,
                art_span.inicio,
                end_off,
                lambda q, ps=pars: verify_coexistencia_paragrafo_unico_strict(q, ps),
            )
            return evs, mode

        evidencias, extracao_mode = _build_coexistence(
            occ.span, active_pars, par_spans, slice_end
        )
        # When strict verification fails, also check for mid-line two-column PDF
        # article boundaries so unverified cross-article merges are not emitted.
        if extracao_mode != "verificada_no_kernel":
            midline = _first_scope_boundary(
                src, occ.span.fim, slice_end, check_midline_article=True
            )
            if midline is not None:
                active_pars, par_spans = _collect_active_coexistence_pars(
                    src, occ.paragrafos, midline
                )
                if not (1 in active_pars and any(p >= 100 for p in active_pars)):
                    continue
                slice_end = midline
                while slice_end > occ.span.inicio and src[slice_end - 1].isspace():
                    slice_end -= 1
                evidencias, extracao_mode = _build_coexistence(
                    occ.span, active_pars, par_spans, slice_end
                )

        seen_artigos.add(occ.desig)
        trecho = " | ".join(ev.trecho_exato for ev in evidencias[:3])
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
                artigo=occ.desig,
                paragrafo=1,
                detalhe=f"{decode_artigo(occ.desig)} declara Parágrafo único e parágrafo numerado (LC 95/1998, art. 10, II)",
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
    src = parsed._source_text
    dups: list[int] = []
    mono_ordem_spans: list[tuple[int, TextSpan]] = []
    if not parsed.has_consolidated_history and not parsed.has_duplicate_scan:
        ordem_pairs = parsed.artigos_ordem_spans
        ordem = [d for d, _ in ordem_pairs]
        filtered_pairs: list[tuple[int, TextSpan]] = []
        in_unquoted_amendment = False
        for idx, (desig, sp) in enumerate(ordem_pairs):
            if idx > 0:
                prev_sp = ordem_pairs[idx - 1][1]
                between = src[prev_sp.inicio : sp.inicio]
                if in_unquoted_amendment:
                    if (
                        '"' in between
                        or "\u201d" in between
                        or _RE_ENACTING_ARTICLE_HEAD.search(sp.trecho_exato)
                    ):
                        in_unquoted_amendment = False
                amend_m = _RE_PLURAL_AMENDMENT_INTRODUCER.search(between)
                if (
                    amend_m is not None
                    and '"' not in between[amend_m.end() :]
                    and "\u201d" not in between[amend_m.end() :]
                ):
                    in_unquoted_amendment = True
            if in_unquoted_amendment:
                continue
            if _RE_LOWERCASE_ARTICLE_SUFFIX.match(
                sp.trecho_exato
            ) or _RE_HEADING_OMISSIS.search(sp.trecho_exato):
                continue
            n = desig // 100
            prev_n = (ordem[idx - 1] // 100) if idx > 0 else 0
            next_n = (ordem[idx + 1] // 100) if idx + 1 < len(ordem) else 0
            is_ocr_misread = False
            if (desig % 100) == 0:
                if 10 <= n <= 99 and (n % 10) in (0, 1, 2, 8, 9):
                    base = n // 10
                    if (prev_n and base == prev_n + 1) or (
                        next_n and base == next_n - 1
                    ):
                        is_ocr_misread = True
                    elif idx == 0 and base in (1, 4) and next_n and next_n <= 5:
                        is_ocr_misread = True
                    elif (
                        prev_n == 0 or (prev_n >= 10 and (prev_n // 10) < base)
                    ) and any(
                        10 <= (later // 100) < n for later in ordem[idx + 1 : idx + 10]
                    ):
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
                if _has_ocr_corrupted_article_label_in_gap(
                    parsed._source_text,
                    a_occ.span,
                    b_occ.span,
                    a_occ.desig,
                    b_occ.desig,
                ):
                    continue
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
        if occ.span is not None and (
            _RE_HEADING_OMISSIS.search(occ.span.trecho_exato)
            or _RE_PLURAL_AMENDMENT_INTRODUCER.search(occ.span.trecho_exato)
        ):
            dup_par_occs: list = []
        else:
            dup_par_occs = _truncate_items_at_boundary(
                src,
                occ.span.fim if occ.span is not None else None,
                num_par_occs,
                check_plural_amendment=True,
            )
        dup_num_pars = [p.desig for p in dup_par_occs]
        par_dups = _find_dups(dup_num_pars)
        if par_dups:
            dup_par_evs, extracao_mode = _build_dup_evidence_and_verify(
                meta, parsed, dup_par_occs, par_dups, "paragrafo", "paragrafo_duplicado"
            )
            if extracao_mode != "verificada_no_kernel":
                dup_par_occs = _truncate_items_at_boundary(
                    src,
                    occ.span.fim if occ.span is not None else None,
                    dup_par_occs,
                    check_midline_article=True,
                )
                dup_num_pars = [p.desig for p in dup_par_occs]
                par_dups = _find_dups(dup_num_pars)
                if par_dups:
                    dup_par_evs, extracao_mode = _build_dup_evidence_and_verify(
                        meta,
                        parsed,
                        dup_par_occs,
                        par_dups,
                        "paragrafo",
                        "paragrafo_duplicado",
                    )
        if par_dups:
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
                    payload={"sequencia": dup_num_pars, "duplicados": par_dups},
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
                occ.span.fim if occ.span is not None else None,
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
                    par.span.fim if par.span is not None else None,
                    par.incisos,
                    par.has_unparsed_inciso,
                    par.has_truncation,
                    par.has_ocr_noise,
                    par.snippet,
                )
            )

        for (
            par_desig,
            parent_end,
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

            bounded_incs = _truncate_items_at_boundary(
                src,
                parent_end,
                scope_incs,
            )
            dup_scope_incs = [
                inc
                for inc in bounded_incs
                if not _is_ambiguous_single_letter_paren_inciso(inc.span)
            ]
            dup_inc_seq = [inc.desig for inc in dup_scope_incs]
            inc_dups = _find_dups(dup_inc_seq)
            if inc_dups:
                dup_inc_evs, extracao_mode = _build_dup_evidence_and_verify(
                    meta, parsed, dup_scope_incs, inc_dups, "inciso", "inciso_duplicado"
                )
                if extracao_mode != "verificada_no_kernel":
                    dup_scope_incs = _truncate_items_at_boundary(
                        src,
                        parent_end,
                        dup_scope_incs,
                        check_ocr_paragraph=True,
                    )
                    dup_inc_seq = [inc.desig for inc in dup_scope_incs]
                    inc_dups = _find_dups(dup_inc_seq)
                    if inc_dups:
                        dup_inc_evs, extracao_mode = _build_dup_evidence_and_verify(
                            meta,
                            parsed,
                            dup_scope_incs,
                            inc_dups,
                            "inciso",
                            "inciso_duplicado",
                        )
            if inc_dups:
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
                        payload={"sequencia": dup_inc_seq, "duplicados": inc_dups},
                        evidencias=dup_inc_evs,
                        extracao=extracao_mode,
                    )
                )

            if not scope_unparsed and not scope_trunc and not parsed.has_truncation:
                for i1, i2 in _iter_bounded_gap_pairs(scope_incs, max_step=10):
                    a, b = i1.desig, i2.desig
                    if _has_displaced_dash_inciso_run(src, i1.span, i2.span, a, b):
                        continue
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

                dup_alineas = _truncate_items_at_boundary(
                    src,
                    inc.span.fim if inc.span is not None else None,
                    inc.alineas,
                    check_ocr_paragraph=True,
                    check_ocr_inciso=True,
                )
                dup_ali_seq = [al.desig for al in dup_alineas]
                ali_dups = _find_dups(dup_ali_seq)
                if ali_dups:
                    dup_ali_evs, extracao_mode = _build_dup_evidence_and_verify(
                        meta,
                        parsed,
                        dup_alineas,
                        ali_dups,
                        "alinea",
                        "alinea_duplicada",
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
                            payload={"sequencia": dup_ali_seq, "duplicados": ali_dups},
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
