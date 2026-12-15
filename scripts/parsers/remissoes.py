"""Parser passes for commencement clauses, device actions, and device-level cross-references."""

from __future__ import annotations

import re
from datetime import date
from typing import TYPE_CHECKING

from scripts.desig import (
    encode_alinea,
    encode_artigo,
    encode_inciso,
    encode_paragrafo,
)
from scripts.text_utils import normalize_ascii as _strip_accents

if TYPE_CHECKING:
    from scripts.parse_norma import (
        ParsedAcaoDispositivo,
        ParsedClausulaGenericaRelacao,
        ParsedNorma,
        ParsedRelacaoTexto,
        TextSpan,
    )

_ACAO_TARGET_LAW_RE = re.compile(
    r"\b(Emenda\s+[àa]\s+Lei\s+Org[âa]nica(?:\s+Municipal)?|"
    r"Lei\s+Org[âa]nica(?:\s+Municipal)?|"
    r"Lei\s+Complementar(?:\s+Municipal)?|Lei\s+Municipal|Lei\s+Ordin[áa]ria|Lei)\s+"
    r"(?:n[º°o\.]*\s*)?(\d{1,5}(?:\.\d{3})?)"
    r"(?:\s*/\s*(\d{2,4})|\s*,?\s*de\s+(?:\d{1,2}\s*[º°o]?\s+de\s+[a-zçáéíóúâêôãõ]+\s+de\s+)?(\d{4}))",
    re.IGNORECASE,
)

_ACAO_PASSIVE_PRE_RE = re.compile(
    r"(?:pel[oa]|conforme|nos\s+termos\s+d[oa]|previst[oa]s?\s+n[oa]|constante\s+d[oa]|"
    r"estabelecid[oa]s?\s+n[oa]|dispost[oa]\s+n[oa])\s+(?:a\s+|o\s+)?$",
    re.IGNORECASE,
)

_ACAO_VERB_RE = re.compile(
    r"(?P<revoga>\b(?:ficam?\s+(?:revogad[oa]s?|suprimid[oa]s?)|revogam?-se|revogando-se|revoga(?:m)?|suprimem?-se|suprime(?:m)?)\b(?!\s+pel[oa]\b))"
    r"|(?P<altera>\b(?:ficam?\s+(?:alterad[oa]s?|modificad[oa]s?|acresc(?:id[oa]s?|entad[oa]s?)|inclu[íi]d[oa]s?)"
    r"|alteram?-se|modificam?-se|acrescentam?-se|acrescem?-se|incluem?-se"
    r"|altera(?:m)?|modifica(?:m)?|acrescenta(?:m)?|acresce(?:m)?|inclui(?:em)?|d[áa]o?\s+nova\s+reda[çc][ãa]o\s+a(?:o|s)?)\b"
    r"(?!\s+pel[oa]\b))",
    re.IGNORECASE,
)

_ACAO_PASSA_VIGORAR_RE = re.compile(r"\bpassa(?:m)?\s+a\s+vigorar\b", re.IGNORECASE)
_ACAO_PLURAL_ART_RE = re.compile(r"\b(?:arts\.|artigos)\b", re.IGNORECASE)
_ACAO_SINGLE_ART_RE = re.compile(
    r"\bart(?:igo)?\.?\s*(\d{1,4})(?:\s*[º°o])?(?:\s*-\s*([A-Z]))?\b",
    re.IGNORECASE,
)
_ACAO_PAR_KEYWORD_RE = re.compile(r"\bpar[áa]grafos?\b|§", re.IGNORECASE)
_ACAO_PAR_PLURAL_RE = re.compile(r"\bpar[áa]grafos\b|§§", re.IGNORECASE)
_ACAO_INC_KEYWORD_RE = re.compile(r"\bincisos?\b", re.IGNORECASE)
_ACAO_INC_PLURAL_RE = re.compile(r"\bincisos\b", re.IGNORECASE)
_ACAO_AL_KEYWORD_RE = re.compile(r"\bal[íi]neas?\b", re.IGNORECASE)
_ACAO_AL_PLURAL_RE = re.compile(r"\bal[íi]neas\b", re.IGNORECASE)
_ACAO_ITEM_KEYWORD_RE = re.compile(r"\b(?:itens|item)\b", re.IGNORECASE)
_ACAO_ITEM_PLURAL_RE = re.compile(r"\bitens\b", re.IGNORECASE)
_ACAO_DIV_PLURAL_RE = re.compile(
    r"\b(?:livros|t[íi]tulos|cap[íi]tulos|se[çc][õo]es|subse[çc][õo]es)\b",
    re.IGNORECASE,
)
_ACAO_CAPUT_RE = re.compile(r"\bcaput\b", re.IGNORECASE)
_ACAO_PAR_UNICO_RE = re.compile(r"\bpar[áa]grafo\s+[úu]nico\b", re.IGNORECASE)
_ACAO_PAR_NUM_RE = re.compile(
    r"(?:§|par[áa]grafo)\s*(\d{1,3})(?:\s*[º°o])?(?:\s*-\s*([A-Z]))?\b",
    re.IGNORECASE,
)
_ACAO_INCISO_RE = re.compile(
    r"\binciso\s+([IVXLCDMl|]+)(?:\s*-\s*([A-Z]))?\b", re.IGNORECASE
)
_ACAO_ALINEA_RE = re.compile(r'\bal[íi]nea\s+["“\']?([a-z])["”\']?\)?\b', re.IGNORECASE)
_ACAO_ITEM_RE = re.compile(r"\bitem\s+(\d+)(?:\s*-\s*([A-Z]))?\b", re.IGNORECASE)

_ORDINAL_DIV_MAP = {
    "primeiro": "1",
    "segundo": "2",
    "terceiro": "3",
    "quarto": "4",
    "quinto": "5",
    "sexto": "6",
    "setimo": "7",
    "oitavo": "8",
    "nono": "9",
    "decimo": "10",
}

_ACAO_DIV_PARTS = (
    (
        "livro",
        re.compile(
            r"\blivro\s+(primeiro|segundo|terceiro|quarto|quinto|sexto|s[eé]timo|oitavo|nono|d[eé]cimo|[IVXLCDMl|]+|\d+)\b",
            re.IGNORECASE,
        ),
    ),
    ("titulo", re.compile(r"\bt[íi]tulo\s+([IVXLCDMl|]+|\d+)\b", re.IGNORECASE)),
    ("capitulo", re.compile(r"\bcap[íi]tulo\s+([IVXLCDMl|]+|\d+)\b", re.IGNORECASE)),
    ("secao", re.compile(r"\bse[çc][ãa]o\s+([IVXLCDMl|]+|\d+)\b", re.IGNORECASE)),
    ("subsecao", re.compile(r"\bsubse[çc][ãa]o\s+([IVXLCDMl|]+|\d+)\b", re.IGNORECASE)),
)

_VIGENCIA_HEAD_RE = re.compile(
    r"\b(?:(?:esta|a\s+presente)\s+"
    r"(?:lei(?:\s+(?:complementar(?:\s+municipal)?|municipal|ordin[áa]ria))?|"
    r"resolu[çc][ãa]o|emenda(?:\s+[àa]\s+lei\s+org[âa]nica(?:\s+municipal)?)?)|"
    r"(?:este|o\s+presente)\s+decreto)\s+"
    r"(?:entra(?:r[áa])?\s+em\s+vigor|vigora(?:r[áa])?)\b",
    re.IGNORECASE,
)
_VIGENCIA_QUALIFIER_RE = re.compile(
    r"\b(?:produzindo\s+efeitos|com\s+efeitos|retroagindo|ressalvad[oa]s?|exceto|salvo|"
    r"quanto\s+a(?:o|s)?|para\s+os|exerc[íi]cio\s+seguinte|[úu]teis)\b",
    re.IGNORECASE,
)
_VIGENCIA_DATA_EXTENSO_RE = re.compile(
    r"\b(?:a\s+partir\s+do\s+dia|a\s+partir\s+de|no\s+dia|na\s+data\s+de|em)\s+"
    r"(\d{1,2})\s*[º°o]?\s+de\s+([a-zçáéíóúâêôãõ]+)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)
_VIGENCIA_DATA_NUM_RE = re.compile(
    r"\b(?:a\s+partir\s+do\s+dia|a\s+partir\s+de|no\s+dia|na\s+data\s+de|em)\s+"
    r"(\d{1,2})/(\d{1,2})/(\d{4})\b",
    re.IGNORECASE,
)
_VIGENCIA_DIAS_RE = re.compile(
    r"\b(?:(?:decorridos?|ap[óo]s|em|no\s+prazo\s+de)\s+)?"
    r"(\d{1,4})\s*(?:\([^)]*\))?\s*dias?(?:\s+corridos)?\s+"
    r"(?:(?:a\s+contar|contados|a\s+partir)\s+)?"
    r"(?:ap[óo]s\s+(?:a\s+)?(?:data\s+d[ea]\s+)?(?:sua\s+)?|"
    r"da\s+data\s+d[ea]\s+(?:sua\s+)?|de\s+sua\s+|da\s+(?:sua\s+)?)publica[çc][ãa]o\b",
    re.IGNORECASE,
)
_VIGENCIA_NA_PUB_RE = re.compile(
    r"\b(?:na\s+data\s+d[ea]\s+(?:sua\s+)?|a\s+partir\s+(?:da\s+data\s+d[ea]\s+|d[ea]\s+)?(?:sua\s+)?|no\s+ato\s+de\s+sua\s+)publica[çc][ãa]o\b",
    re.IGNORECASE,
)

_RE_QUOTED_BLOCK = re.compile(r'"[^"\n]{4,}"|“[^”\n]{4,}”|^\s*["“][^\n]*', re.MULTILINE)
_RE_ALINEA_QUOTE = re.compile(
    r'al[íi]nea\s+["\'“‘][a-z](?:\s*-\s*[A-Z])?["\'”’]', re.IGNORECASE
)
_RE_REM_DISP_EDITORIAL = re.compile(
    r"\(\s*(?:reda[çc][ãa]o\s+dada|acrescid[oa]|inclu[íi]d[oa]|alterad[oa]|revogad[oa]|suprimid[oa]|vetad[oa]|vide)\b",
    re.IGNORECASE,
)
_RE_REM_DISP_EXT_JURIS = re.compile(
    r"\b(?:federal|estadual|nacional|constitui[çc][ãa]o|org[âa]nica)\b", re.IGNORECASE
)
_RE_REM_DISP_POST_BAD = re.compile(
    r"^\s*(?:federal|estadual|nacional|org[âa]nica|e\s+(?:art|§|inciso|al[íi]nea|\d)|a\s+\d"
    r"|,\s*(?:§|par[áa]grafo|inciso|al[íi]nea|item|caput)\b)",
    re.IGNORECASE,
)


def _norm_roman_ocr(token: str) -> str | None:
    """Normalize a Roman numeral or Arabic number, fixing common OCR l/| -> I confusions."""
    raw = _strip_accents(token.strip()).lower()
    if raw in _ORDINAL_DIV_MAP:
        return _ORDINAL_DIV_MAP[raw]
    if raw.isdigit():
        return str(int(raw))
    fixed = token.strip().replace("l", "I").replace("|", "I").upper()
    if re.fullmatch(r"[IVXLCDM]+", fixed):
        return fixed
    return None


def _parse_dispositivo_canonico(dev_text: str) -> tuple[str, int, int] | None:
    """Parse a concrete target device at its exact structural level.

    Returns (canonical_dispositivo, artigo_desig, paragrafo_desig) or None.
    Never collapses a sub-article target (caput/parágrafo/inciso/alínea/item)
    onto the bare article key.
    """
    clean = re.sub(r"\s+", " ", dev_text).strip()
    if not clean:
        return None

    if _ACAO_PLURAL_ART_RE.search(clean):
        return None
    art_matches = list(_ACAO_SINGLE_ART_RE.finditer(clean))
    if len(art_matches) == 1:
        am = art_matches[0]
        art_num = int(am.group(1))
        art_suf = (am.group(2) or "").upper()
        art_desig = encode_artigo(art_num, art_suf)
        base = f"art.{art_num}" + (f"-{art_suf}" if art_suf else "")

        parts = [base]
        par_desig = 0

        if _ACAO_CAPUT_RE.search(clean):
            parts.append("caput")

        if _ACAO_PAR_KEYWORD_RE.search(clean):
            if _ACAO_PAR_PLURAL_RE.search(clean):
                return None
            par_unicos = list(_ACAO_PAR_UNICO_RE.finditer(clean))
            par_nums = list(_ACAO_PAR_NUM_RE.finditer(clean))
            if len(par_unicos) + len(par_nums) != 1:
                return None
            if par_unicos:
                parts.append("par.unico")
                par_desig = encode_paragrafo(unico=True)
            else:
                pm = par_nums[0]
                p_num = int(pm.group(1))
                p_suf = (pm.group(2) or "").upper()
                par_desig = encode_paragrafo(p_num, p_suf)
                parts.append(f"par.{p_num}" + (f"-{p_suf}" if p_suf else ""))

        if _ACAO_INC_KEYWORD_RE.search(clean):
            if _ACAO_INC_PLURAL_RE.search(clean):
                return None
            inc_matches = list(_ACAO_INCISO_RE.finditer(clean))
            if len(inc_matches) != 1:
                return None
            im = inc_matches[0]
            roman = _norm_roman_ocr(im.group(1))
            if roman is None:
                return None
            i_suf = (im.group(2) or "").upper()
            parts.append(f"inc.{roman}" + (f"-{i_suf}" if i_suf else ""))

        if _ACAO_AL_KEYWORD_RE.search(clean):
            if _ACAO_AL_PLURAL_RE.search(clean):
                return None
            al_matches = list(_ACAO_ALINEA_RE.finditer(clean))
            if len(al_matches) != 1:
                return None
            parts.append(f"al.{al_matches[0].group(1).lower()}")

        if _ACAO_ITEM_KEYWORD_RE.search(clean):
            if _ACAO_ITEM_PLURAL_RE.search(clean):
                return None
            it_matches = list(_ACAO_ITEM_RE.finditer(clean))
            if len(it_matches) != 1:
                return None
            itm = it_matches[0]
            it_suf = (itm.group(2) or "").upper()
            parts.append(f"item.{int(itm.group(1))}" + (f"-{it_suf}" if it_suf else ""))

        return ":".join(parts), art_desig, par_desig
    if len(art_matches) > 1:
        return None

    if _ACAO_DIV_PLURAL_RE.search(clean):
        return None
    div_parts: list[str] = []
    for label, rx in _ACAO_DIV_PARTS:
        dms = list(rx.finditer(clean))
        if len(dms) > 1:
            return None
        if len(dms) == 1:
            norm = _norm_roman_ocr(dms[0].group(1))
            if norm is None:
                return None
            div_parts.append(f"{label}.{norm}")
    if div_parts:
        return ":".join(div_parts), 0, 0

    return None


def _extract_vigencia_clause(
    body_text: str,
    full_text: str,
    line_starts: list[int],
    enacting_start: int,
) -> tuple[str, str | None, int | None, TextSpan | None, bool]:
    """Extract an unambiguous operative commencement clause from enacting text.

    Returns (modo, data_iso, dias, span, inicio_provado). Returns ("", None, None, None, False)
    when commencement is absent, ambiguous, split across multiple clauses, or qualified.
    """
    from scripts.parse_norma import (
        MONTHS_PT,
        RE_ARTIGO_HEAD,
        _extend_operative_clause_end,
        _find_operative_clause_start,
        _make_span,
    )

    if enacting_start >= len(body_text):
        return "", None, None, None, False

    matches = list(_VIGENCIA_HEAD_RE.finditer(body_text, enacting_start))
    if len(matches) != 1:
        return "", None, None, None, False

    m = matches[0]
    clause_start, inicio_provado = _find_operative_clause_start(body_text, m.start())
    if not inicio_provado:
        clause_start = m.start()
    art_end = min(len(body_text), clause_start + 400)
    art_window = body_text[clause_start:art_end]
    next_art = RE_ARTIGO_HEAD.search(art_window, pos=1)
    if next_art:
        art_window = art_window[: next_art.start()]
    blank_idx = art_window.find("\n\n")
    if blank_idx != -1:
        art_window = art_window[:blank_idx]

    tail_end = _extend_operative_clause_end(body_text, m.end())
    tail_end = min(tail_end, clause_start + len(art_window))
    clause = body_text[clause_start:tail_end]

    clause_norm = re.sub(r"\s+", " ", clause).strip()
    art_norm = re.sub(r"\s+", " ", art_window).strip()
    if ";" in clause_norm:
        return "", None, None, None, False
    if _VIGENCIA_QUALIFIER_RE.search(clause_norm) or _VIGENCIA_QUALIFIER_RE.search(
        art_norm
    ):
        return "", None, None, None, False
    if (
        len(
            re.findall(
                r"\b(?:entra(?:r[áa])?\s+em\s+vigor|vigora(?:r[áa])?)\b",
                art_norm,
                re.IGNORECASE,
            )
        )
        > 1
    ):
        return "", None, None, None, False

    span = _make_span(full_text, line_starts, clause_start, tail_end)

    dm = _VIGENCIA_DATA_EXTENSO_RE.search(clause_norm)
    if dm:
        day = int(dm.group(1))
        month = MONTHS_PT.get(_strip_accents(dm.group(2)).lower())
        year = int(dm.group(3))
        if month is not None:
            try:
                iso = date(year, month, day).isoformat()
                return "data_explicita", iso, None, span, inicio_provado
            except ValueError:
                return "", None, None, None, False

    dn = _VIGENCIA_DATA_NUM_RE.search(clause_norm)
    if dn:
        try:
            iso = date(int(dn.group(3)), int(dn.group(2)), int(dn.group(1))).isoformat()
            return "data_explicita", iso, None, span, inicio_provado
        except ValueError:
            return "", None, None, None, False

    dd = _VIGENCIA_DIAS_RE.search(clause_norm)
    if dd:
        dias = int(dd.group(1))
        if 1 <= dias <= 3650:
            return "dias_pos_publicacao", None, dias, span, inicio_provado
        return "", None, None, None, False

    if _VIGENCIA_NA_PUB_RE.search(clause_norm) and not re.search(
        r"\b(?:decorridos?|ap[óo]s)\b", clause_norm, re.IGNORECASE
    ):
        return "na_publicacao", None, None, span, inicio_provado

    return "", None, None, None, False


def _extract_acoes_dispositivo(
    body_text: str,
    full_text: str,
    line_starts: list[int],
    enacting_start: int,
) -> list[ParsedAcaoDispositivo]:
    """Extract operative device-level amendment/repeal clauses from enacting text."""
    from scripts.parse_norma import (
        RE_ARTIGO_HEAD,
        ParsedAcaoDispositivo,
        _extend_operative_clause_end,
        _find_operative_clause_start,
        _make_span,
        _norm_num,
        _norm_tipo,
        _norm_year,
        _snippet,
    )

    results: list[ParsedAcaoDispositivo] = []
    seen: set[tuple[str, str, str, int, str]] = set()
    if enacting_start >= len(body_text):
        return results

    for m in _ACAO_TARGET_LAW_RE.finditer(body_text, enacting_start):
        pre25 = body_text[max(enacting_start, m.start() - 25) : m.start()].lower()
        post25 = body_text[m.end() : min(len(body_text), m.end() + 25)].lower()
        if (
            "federal" in pre25
            or "estadual" in pre25
            or "federal" in post25
            or "estadual" in post25
        ):
            continue
        if _ACAO_PASSIVE_PRE_RE.search(pre25):
            continue

        ano = _norm_year(m.group(3), m.group(4))
        if ano is None:
            continue

        win_lo = max(enacting_start, m.start() - 240)
        pre_raw = body_text[win_lo : m.start()]
        art_heads = list(RE_ARTIGO_HEAD.finditer(pre_raw))
        if art_heads:
            cut = art_heads[-1].end()
            win_lo += cut
            pre_raw = pre_raw[cut:]
        for sep in (";", "\n\n"):
            idx = pre_raw.rfind(sep)
            if idx != -1:
                win_lo += idx + len(sep)
                pre_raw = pre_raw[idx + len(sep) :]
        if "(" in pre_raw and ")" not in pre_raw[pre_raw.rfind("(") :]:
            continue

        post_raw = body_text[m.end() : min(len(body_text), m.end() + 80)]
        for sep in (".", ";", "\n\n"):
            idx = post_raw.find(sep)
            if idx != -1:
                post_raw = post_raw[:idx]

        verbs = list(_ACAO_VERB_RE.finditer(pre_raw))
        op: str | None = None
        dev_text = ""
        anchor_start = win_lo
        anchor_end = m.end()

        if verbs:
            last_v = verbs[-1]
            op = "revoga" if last_v.group("revoga") else "altera"
            dev_text = pre_raw[last_v.end() :]
            anchor_start = win_lo + last_v.start()
        elif _ACAO_PASSA_VIGORAR_RE.search(post_raw):
            op = "altera"
            dev_text = pre_raw
            pm = _ACAO_PASSA_VIGORAR_RE.search(post_raw)
            if pm:
                anchor_end = m.end() + pm.end()
        else:
            continue

        parsed_dev = _parse_dispositivo_canonico(dev_text)
        if parsed_dev is None:
            continue
        dispositivo, art_desig, par_desig = parsed_dev

        clause_start, inicio_provado = _find_operative_clause_start(
            body_text, anchor_start
        )
        if not inicio_provado:
            clause_start = anchor_start
        clause_end = _extend_operative_clause_end(
            body_text, anchor_end, stop_at_colon=(op == "altera")
        )

        target_tipo = _norm_tipo(m.group(1))
        target_numero = _norm_num(m.group(2))
        dedup_key = (op, target_tipo, target_numero, ano, dispositivo)
        if dedup_key in seen:
            continue
        seen.add(dedup_key)

        results.append(
            ParsedAcaoDispositivo(
                op=op,
                target_tipo=target_tipo,
                target_numero=target_numero,
                target_ano=ano,
                dispositivo=dispositivo,
                artigo=art_desig,
                paragrafo=par_desig,
                snippet=_snippet(body_text, clause_start, clause_end),
                span=_make_span(full_text, line_starts, clause_start, clause_end),
                clausula_inicio_provado=inicio_provado,
            )
        )

    return results


def _clause_bounds(
    articles_text: str, seg_start: int, seg_end: int, abs_start: int, abs_end: int
) -> tuple[int, int]:
    c_start = seg_start
    for pos in range(abs_start - 1, seg_start - 1, -1):
        ch = articles_text[pos]
        if ch in ";:\n":
            c_start = pos + 1
            break
        if ch == "." and pos + 1 < abs_start and articles_text[pos + 1].isspace():
            before = articles_text[max(seg_start, pos - 6) : pos].lower()
            if not (
                before.endswith("art")
                or before.endswith("n")
                or before.endswith("no")
                or before[-1:].isdigit()
            ):
                c_start = pos + 1
                break
    c_end = seg_end
    for pos in range(abs_end, seg_end):
        ch = articles_text[pos]
        if ch in ";\n":
            c_end = pos + 1
            break
        if ch == "." and (pos + 1 == seg_end or articles_text[pos + 1].isspace()):
            before = articles_text[max(abs_end, pos - 6) : pos].lower()
            if not (
                before.endswith("art")
                or before.endswith("n")
                or before.endswith("no")
                or before[-1:].isdigit()
            ):
                c_end = pos + 1
                break
    return c_start, c_end


def _harvest_remissoes_dispositivo(
    *,
    parsed: ParsedNorma,
    text: str,
    articles_text: str,
    line_starts: list[int],
    enacting_spans: list[tuple[int, int]],
    repeal_spans: list[tuple[int, int]],
) -> None:
    from scripts.parse_norma import (
        _RE_REM_DISP_CLAUSE_EXCL,
        _RE_REM_DISP_PREFIX_SELECTOR,
        RE_REMISSAO_DISPOSITIVO,
        ParsedRemissaoDispositivo,
        _make_span,
        _norm_num,
        _norm_tipo,
        _norm_year,
        _snippet,
    )

    for seg_start, seg_end in enacting_spans:
        seg = articles_text[seg_start:seg_end]
        if not seg:
            continue
        quoted_ranges = [
            (seg_start + qm.start(), seg_start + qm.end())
            for qm in _RE_QUOTED_BLOCK.finditer(seg)
        ]
        for m in RE_REMISSAO_DISPOSITIVO.finditer(seg):
            abs_start = seg_start + m.start()
            abs_end = seg_start + m.end()

            if abs_start > 0 and (
                articles_text[abs_start - 1].isalnum()
                or articles_text[abs_start - 1] == "§"
            ):
                continue
            if abs_end < len(articles_text) and (
                articles_text[abs_end].isalnum() or articles_text[abs_end] in "/-"
            ):
                continue

            line_start = articles_text.rfind("\n", 0, abs_start) + 1
            line_before = articles_text[line_start:abs_start]
            if not line_before.strip():
                continue

            if any(
                qs <= abs_start < qe or qs < abs_end <= qe for qs, qe in quoted_ranges
            ):
                continue
            cleaned_before = _RE_ALINEA_QUOTE.sub("", line_before)
            if cleaned_before.count('"') % 2 == 1 or cleaned_before.count(
                "“"
            ) > cleaned_before.count("”"):
                continue

            pre_win_start = max(seg_start, line_start, abs_start - 80)
            pre_ctx = articles_text[pre_win_start:abs_start]
            if _RE_REM_DISP_PREFIX_SELECTOR.search(pre_ctx):
                continue
            if re.search(
                r"(?:\bal[íi]nea|\binciso|\bpar[áa]grafo|§)\s*$", pre_ctx, re.IGNORECASE
            ):
                continue
            if _RE_REM_DISP_EXT_JURIS.search(pre_ctx[-40:]):
                continue
            if _RE_REM_DISP_EDITORIAL.search(pre_ctx[-40:]):
                continue

            post_ctx = articles_text[abs_end : min(seg_end, abs_end + 40)]
            if _RE_REM_DISP_POST_BAD.search(post_ctx):
                continue

            ali_letter, ali_suf = m.group(1), m.group(2)
            inc_rom, inc_suf = m.group(3), m.group(4)
            has_caput = bool(m.group(5))
            par_pre_num, par_pre_suf, par_pre_unico = m.group(6), m.group(7), m.group(8)
            art_num, art_suf = m.group(9), m.group(10)
            par_post_num, par_post_suf, par_post_unico = (
                m.group(11),
                m.group(12),
                m.group(13),
            )
            self_ref = m.group(14)
            law_tipo, law_num, law_y1, law_y2 = (
                m.group(15),
                m.group(16),
                m.group(17),
                m.group(18),
            )

            if ali_letter and not inc_rom:
                continue
            has_par_pre = bool(par_pre_num or par_pre_unico)
            has_par_post = bool(par_post_num or par_post_unico)
            if has_par_post and (ali_letter or inc_rom or has_caput or has_par_pre):
                continue

            art_desig = encode_artigo(int(art_num), art_suf)
            if art_desig < 100:
                continue

            par_desig = 0
            if par_pre_unico or par_post_unico:
                par_desig = encode_paragrafo(unico=True)
            elif par_pre_num:
                par_desig = encode_paragrafo(int(par_pre_num), par_pre_suf)
            elif par_post_num:
                par_desig = encode_paragrafo(int(par_post_num), par_post_suf)

            inc_desig = 0
            if inc_rom:
                inc_val = encode_inciso(inc_rom, inc_suf)
                if inc_val is None:
                    continue
                inc_desig = inc_val

            ali_desig = 0
            if ali_letter:
                ali_val = encode_alinea(ali_letter, ali_suf)
                if ali_val is None:
                    continue
                ali_desig = ali_val

            c_start, c_end = _clause_bounds(
                articles_text, seg_start, seg_end, abs_start, abs_end
            )
            clause_ctx = articles_text[c_start:c_end]
            if any(s <= abs_start < e or s < abs_end <= e for s, e in repeal_spans):
                continue
            if _RE_REM_DISP_CLAUSE_EXCL.search(clause_ctx):
                continue
            if _RE_REM_DISP_EDITORIAL.search(clause_ctx):
                continue

            if self_ref:
                parsed.remissoes_dispositivo.append(
                    ParsedRemissaoDispositivo(
                        modo="interna_explicita",
                        artigo=art_desig,
                        paragrafo=par_desig,
                        inciso=inc_desig,
                        alinea=ali_desig,
                        snippet=_snippet(articles_text, abs_start, abs_end),
                        span=_make_span(text, line_starts, abs_start, abs_end),
                        clause_start=c_start,
                        clause_end=c_end,
                    )
                )
            else:
                ano = _norm_year(law_y1, law_y2)
                if ano is None:
                    continue
                parsed.remissoes_dispositivo.append(
                    ParsedRemissaoDispositivo(
                        modo="nomeada",
                        artigo=art_desig,
                        paragrafo=par_desig,
                        inciso=inc_desig,
                        alinea=ali_desig,
                        target_tipo=_norm_tipo(law_tipo),
                        target_numero=_norm_num(law_num),
                        target_ano=ano,
                        snippet=_snippet(articles_text, abs_start, abs_end),
                        span=_make_span(text, line_starts, abs_start, abs_end),
                        clause_start=c_start,
                        clause_end=c_end,
                    )
                )


_REL_ENACTING_INTRO_RE = re.compile(
    r"\b(?:sancion[ao]|promulg[ao]|decret[ao]|resolv[eo])\s+a\s+seguinte\b[^\n]{0,80}?:|"
    r"\b(?:A\s+C[ÂA]MARA\s+MUNICIPAL|O\s+PREFEITO)\b[^\n]{0,200}?\bLEI\s*:",
    re.IGNORECASE | re.DOTALL,
)
_REL_ART_HEAD_RE = re.compile(
    r"(?m)^\s*(?:[Il|]{1,2}\s+)?(?:Art|Ar)\.?\s*\d{1,4}\s*(?:[º°o.]|\s+[º°o])?",
    re.IGNORECASE,
)
_REL_GENERIC_REVOG_RE = re.compile(
    r"\b(?:ficam\s+revogadas|revogam-se|revogadas)[|\s]+as\s+disposi[çc][õo]es\s+em\s+contr[áa]rio\b",
    re.IGNORECASE,
)
_REL_MIXED_LIST_INTRO_RE = re.compile(
    r"^\s*[,;:]?\s*(?:especialmente|em\s+especial|nomeadamente|notadamente|"
    r"inclusive|particularmente|bem\s+como|"
    r"e\s+(?:a|as|o|os)\s+(?:lei|emenda|art|§|par[áa]grafo|inciso|al[íi]nea))\b",
    re.IGNORECASE,
)
_REL_VERB_RE = re.compile(
    r"(?P<revoga>\b(?:ficam?\s+(?:revogad[oa]s?|suprimid[oa]s?)|revogam?-se|revogando-se|"
    r"revoga(?:m)?|suprimem?-se|suprime(?:m)?)\b(?!\s+pel[oa]\b))"
    r"|(?P<acrescenta>\b(?:ficam?\s+(?:acresc(?:id[oa]s?|entad[oa]s?)|inclu[íi]d[oa]s?)|"
    r"acrescentam?-se|acrescentando-se|acrescem?-se|incluem?-se|inclui-se|"
    r"acrescenta(?:m)?|acresce(?:m)?|inclu(?:i|em))\b(?!\s+pel[oa]\b))"
    r"|(?P<altera>\b(?:ficam?\s+(?:alterad[oa]s?|modificad[oa]s?)|"
    r"alteram?-se|alterando-se|modificam?-se|modificando-se|"
    r"altera(?:m)?|modifica(?:m)?|d[áa]o?\s+nova\s+reda[çc][ãa]o\s+a(?:o|s)?)\b(?!\s+pel[oa]\b))"
    r"|(?P<regulamenta>\b(?:regulamenta(?:m)?(?:-se)?)\b(?!\s+pel[oa]\b))",
    re.IGNORECASE,
)
_REL_NEG_OR_COND_PRE_RE = re.compile(
    r"\b(?:n[ãa]o|sem|caso|se|quando|exceto|salvo|ressalvad[oa]s?|desde\s+que|que)\s+"
    r"(?:se\s+|a\s+|o\s+|fique\s+)?$",
    re.IGNORECASE,
)
_REL_EDITORIAL_ATTR_RE = re.compile(
    r"\b(?:inclus[ãa]o|altera[çc][ãa]o|reda[çc][ãa]o|revoga[çc][ãa]o|supress[ãa]o|"
    r"acr[ée]scimo|modifica[çc][ãa]o)\s+(?:feit[oa]|dad[oa]|promovid[oa]|acrescid[oa]|"
    r"inserid[oa]|inclu[íi]d[oa])\s+pel[oa]\b",
    re.IGNORECASE,
)
_REL_PASSIVE_PRE_RE = re.compile(
    r"(?:pel[oa]s?|conforme|nos\s+termos\s+d[oa]|previst[oa]s?\s+n[oa]|constante\s+d[oa]|"
    r"estabelecid[oa]s?\s+n[oa]|dispost[oa]s?\s+n[oa]|de\s+que\s+trata(?:\s+[oa])?|"
    r"institu[íi]d[oa]s?\s+pel[oa]|criad[oa]s?\s+pel[oa]|mencionad[oa]s?\s+n[oa]|"
    r"referid[oa]s?\s+n[oa]|a\s+que\s+se\s+refere(?:\s+[oa])?|"
    r"com\s+(?:a\s+)?reda[çc][ãa]o\s+dada\s+pel[oa]|"
    r"nos\s+moldes\s+d[oa]|na\s+forma\s+d[oa]|"
    r"que\s+(?:disp[õo]e|criou|institui|altera|revoga))\s*(?:[oa]s?\s+)?$",
    re.IGNORECASE,
)
_REL_DEVICE_CUE_RE = re.compile(
    r"\b(?:art(?:igo)?s?\.?|par[áa]grafos?|incisos?|al[íi]neas?|itens?|item|"
    r"caput|dispositivos?|anexos?|tabelas?|livros?|t[íi]tulos?|cap[íi]tulos?|"
    r"se[çc][õo]es|se[çc][ãa]o|subse[çc][õo]es|subse[çc][ãa]o)\b|§",
    re.IGNORECASE,
)
_REL_PAR_ORDINAL_RE = re.compile(
    r"\bpar[áa]grafo\s+(primeiro|segundo|terceiro|quarto|quinto|sexto|"
    r"s[eé]timo|oitavo|nono|d[eé]cimo)\b",
    re.IGNORECASE,
)
_REL_CLEAN_WHOLE_TOKENS = frozenset(
    {
        "especialmente",
        "em",
        "especial",
        "nomeadamente",
        "notadamente",
        "inclusive",
        "particularmente",
        "bem",
        "como",
        "integralmente",
        "totalmente",
        "no",
        "todo",
        "sua",
        "totalidade",
        "inteiro",
        "teor",
        "integra",
        "e",
        "o",
        "os",
        "a",
        "as",
        "ao",
        "aos",
        "do",
        "da",
        "dos",
        "das",
        "na",
        "nos",
        "nas",
    }
)
_REL_TOKEN_RE = re.compile(r"[a-zA-ZÀ-ÿ0-9]+")


def _is_clean_whole_pre(text: str) -> bool:
    """Return True when `text` contains only whole-norm revocation glue words/punctuation."""
    if not text or not text.strip():
        return True
    if len(text) > 160:
        return False
    for m in _REL_TOKEN_RE.finditer(text):
        tok = _strip_accents(m.group(0)).lower()
        if tok in _REL_CLEAN_WHOLE_TOKENS or (len(tok) <= 2 and tok.isalpha()):
            continue
        return False
    return True


_REL_PLURAL_LEIS_HEAD_RE = re.compile(
    r"\b(Leis\s+Complementares(?:\s+Municipais)?|Leis\s+Municipais|Leis\s+Ordin[áa]rias|Leis)\s+"
    r"(?:n[º°o\.]*s?\s*)?",
    re.IGNORECASE,
)
_REL_PLURAL_NUM_YEAR_RE = re.compile(
    r"(\d{1,5}(?:\.\d{3})?)"
    r"(?:\s*/\s*(\d{2,4})|\s*,?\s*de\s+(?:\d{1,2}\s*[º°o]?\s+de\s+[a-zçáéíóúâêôãõ]+\s+de\s+)?(\d{4}))",
    re.IGNORECASE,
)
_REL_INCLUSAO_POST_RE = re.compile(
    r"\b(?:com\s+a\s+inclus[ãa]o|acresc(?:id[oa]|entad[oa]))\b",
    re.IGNORECASE,
)
_REL_EXT_JURIS_RE = re.compile(
    r"\b(?:federal|federais|estadual|estaduais|nacional|nacionais|constitui[çc][ãa]o)\b",
    re.IGNORECASE,
)
_REL_SENT_BREAK_RE = re.compile(r"\.(?:\s+|$)")
_REL_YEAR_END_RE = re.compile(r"(?:^|\D)(?:19|20)\d{2}$")
_REL_CITED_DATE_RE = re.compile(
    r"\bde\s+(\d{1,2})\s*[º°o]?\s+de\s+([a-zçáéíóúâêôãõ]+)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)
_REL_MONTHS_PT = {
    "janeiro": 1,
    "fevereiro": 2,
    "marco": 3,
    "abril": 4,
    "maio": 5,
    "junho": 6,
    "julho": 7,
    "agosto": 8,
    "setembro": 9,
    "outubro": 10,
    "novembro": 11,
    "dezembro": 12,
}


def _parse_cited_iso_date(match_text: str) -> str:
    """Return ISO YYYY-MM-DD when a full calendar date is present in a law citation."""
    m = _REL_CITED_DATE_RE.search(match_text)
    if m is None:
        return ""
    month = _REL_MONTHS_PT.get(_strip_accents(m.group(2)).lower())
    if month is None:
        return ""
    try:
        return date(int(m.group(3)), month, int(m.group(1))).isoformat()
    except ValueError:
        return ""


def _find_quoted_ranges(text: str) -> list[tuple[int, int]]:
    """Find balanced quoted spans without letting a stray OCR quote swallow enacting articles."""
    ranges: list[tuple[int, int]] = []
    n = len(text)
    i = 0
    while i < n:
        ch = text[i]
        if ch in {'"', "“"}:
            # Skip short alínea letter quotes like: alínea "a"
            al_m = _RE_ALINEA_QUOTE.match(text, max(0, i - 10))
            if al_m and al_m.start() <= i < al_m.end():
                i = al_m.end()
                continue
            close_chars = {"”", '"'} if ch == "“" else {'"'}
            limit = min(n, i + 4000)
            j = i + 1
            found_end: int | None = None
            while j < limit:
                if text[j] in close_chars:
                    found_end = j + 1
                    break
                # Abort unclosed stray quote before a new unindented enacting article
                if text[j] == "\n":
                    line_m = _REL_ART_HEAD_RE.match(text, j + 1)
                    if line_m and not text[j + 1 : line_m.start()].lstrip(
                        " \t"
                    ).startswith(('"', "“")):
                        # Only abort if the quote didn't open right before an article quote
                        if j - i > 60:
                            break
                j += 1
            if found_end is not None and (found_end - i) >= 4:
                ranges.append((i, found_end))
                i = found_end
                continue
        i += 1
    return ranges


def _in_ranges(pos: int, ranges: list[tuple[int, int]]) -> bool:
    return any(s <= pos < e for s, e in ranges)


def _parse_rel_dispositivo(dev_text: str) -> str:
    """Parse canonical device string, normalizing ordinal paragraph words (e.g. Parágrafo Sexto)."""
    normalized = _REL_PAR_ORDINAL_RE.sub(
        lambda m: f"parágrafo {_ORDINAL_DIV_MAP[_strip_accents(m.group(1)).lower()]}",
        dev_text,
    )
    parsed = _parse_dispositivo_canonico(normalized)
    return parsed[0] if parsed is not None else ""


def _is_rel_abbrev_dot(before: str) -> bool:
    if (
        before.endswith("art")
        or before.endswith("arts")
        or before.endswith("ar")
        or before.endswith("n")
        or before.endswith("no")
        or before.endswith("nos")
        or before.endswith("nº")
        or before.endswith("n°")
        or before.endswith("inc")
        or before.endswith("par")
    ):
        return True
    if before and before[-1].isdigit() and not _REL_YEAR_END_RE.search(before):
        return True
    return False


def _rel_sentence_bounds(seg: str, pos: int) -> tuple[int, int]:
    """Find sentence bounds around `pos` inside an article segment, preserving legal abbreviations."""
    s_start = 0
    for m in _REL_SENT_BREAK_RE.finditer(seg, 0, pos):
        dot = m.start()
        before = seg[max(0, dot - 6) : dot].lower()
        if _is_rel_abbrev_dot(before):
            continue
        s_start = m.end()
    s_end = len(seg)
    for m in _REL_SENT_BREAK_RE.finditer(seg, pos):
        dot = m.start()
        before = seg[max(0, dot - 6) : dot].lower()
        if _is_rel_abbrev_dot(before):
            continue
        s_end = dot + 1
        break
    return s_start, s_end


def _is_in_open_editorial_paren(text_before: str) -> bool:
    lp = text_before.rfind("(")
    if lp == -1:
        return False
    tail = text_before[lp:]
    if ")" in tail:
        return False
    return True


def _extract_relacoes_texto(
    body_text: str,
    full_text: str,
    line_starts: list[int],
    *,
    fallback_enacting_start: int = 0,
    closing_end: int | None = None,
) -> tuple[list[ParsedRelacaoTexto], list[ParsedClausulaGenericaRelacao]]:
    """Extract explicit-text operative norm relationships and generic revocation clauses.

    Independent of LC 95 finding detectors so existing findings and Lean parity stay unchanged.
    """
    from scripts.parse_norma import (
        ParsedClausulaGenericaRelacao,
        ParsedRelacaoTexto,
        _make_span,
        _norm_num,
        _norm_tipo,
        _norm_year,
        _snippet,
    )

    rel_end = (
        len(body_text) if closing_end is None else min(len(body_text), closing_end)
    )
    scope = body_text[:rel_end]

    intro_m = _REL_ENACTING_INTRO_RE.search(scope)
    art_heads_all = list(_REL_ART_HEAD_RE.finditer(scope))
    if intro_m is not None:
        rel_start = intro_m.end()
    elif art_heads_all:
        rel_start = art_heads_all[0].start()
        if 0 < fallback_enacting_start < rel_start:
            rel_start = fallback_enacting_start
    else:
        rel_start = min(fallback_enacting_start, rel_end)

    if rel_start >= rel_end:
        return [], []

    enacting = scope[rel_start:rel_end]
    quoted_ranges = _find_quoted_ranges(enacting)

    # Split enacting text into article windows (keeping offsets relative to `enacting`).
    art_starts = [
        m.start()
        for m in _REL_ART_HEAD_RE.finditer(enacting)
        if not _in_ranges(m.start(), quoted_ranges)
    ]
    windows: list[tuple[int, int]] = []
    if not art_starts:
        windows.append((0, len(enacting)))
    else:
        if art_starts[0] > 0:
            windows.append((0, art_starts[0]))
        for idx, st in enumerate(art_starts):
            en = art_starts[idx + 1] if idx + 1 < len(art_starts) else len(enacting)
            windows.append((st, en))

    relacoes: list[ParsedRelacaoTexto] = []
    rel_index_by_key: dict[tuple[str, str, str, str, int, str], int] = {}
    genericas: list[ParsedClausulaGenericaRelacao] = []
    generic_by_span: dict[tuple[int, int], ParsedClausulaGenericaRelacao] = {}
    mixed_covered_law_positions: set[int] = set()

    def _add_relacao(
        *,
        acao: str,
        escopo: str,
        target_tipo: str,
        target_numero: str,
        target_ano: int,
        target_data: str = "",
        dispositivo: str,
        abs_start: int,
        abs_end: int,
        from_mixed: bool,
    ) -> None:
        key = (acao, escopo, target_tipo, target_numero, target_ano, dispositivo)
        existing_idx = rel_index_by_key.get(key)
        if existing_idx is not None:
            if from_mixed and not relacoes[existing_idx].from_mixed_generic_clause:
                relacoes[existing_idx].from_mixed_generic_clause = True
            if target_data and not relacoes[existing_idx].target_data:
                relacoes[existing_idx].target_data = target_data
            return
        rel_index_by_key[key] = len(relacoes)
        relacoes.append(
            ParsedRelacaoTexto(
                acao=acao,
                escopo=escopo,
                target_tipo=target_tipo,
                target_numero=target_numero,
                target_ano=target_ano,
                target_data=target_data,
                dispositivo=dispositivo,
                trecho=_snippet(body_text, abs_start, abs_end),
                span=_make_span(full_text, line_starts, abs_start, abs_end),
                from_mixed_generic_clause=from_mixed,
            )
        )

    def _check_ext_or_passive(local_pre: str, local_post: str) -> bool:
        if _REL_EXT_JURIS_RE.search(local_pre[-40:]) or _REL_EXT_JURIS_RE.search(
            local_post[:30]
        ):
            return True
        if _REL_PASSIVE_PRE_RE.search(local_pre[-60:]):
            return True
        if _REL_EDITORIAL_ATTR_RE.search(local_pre[-120:]):
            return True
        if _is_in_open_editorial_paren(local_pre):
            return True
        return False

    def _parse_plural_leis_list(
        seg: str,
        seg_abs_off: int,
        verb_kind: str,
        list_start: int,
        list_end: int,
        clause_abs_start: int,
        clause_abs_end: int,
        *,
        from_mixed: bool,
    ) -> int:
        chunk = seg[list_start:list_end]
        added = 0
        for hm in _REL_PLURAL_LEIS_HEAD_RE.finditer(chunk):
            pre_chunk = chunk[: hm.start()]
            if _REL_DEVICE_CUE_RE.search(pre_chunk):
                continue
            if _REL_EXT_JURIS_RE.search(pre_chunk[-40:]):
                continue
            if _REL_PASSIVE_PRE_RE.search(pre_chunk[-50:]):
                continue
            if _REL_EDITORIAL_ATTR_RE.search(pre_chunk[-120:]):
                continue
            head_label = hm.group(1)
            singular_tipo = _norm_tipo(
                re.sub(r"\bLeis\b", "Lei", head_label, flags=re.IGNORECASE)
                .replace("Complementares", "Complementar")
                .replace("Municipais", "Municipal")
                .replace("Ordinárias", "Ordinária")
                .replace("Ordinarias", "Ordinária")
            )
            tail = chunk[hm.end() :]
            if _REL_EXT_JURIS_RE.search(tail[:40]):
                continue
            # Stop at a new verb or explanatory clause
            stop_m = _REL_VERB_RE.search(tail)
            if stop_m:
                tail = tail[: stop_m.start()]
            cursor = 0
            for nm in _REL_PLURAL_NUM_YEAR_RE.finditer(tail):
                gap = tail[cursor : nm.start()]
                if not re.fullmatch(r"[\s,;:|eE/nº°o.\-]*", gap):
                    break
                ano = _norm_year(nm.group(2), nm.group(3))
                if ano is not None:
                    acao = "revoga_integral" if verb_kind == "revoga" else verb_kind
                    _add_relacao(
                        acao=acao,
                        escopo="norma",
                        target_tipo=singular_tipo,
                        target_numero=_norm_num(nm.group(1)),
                        target_ano=ano,
                        target_data=_parse_cited_iso_date(nm.group(0)),
                        dispositivo="",
                        abs_start=clause_abs_start,
                        abs_end=clause_abs_end,
                        from_mixed=from_mixed,
                    )
                    mixed_covered_law_positions.add(
                        seg_abs_off + list_start + hm.end() + nm.start()
                    )
                    added += 1
                cursor = nm.end()
        return added

    for win_start, win_end in windows:
        seg = enacting[win_start:win_end]
        if not seg.strip():
            continue
        seg_abs_off = rel_start + win_start
        head_m = _REL_ART_HEAD_RE.match(seg)
        body_off = head_m.end() if head_m is not None else 0
        while body_off < len(seg) and seg[body_off] in " \t-–—.":
            body_off += 1

        # Pass A: generic revocation clauses + mixed named revocation lists
        for gm in _REL_GENERIC_REVOG_RE.finditer(seg):
            if _in_ranges(win_start + gm.start(), quoted_ranges):
                continue
            pre_gm = seg[max(0, gm.start() - 30) : gm.start()]
            if _REL_NEG_OR_COND_PRE_RE.search(pre_gm):
                continue
            s_start, s_end = _rel_sentence_bounds(seg, gm.start())
            # Also extend across ';' inside the same article if followed by named list
            clause_end = s_end
            clause_abs_start = seg_abs_off + s_start
            clause_abs_end = seg_abs_off + clause_end
            g_key = (clause_abs_start, clause_abs_end)
            gen_obj = generic_by_span.get(g_key)
            if gen_obj is None:
                gen_obj = ParsedClausulaGenericaRelacao(
                    trecho=_snippet(body_text, clause_abs_start, clause_abs_end),
                    span=_make_span(
                        full_text, line_starts, clause_abs_start, clause_abs_end
                    ),
                )
                generic_by_span[g_key] = gen_obj
                genericas.append(gen_obj)

            tail_start = gm.end()
            tail_raw = seg[tail_start:clause_end]
            intro_match = _REL_MIXED_LIST_INTRO_RE.match(tail_raw)
            if intro_match is None:
                continue

            # Split mixed list items on ';' (stopping before any separate non-repeal verb)
            clause_named_targets = 0
            item_cursor = tail_start
            for semi_part in tail_raw.split(";"):
                part_start = item_cursor
                part_end = part_start + len(semi_part)
                item_cursor = part_end + 1
                if not semi_part.strip():
                    continue
                other_v = _REL_VERB_RE.search(semi_part)
                if other_v and not other_v.group("revoga"):
                    break

                law_matches = list(_ACAO_TARGET_LAW_RE.finditer(semi_part))
                if not law_matches:
                    clause_named_targets += _parse_plural_leis_list(
                        seg,
                        seg_abs_off,
                        "revoga",
                        part_start,
                        part_end,
                        clause_abs_start,
                        clause_abs_end,
                        from_mixed=True,
                    )
                    continue

                prev_law_end = 0
                for lm in law_matches:
                    abs_lm_pos = seg_abs_off + part_start + lm.start()
                    if _in_ranges(win_start + part_start + lm.start(), quoted_ranges):
                        prev_law_end = lm.end()
                        continue
                    local_pre = semi_part[prev_law_end : lm.start()]
                    local_post = semi_part[lm.end() : lm.end() + 40]
                    prev_law_end = lm.end()
                    if _check_ext_or_passive(local_pre, local_post):
                        continue
                    ano = _norm_year(lm.group(3), lm.group(4))
                    if ano is None:
                        continue
                    target_tipo = _norm_tipo(lm.group(1))
                    target_numero = _norm_num(lm.group(2))
                    target_data = _parse_cited_iso_date(lm.group(0))
                    mixed_covered_law_positions.add(abs_lm_pos)
                    if _REL_DEVICE_CUE_RE.search(local_pre):
                        dispositivo = _parse_rel_dispositivo(local_pre)
                        _add_relacao(
                            acao="revoga_parcial",
                            escopo="dispositivo",
                            target_tipo=target_tipo,
                            target_numero=target_numero,
                            target_ano=ano,
                            target_data=target_data,
                            dispositivo=dispositivo,
                            abs_start=clause_abs_start,
                            abs_end=clause_abs_end,
                            from_mixed=True,
                        )
                        clause_named_targets += 1
                    elif _is_clean_whole_pre(local_pre):
                        _add_relacao(
                            acao="revoga_integral",
                            escopo="norma",
                            target_tipo=target_tipo,
                            target_numero=target_numero,
                            target_ano=ano,
                            target_data=target_data,
                            dispositivo="",
                            abs_start=clause_abs_start,
                            abs_end=clause_abs_end,
                            from_mixed=True,
                        )
                        clause_named_targets += 1
            if clause_named_targets > 0:
                gen_obj.has_explicit_named_targets = True

        # Pass B: standalone operative relationship clauses within the article window
        prev_sentence_key: tuple[int, int] | None = None
        prev_law_end_in_seg = -1
        for lm in _ACAO_TARGET_LAW_RE.finditer(seg):
            if _in_ranges(win_start + lm.start(), quoted_ranges):
                continue
            s_start, s_end = _rel_sentence_bounds(seg, lm.start())
            eff_s_start = max(s_start, body_off) if lm.start() >= body_off else s_start
            sent_key = (eff_s_start, s_end)
            prior_end = prev_law_end_in_seg if prev_sentence_key == sent_key else -1
            prev_sentence_key = sent_key
            prev_law_end_in_seg = lm.end()

            abs_lm_pos = seg_abs_off + lm.start()
            if abs_lm_pos in mixed_covered_law_positions:
                continue
            ano = _norm_year(lm.group(3), lm.group(4))
            if ano is None:
                continue

            sent_pre = seg[eff_s_start : lm.start()]
            sent_post = seg[lm.end() : s_end]
            if _check_ext_or_passive(sent_pre, sent_post):
                continue

            # Check local segment after last ';' first; fall back to governing verb earlier in sentence
            semi_idx = sent_pre.rfind(";")
            local_base = eff_s_start + semi_idx + 1 if semi_idx != -1 else eff_s_start
            local_pre = seg[local_base : lm.start()]
            verbs_local = list(_REL_VERB_RE.finditer(local_pre))
            verbs_sent = list(_REL_VERB_RE.finditer(sent_pre))

            verb_kind: str | None = None
            dev_text = ""
            if verbs_local:
                last_v = verbs_local[-1]
                pre_v = local_pre[max(0, last_v.start() - 25) : last_v.start()]
                if _REL_NEG_OR_COND_PRE_RE.search(pre_v):
                    continue
                verb_kind = last_v.lastgroup
                abs_v_end = local_base + last_v.end()
                if prior_end > abs_v_end:
                    dev_text = seg[prior_end : lm.start()]
                else:
                    dev_text = local_pre[last_v.end() :]
            elif verbs_sent:
                last_v = verbs_sent[-1]
                pre_v = sent_pre[max(0, last_v.start() - 25) : last_v.start()]
                if _REL_NEG_OR_COND_PRE_RE.search(pre_v):
                    continue
                # Only carry verb across ';' if the clause after ';' has no explanatory intro
                if re.search(
                    r"\b(?:a\s+qual|o\s+qual|que\s+criou|que\s+disp[õo]e|que\s+institui)\b",
                    sent_pre[last_v.end() :],
                    re.IGNORECASE,
                ):
                    continue
                verb_kind = last_v.lastgroup
                if prior_end > local_base:
                    dev_text = seg[prior_end : lm.start()]
                else:
                    dev_text = local_pre
            elif _ACAO_PASSA_VIGORAR_RE.search(sent_post[:100]):
                if _REL_NEG_OR_COND_PRE_RE.search(sent_post[:40]):
                    continue
                pm = _ACAO_PASSA_VIGORAR_RE.search(sent_post[:100])
                post_after_pv = sent_post[pm.end() : pm.end() + 80] if pm else ""
                verb_kind = (
                    "acrescenta"
                    if _REL_INCLUSAO_POST_RE.search(post_after_pv)
                    else "altera"
                )
                dev_text = (
                    seg[prior_end : lm.start()] if prior_end > local_base else local_pre
                )
            else:
                continue

            if verb_kind is None:
                continue

            # Do not treat "revogadas as disposições em contrário" as governing a non-list target
            if verb_kind == "revoga" and _REL_GENERIC_REVOG_RE.search(sent_pre):
                continue

            target_tipo = _norm_tipo(lm.group(1))
            target_numero = _norm_num(lm.group(2))
            target_data = _parse_cited_iso_date(lm.group(0))
            clause_abs_start = seg_abs_off + s_start
            clause_abs_end = seg_abs_off + s_end

            if _REL_DEVICE_CUE_RE.search(dev_text):
                dispositivo = _parse_rel_dispositivo(dev_text)
                acao = "revoga_parcial" if verb_kind == "revoga" else verb_kind
                _add_relacao(
                    acao=acao,
                    escopo="dispositivo",
                    target_tipo=target_tipo,
                    target_numero=target_numero,
                    target_ano=ano,
                    target_data=target_data,
                    dispositivo=dispositivo,
                    abs_start=clause_abs_start,
                    abs_end=clause_abs_end,
                    from_mixed=False,
                )
            elif _is_clean_whole_pre(dev_text):
                acao = "revoga_integral" if verb_kind == "revoga" else verb_kind
                _add_relacao(
                    acao=acao,
                    escopo="norma",
                    target_tipo=target_tipo,
                    target_numero=target_numero,
                    target_ano=ano,
                    target_data=target_data,
                    dispositivo="",
                    abs_start=clause_abs_start,
                    abs_end=clause_abs_end,
                    from_mixed=False,
                )

        # Pass C: plural "Leis nº X/YYYY, Y/YYYY e Z/YYYY" under an explicit verb
        for vm in _REL_VERB_RE.finditer(seg):
            if _in_ranges(win_start + vm.start(), quoted_ranges):
                continue
            pre_v = seg[max(0, vm.start() - 25) : vm.start()]
            if _REL_NEG_OR_COND_PRE_RE.search(pre_v):
                continue
            s_start, s_end = _rel_sentence_bounds(seg, vm.start())
            if vm.lastgroup == "revoga" and _REL_GENERIC_REVOG_RE.search(
                seg[s_start:s_end]
            ):
                continue
            _parse_plural_leis_list(
                seg,
                seg_abs_off,
                vm.lastgroup or "altera",
                vm.end(),
                s_end,
                seg_abs_off + s_start,
                seg_abs_off + s_end,
                from_mixed=False,
            )

    return relacoes, genericas
