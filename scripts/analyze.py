"""Cross-reference resolver and formal fault detector."""

from __future__ import annotations

import csv
import hashlib
import json
import re
from collections.abc import Callable, Collection, Sequence
from dataclasses import InitVar, asdict, dataclass, field
from dataclasses import fields as dataclass_fields
from datetime import date, timedelta
from pathlib import Path
from typing import Literal

from scripts.city_config import CityConfig, load_city
from scripts.desig import (
    ROMAN_CHARS,
    decode_alinea,
    decode_artigo,
    decode_inciso,
    decode_paragrafo,
    encode_alinea,
    encode_artigo,
    encode_inciso,
    encode_paragrafo,
    roman_to_int,
)
from scripts.legislaturas import compute_legislature_aggregates
from scripts.number_words import _parse_cardinal_tokens
from scripts.parse_norma import (
    ParsedNorma,
    TextSpan,
)
from scripts.parse_norma import (
    decode_delegation_clause_strict as decode_delegation_clause_strict,
)
from scripts.parse_norma import (
    decode_sm_multiplier_bps_strict as decode_sm_multiplier_bps_strict,
)
from scripts.parse_norma import (
    is_sm_indexation_clause_strict as is_sm_indexation_clause_strict,
)
from scripts.quorum import (
    QuorumConfig,
    write_quorum_report,
)
from scripts.sources.sapl import NormaMeta
from scripts.text_utils import (
    MONTHS_PT,
    fold_accents_lower,
    fold_latin1_lower,
    is_valid_ymd,
    normalize_ascii,
)
from scripts.text_utils import has_token_seq as _has_token_seq
from scripts.text_utils import valid_iso_date_int as _valid_iso_date_int

LC95_EFFECTIVE_DATE = 19980528
LRF_EFFECTIVE_DATE = 20000505
LC173_EFFECTIVE_DATE = 20200528
LC224_EFFECTIVE_DATE = 20260101
CF88_EFFECTIVE_DATE = 19881005

Evidencia = Literal["source_extracted", "structurally_checked", "kernel_verified"]
EVIDENCIA_VALUES: tuple[Evidencia, ...] = (
    "source_extracted",
    "structurally_checked",
    "kernel_verified",
)


STRICT_MONTHS_PT = {**MONTHS_PT, "março": 3}

_PT_LOWER_MAP = str.maketrans(
    "ABCDEFGHIJKLMNOPQRSTUVWXYZÇ", "abcdefghijklmnopqrstuvwxyzç"
)

_PT_FOLD_MAP = str.maketrans(
    "ABCDEFGHIJKLMNOPQRSTUVWXYZáÁàÀâÂãÃéÉêÊíÍóÓôÔõÕúÚüÜçÇ",
    "abcdefghijklmnopqrstuvwxyzaaaaaaaaeeeeiioooooouuuucc",
)
_PT_ALLOWED_FOLD_CHARS = frozenset(
    "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZáÁàÀâÂãÃéÉêÊíÍóÓôÔõÕúÚüÜçÇ"
)
_RE_CREDIT_BRL_STRICT = re.compile(r"R\$[ \t]*(\d{1,3}(?:\.\d{3})*,\d{2})(?![0-9.,])")
_RE_CREDIT_LEAF_STRICT = re.compile(
    r"^[ \t\f]*([34]\.\d\.\d{2}\.(?:[1-9]\d|\d[1-9])(?:\.\d{2,4})?)(?![0-9A-Za-zÀ-ÖØ-öø-ÿ])"
)
_RE_CREDIT_LEAF_LIKE = re.compile(r"^[ \t\f]*[34]\.\d")
_RE_CREDIT_TOTAL_STRICT = re.compile(
    r"^[ \t\f]*t[ \t]*o[ \t]*t[ \t]*a[ \t]*l(?![0-9A-Za-zÀ-ÖØ-öø-ÿ])",
    re.IGNORECASE,
)


def decode_written_date_strict(quote: str) -> tuple[int, int, int] | None:
    """Decode strict written Portuguese date matching BrLaw.Texto.decodificarDataExtenso."""
    stripped = quote.strip(" \t\n\r")
    if not stripped:
        return None
    tokens = re.split(r"[ \t\n\r]+", stripped)
    if len(tokens) == 5:
        dia_tok, de1, mes_tok, de2, ano_tok = tokens
        if dia_tok.endswith(("º", "°")):
            dia_tok = dia_tok[:-1]
    elif len(tokens) == 6:
        dia_tok, ord_tok, de1, mes_tok, de2, ano_tok = tokens
        if ord_tok not in ("º", "°"):
            return None
    else:
        return None
    if de1.translate(_PT_LOWER_MAP) != "de" or de2.translate(_PT_LOWER_MAP) != "de":
        return None
    if not (1 <= len(dia_tok) <= 2 and all("0" <= c <= "9" for c in dia_tok)):
        return None
    if not (len(ano_tok) == 4 and all("0" <= c <= "9" for c in ano_tok)):
        return None
    mes = STRICT_MONTHS_PT.get(mes_tok.translate(_PT_LOWER_MAP))
    if mes is None:
        return None
    return (int(dia_tok), mes, int(ano_tok))


SUPPORTED_TIPO_SIGLA = frozenset(("LO", "LC", "LOM", "ELO", "DEC", "RES", "DL"))

# Whitespace and digit classes matching `BrLaw.Evidencia` (`ehEspaco` and ASCII `Char.isDigit`).
_LEAN_WS = r"[ \t\n\r\u00a0]"


def _compile_lean_strict_re(pattern: str) -> re.Pattern[str]:
    return re.compile(
        pattern.replace(r"\s", _LEAN_WS).replace(r"\d", "[0-9]"), re.IGNORECASE
    )


_STRICT_ART_HEAD_RE = _compile_lean_strict_re(
    r"^\s*art(?:igo)?\.?\s*(\d{1,4})(?:\s*[º°o])?(?:\s*-\s*([a-z]))?(?:[\. \t\n\r\u00a0,;\-–—:]|$)"
)

_STRICT_CITACAO_RE = _compile_lean_strict_re(
    r"^\s*"
    r"(?:(?:§\s*(?P<par1>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par1_suf>[A-Za-z]))?|"
    r"(?P<par1_u>par[áa]grafo\s+[úu]nico))\s*,?\s*d[oa]\s+)?"
    r"(?:art(?:igo)?\.?\s*(?P<art>\d{1,4})(?:\s*[º°o])?(?:\s*-\s*(?P<art_suf>[A-Za-z]))?\s*,?\s*"
    r"(?:(?:§\s*(?P<par2>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par2_suf>[A-Za-z]))?|"
    r"(?P<par2_u>par[áa]grafo\s+[úu]nico))\s*,?\s*)?"
    r"d[oa]\s+)?"
    r"(?P<tipo>lei\s+complementar|lei\s+municipal|lei\s+ordin[áa]ria|lei)\s+"
    r"(?:(?:n\.?\s*[º°o]?\.?|no\.?)\s*)?(?P<num>\d{1,3}\.\d{3}|\d{1,5})"
    r"(?:\s*/\s*(?P<y_slash>\d{2,4})|"
    r"\s*,?\s*de\s+(?P<w_dia>\d{1,2})(?:\s*[º°])?\s+de\s+(?P<w_mes>[A-Za-zçÇáéíóúâêôãõ]+)\s+de\s+(?P<w_ano>\d{4}))"
    r"\s*$"
)

_STRICT_TIPO_LEI_PATTERN = (
    r"emenda\s+[àa]\s+lei\s+org[aâ]nica(?:\s+municipal)?"
    r"|lei\s+org[aâ]nica(?:\s+municipal)?"
    r"|lei\s+complementar(?:\s+municipal)?"
    r"|lei\s+municipal|lei\s+ordin[áa]ria|lei"
)

_STRICT_LEI_REF_PATTERN = (
    rf"(?P<tipo>{_STRICT_TIPO_LEI_PATTERN})\s+"
    r"(?:(?:n\.?\s*[º°o]?\.?|no\.?)\s*)?(?P<num>\d{1,3}\.\d{3}|\d{1,5})"
    r"(?:\s*/\s*(?P<y_slash>\d{2,4})|"
    r"\s*,?\s*de\s+(?P<w_dia>\d{1,2})(?:\s*[º°o])?\s+de\s+(?P<w_mes>[A-Za-zçÇáéíóúâêôãõ]+)\s+de\s+(?P<w_ano>\d{4}))"
)

_STRICT_FIM_PASSA_VIGORAR_PATTERN = r"passa(?:m)?\s+a\s+(?:vigorar|ter)\s+(?:com\s+)?a\s+seguinte\s+(?:reda[çc][ãa]o|altera[çc][ãa]o)\s*:"

_STRICT_FIM_ALTERA_PATTERN = (
    rf"(?:\.|:|,?\s*(?:que\s+)?{_STRICT_FIM_PASSA_VIGORAR_PATTERN})"
)

_STRICT_REVOGA_ARTIGO_RE = _compile_lean_strict_re(
    r"^\s*(?:ficam?\s+revogad[ao]s?|revogam?-se|revogando-se|revoga)\s+"
    r"(?:(?:o|a)\s+)?art(?:igo)?\.?\s*(?P<art>\d{1,4})(?:\s*[º°o])?(?:\s*-\s*(?P<art_suf>[A-Za-z]))?\s*,?\s+"
    rf"d[oa]\s+{_STRICT_LEI_REF_PATTERN}"
    r"\s*\.\s*$"
)

_STRICT_REVOGA_NORMA_RE = _compile_lean_strict_re(
    r"^\s*(?:ficam?\s+revogad[ao]s?|revogam?-se|revogando-se|revoga|"
    r"(?:revogadas?|revogando(?:-se)?)\s+as\s+disposi[çc][õo]es\s+em\s+contr[áa]rio\s*,?\s*(?:em\s+especial|especialmente))\s*"
    r"(?:,?\s*(?:na\s+[íi]ntegra|integralmente|em\s+seu\s+inteiro\s+teor|em\s+sua\s+totalidade|totalmente)\s*,?\s*)?"
    rf"(?:(?:a|o)\s+)?{_STRICT_LEI_REF_PATTERN}"
    r"\s*\.\s*$"
)

_STRICT_CABECALHO_REVOGACAO_RE = _compile_lean_strict_re(
    rf"^\s*\(\s*revogad[ao]\s+pel[ao]\s+{_STRICT_LEI_REF_PATTERN}\s*\)\s*$"
)

_STRICT_DISPOSITIVO_DODA = (
    r"(?:(?:o|a)\s+)?"
    r"(?:(?:§\s*(?P<par1>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par1_suf>[A-Za-z]))?|"
    r"(?P<par1_u>par[áa]grafo\s+[úu]nico))\s*,?\s*d[oa]\s+)?"
    r"art(?:igo)?\.?\s*(?P<art>\d{1,4})(?:\s*[º°o])?(?:\s*-\s*(?P<art_suf>[A-Za-z]))?\s*,?\s*"
    r"(?:(?:§\s*(?P<par2>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par2_suf>[A-Za-z]))?|"
    r"(?P<par2_u>par[áa]grafo\s+[úu]nico))\s*,?\s*)?"
    r"d[oa]\s+"
)

_STRICT_DISPOSITIVO_ACRESCIMO = (
    r"(?:(?:o|a)\s+)?"
    r"(?:"
    r"(?:§\s*(?P<par1>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par1_suf>[A-Za-z]))?|"
    r"(?P<par1_u>par[áa]grafo\s+[úu]nico))\s*,?\s*(?:d[oa]|n[oa]|ao|[àa])\s+"
    r"art(?:igo)?\.?\s*(?P<art1>\d{1,4})(?:\s*[º°o])?(?:\s*-\s*(?P<art1_suf>[A-Za-z]))?\s*,?\s*d[oa]\s+"
    r"|"
    r"art(?:igo)?\.?\s*(?P<art2>\d{1,4})(?:\s*[º°o])?(?:\s*-\s*(?P<art2_suf>[A-Za-z]))?\s*,?\s*"
    r"(?:(?:§\s*(?P<par2>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par2_suf>[A-Za-z]))?|"
    r"(?P<par2_u>par[áa]grafo\s+[úu]nico))\s*,?\s*)?"
    r"(?:d[oa]|n[oa]|ao|[àa])\s+"
    r")"
)

_STRICT_HIER_REVOGA_DISP_RE = _compile_lean_strict_re(
    r"^\s*(?:ficam?\s+revogad[ao]s?|revogam?-se|revogando-se|revoga)\s+"
    rf"{_STRICT_DISPOSITIVO_DODA}{_STRICT_LEI_REF_PATTERN}\s*\.\s*$"
)

_STRICT_HIER_ALTERA_RE = _compile_lean_strict_re(
    r"^\s*(?:ficam?\s+(?:alterad[ao]s?|modificad[ao]s?)"
    r"|altera(?:m)?(?:-se)?|modifica(?:m)?(?:-se)?"
    r"|d[áa](?:o)?\s+nova\s+reda[çc][ãa]o\s+(?:ao|[àa]))\s+"
    rf"(?:{_STRICT_DISPOSITIVO_DODA}|(?:(?:a|o)\s+)?)"
    rf"{_STRICT_LEI_REF_PATTERN}\s*{_STRICT_FIM_ALTERA_PATTERN}\s*$"
)

_STRICT_HIER_ACRESCENTA_RE = _compile_lean_strict_re(
    r"^\s*(?:ficam?\s+acrescentad[ao]s?|acrescenta(?:m)?(?:-se)?)\s+"
    rf"{_STRICT_DISPOSITIVO_ACRESCIMO}{_STRICT_LEI_REF_PATTERN}\s*{_STRICT_FIM_ALTERA_PATTERN}\s*$"
)

_STRICT_HIER_PASSA_VIGORAR_RE = _compile_lean_strict_re(
    rf"^\s*{_STRICT_DISPOSITIVO_DODA}{_STRICT_LEI_REF_PATTERN}"
    rf"\s*,?\s*{_STRICT_FIM_PASSA_VIGORAR_PATTERN}\s*$"
)


def _decode_strict_norm_tipo(raw: str) -> str:
    norm = normalize_ascii(raw)
    if "emenda" in norm and "organica" in norm:
        return "ELO"
    if "organica" in norm:
        return "LOM"
    if "complementar" in norm:
        return "LC"
    return "LO"


def _parse_positive_norm_num(raw: str) -> int | None:
    stripped = raw.strip()
    if not stripped:
        return None
    parts = stripped.split(".")
    if len(parts) == 1:
        digits = parts[0]
        if not (1 <= len(digits) <= 6 and digits.isascii() and digits.isdigit()):
            return None
        val = int(digits)
        return val if val > 0 else None
    if not (1 <= len(parts[0]) <= 3 and parts[0].isascii() and parts[0].isdigit()):
        return None
    if any(not (len(p) == 3 and p.isascii() and p.isdigit()) for p in parts[1:]):
        return None
    joined = "".join(parts)
    if not (1 <= len(joined) <= 6):
        return None
    val = int(joined)
    return val if val > 0 else None


def _decode_norm_year_and_date(
    y_slash: str | None,
    w_dia: str | None,
    w_mes: str | None,
    w_ano: str | None,
) -> tuple[int, int | None] | None:
    if y_slash is not None:
        val = int(y_slash)
        if len(y_slash) == 2:
            ano = 1900 + val if val >= 50 else 2000 + val
            return ano, None
        if len(y_slash) == 4 and 1800 <= val <= 2999:
            return val, None
        return None
    if w_dia and w_mes and w_ano:
        mes = STRICT_MONTHS_PT.get(normalize_ascii(w_mes))
        if mes is None:
            return None
        dia, ano = int(w_dia), int(w_ano)
        if not (1800 <= ano <= 2999 and is_valid_ymd(ano, mes, dia)):
            return None
        return ano, ano * 10000 + mes * 100 + dia
    return None


def decode_citation_strict(quote: str) -> dict | None:
    """Decode a cross-reference quote matching `BrLaw.Evidencia.decodificarCitacao`."""
    m = _STRICT_CITACAO_RE.match(quote)
    if not m:
        return None
    if (m.group("par1") or m.group("par1_u")) and (
        m.group("par2") or m.group("par2_u")
    ):
        return None
    num = _parse_positive_norm_num(m.group("num"))
    if num is None:
        return None
    yd = _decode_norm_year_and_date(
        m.group("y_slash"), m.group("w_dia"), m.group("w_mes"), m.group("w_ano")
    )
    if yd is None:
        return None
    ano, data_escrita = yd
    tipo = "LC" if "complementar" in normalize_ascii(m.group("tipo")) else "LO"
    art = 0
    if m.group("art"):
        art_n = int(m.group("art"))
        if art_n <= 0:
            return None
        art = encode_artigo(
            art_n, m.group("art_suf").upper() if m.group("art_suf") else None
        )
    par = 0
    if m.group("par1_u") or m.group("par2_u"):
        par = encode_paragrafo(unico=True)
    elif m.group("par1"):
        par_n = int(m.group("par1"))
        if par_n <= 0:
            return None
        par = encode_paragrafo(
            par_n, m.group("par1_suf").upper() if m.group("par1_suf") else None
        )
    elif m.group("par2"):
        par_n = int(m.group("par2"))
        if par_n <= 0:
            return None
        par = encode_paragrafo(
            par_n, m.group("par2_suf").upper() if m.group("par2_suf") else None
        )
    return {
        "tipo": tipo,
        "numero": num,
        "ano": ano,
        "artigo": art,
        "paragrafo": par,
        "data_escrita": data_escrita,
    }


_STRICT_CITACAO_DISPOSITIVO_RE = _compile_lean_strict_re(
    r"^\s*"
    r"(?:al[íi]nea\s+[\"'“‘]?(?P<ali>[a-zA-Z])(?:\s*-\s*(?P<ali_suf>[a-zA-Z]))?[\"'”’]?\)?\s*,?\s*d[oa]\s+)?"
    r"(?:inciso\s+(?P<inc>[IVXLCDMivxlcdm]+)(?:\s*-\s*(?P<inc_suf>[a-zA-Z]))?\s*,?\s*d[oa]\s+)?"
    r"(?:(?P<caput>caput)\s*,?\s*d[oa]\s+|(?:§\s*(?P<par1>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par1_suf>[a-zA-Z]))?|(?P<par1_u>par[áa]grafo\s+[úu]nico))\s*,?\s*d[oa]\s+)?"
    r"art(?:igo)?\.?\s*(?P<art>\d{1,4})(?:\s*[º°o])?(?:\s*-\s*(?P<art_suf>[a-zA-Z]))?\s*,?\s*"
    r"(?:(?:§\s*(?P<par2>\d{1,3})(?:\s*[º°o])?(?:\s*-\s*(?P<par2_suf>[a-zA-Z]))?|(?P<par2_u>par[áa]grafo\s+[úu]nico))\s*,?\s*)?"
    r"(?:"
    r"(?P<self_ref>(?:desta|da\s+presente)\s+lei(?:\s+(?:complementar|municipal|ordin[áa]ria))?)"
    r"|"
    r"d[oa]\s+(?P<tipo>lei\s+complementar|lei\s+municipal|lei\s+ordin[áa]ria|lei)\s+"
    r"(?:(?:n\.?\s*[º°o]?\.?|no\.?)\s*)?(?P<num>\d{1,5}(?:\.\d{3})?)"
    r"(?:\s*/\s*(?P<y_slash>\d{2}|\d{4})|\s*,?\s*de\s+(?P<w_dia>\d{1,2})\s*[º°o]?\s+de\s+(?P<w_mes>[a-zçáéíóúâêôãõ]+)\s+de\s+(?P<w_ano>\d{4}))"
    r")"
    r"\s*$"
)


def _caminho_valido(artigo: int, paragrafo: int, inciso: int, alinea: int) -> bool:
    if artigo < 100 or (artigo % 100) > 26:
        return False
    if paragrafo not in (0, 1) and (paragrafo < 100 or (paragrafo % 100) > 26):
        return False
    if inciso != 0 and (inciso < 100 or (inciso % 100) > 26):
        return False
    if alinea != 0 and (
        inciso == 0 or alinea < 100 or (alinea // 100) > 26 or (alinea % 100) > 26
    ):
        return False
    return True


def format_caminho_dispositivo(
    artigo: int,
    paragrafo: int = 0,
    inciso: int = 0,
    alinea: int = 0,
) -> str:
    parts = [decode_artigo(artigo)]
    if paragrafo != 0:
        parts.append(decode_paragrafo(paragrafo))
    if inciso != 0:
        parts.append(f"inciso {decode_inciso(inciso)}")
    if alinea != 0:
        parts.append(f"alínea {decode_alinea(alinea)}")
    return ", ".join(p for p in parts if p)


def decode_device_citation_strict(quote: str) -> dict | None:
    """Decode a full-path device citation matching `BrLaw.Evidencia.decodificarCitacaoDispositivo`."""
    m = _STRICT_CITACAO_DISPOSITIVO_RE.match(quote)
    if not m:
        return None
    has_par1 = bool(m.group("par1") or m.group("par1_u"))
    has_par2 = bool(m.group("par2") or m.group("par2_u"))
    has_caput = bool(m.group("caput"))
    ali_raw = m.group("ali")
    inc_raw = m.group("inc")
    if ali_raw and not inc_raw:
        return None
    if has_par2 and (ali_raw or inc_raw or has_caput or has_par1):
        return None

    art_n = int(m.group("art"))
    if art_n <= 0:
        return None
    art = encode_artigo(
        art_n, m.group("art_suf").upper() if m.group("art_suf") else None
    )

    par = 0
    if m.group("par1_u") or m.group("par2_u"):
        par = encode_paragrafo(unico=True)
    elif m.group("par1"):
        par_n = int(m.group("par1"))
        if par_n <= 0:
            return None
        par = encode_paragrafo(
            par_n, m.group("par1_suf").upper() if m.group("par1_suf") else None
        )
    elif m.group("par2"):
        par_n = int(m.group("par2"))
        if par_n <= 0:
            return None
        par = encode_paragrafo(
            par_n, m.group("par2_suf").upper() if m.group("par2_suf") else None
        )

    inc = 0
    if inc_raw:
        inc_val = encode_inciso(
            inc_raw.upper(), m.group("inc_suf").upper() if m.group("inc_suf") else None
        )
        if inc_val is None:
            return None
        inc = inc_val

    ali = 0
    if ali_raw:
        ali_val = encode_alinea(
            ali_raw.lower(), m.group("ali_suf").upper() if m.group("ali_suf") else None
        )
        if ali_val is None:
            return None
        ali = ali_val

    if not _caminho_valido(art, par, inc, ali):
        return None

    if m.group("self_ref"):
        return {
            "modo": "interna_explicita",
            "artigo": art,
            "paragrafo": par,
            "inciso": inc,
            "alinea": ali,
        }

    num = _parse_positive_norm_num(m.group("num"))
    if num is None:
        return None
    yd = _decode_norm_year_and_date(
        m.group("y_slash"), m.group("w_dia"), m.group("w_mes"), m.group("w_ano")
    )
    if yd is None:
        return None
    ano, data_escrita = yd
    tipo = "LC" if "complementar" in normalize_ascii(m.group("tipo")) else "LO"
    return {
        "modo": "nomeada",
        "tipo": tipo,
        "numero": num,
        "ano": ano,
        "data_escrita": data_escrita,
        "artigo": art,
        "paragrafo": par,
        "inciso": inc,
        "alinea": ali,
    }


_LEAN_CHAR_ASCII_LOWER = {
    **{c: c.lower() for c in "ABCDEFGHIJKLMNOPQRSTUVWXYZ"},
    **dict.fromkeys("ÁÀÂÃÄáàâãä", "a"),
    **dict.fromkeys("Çç", "c"),
    **dict.fromkeys("ÉÈÊËéèêë", "e"),
    **dict.fromkeys("ÍÌÎÏíìîï", "i"),
    **dict.fromkeys("ÓÒÔÕÖóòôõö", "o"),
    **dict.fromkeys("ÚÙÛÜúùûü", "u"),
}
_LEAN_SPACES = frozenset((" ", "\t", "\n", "\r", "\u00a0"))
_LEAN_TIPO_LEI_PREFIXES: tuple[tuple[tuple[str, ...], str], ...] = (
    (("emenda", "a", "lei", "organica", "municipal"), "ELO"),
    (("emenda", "a", "lei", "organica"), "ELO"),
    (("lei", "complementar", "municipal"), "LC"),
    (("lei", "complementar"), "LC"),
    (("lei", "organica", "municipal"), "LOM"),
    (("lei", "organica"), "LOM"),
    (("lei", "municipal"), "LO"),
    (("lei", "ordinaria"), "LO"),
    (("lei",), "LO"),
)
_LEAN_WHOLE_NORM_TAILS: frozenset[tuple[tuple[str, str], ...]] = frozenset(
    (
        (("sym", "."),),
        (("word", "e"), ("word", "alteracoes"), ("word", "posteriores"), ("sym", ".")),
        (
            ("sym", ","),
            ("word", "e"),
            ("word", "alteracoes"),
            ("word", "posteriores"),
            ("sym", "."),
        ),
        (
            ("word", "e"),
            ("word", "suas"),
            ("word", "alteracoes"),
            ("word", "posteriores"),
            ("sym", "."),
        ),
        (
            ("sym", ","),
            ("word", "e"),
            ("word", "suas"),
            ("word", "alteracoes"),
            ("word", "posteriores"),
            ("sym", "."),
        ),
        (("word", "e"), ("word", "suas"), ("word", "alteracoes"), ("sym", ".")),
        (
            ("sym", ","),
            ("word", "e"),
            ("word", "suas"),
            ("word", "alteracoes"),
            ("sym", "."),
        ),
        (("word", "e"), ("word", "alteracoes"), ("sym", ".")),
        (("sym", ","), ("word", "e"), ("word", "alteracoes"), ("sym", ".")),
        (
            ("sym", ","),
            ("word", "e"),
            ("word", "demais"),
            ("word", "disposicoes"),
            ("word", "em"),
            ("word", "contrario"),
            ("sym", "."),
        ),
        (
            ("word", "e"),
            ("word", "demais"),
            ("word", "disposicoes"),
            ("word", "em"),
            ("word", "contrario"),
            ("sym", "."),
        ),
        (
            ("sym", ","),
            ("word", "e"),
            ("word", "as"),
            ("word", "demais"),
            ("word", "disposicoes"),
            ("word", "em"),
            ("word", "contrario"),
            ("sym", "."),
        ),
        (
            ("word", "e"),
            ("word", "as"),
            ("word", "demais"),
            ("word", "disposicoes"),
            ("word", "em"),
            ("word", "contrario"),
            ("sym", "."),
        ),
    )
)


def _tokenize_lean_text(s: str) -> list[tuple[str, str]]:
    """Mirror `BrLaw.Evidencia.tokenizarTexto` character-for-character."""
    out: list[tuple[str, str]] = []
    mode = "idle"
    cur: list[str] = []
    for ch in s:
        a = _LEAN_CHAR_ASCII_LOWER.get(ch, ch)
        is_letter = "a" <= a <= "z"
        is_digit = "0" <= ch <= "9"
        is_space = ch in _LEAN_SPACES
        if mode == "num_dot":
            if is_digit:
                cur.append(".")
                cur.append(ch)
                mode = "num"
            else:
                out.append(("num", "".join(cur)))
                out.append(("sym", "."))
                cur = []
                if is_space:
                    mode = "idle"
                elif is_letter:
                    cur = [a]
                    mode = "word"
                else:
                    out.append(("sym", ch))
                    mode = "idle"
        elif mode == "num":
            if is_digit:
                cur.append(ch)
            elif ch == ".":
                mode = "num_dot"
            else:
                out.append(("num", "".join(cur)))
                cur = []
                if is_space:
                    mode = "idle"
                elif is_letter:
                    cur = [a]
                    mode = "word"
                else:
                    out.append(("sym", ch))
                    mode = "idle"
        elif mode == "word":
            if is_letter:
                cur.append(a)
            else:
                out.append(("word", "".join(cur)))
                cur = []
                if is_space:
                    mode = "idle"
                elif is_digit:
                    cur = [ch]
                    mode = "num"
                else:
                    out.append(("sym", ch))
                    mode = "idle"
        else:
            if is_space:
                pass
            elif is_digit:
                cur = [ch]
                mode = "num"
            elif is_letter:
                cur = [a]
                mode = "word"
            else:
                out.append(("sym", ch))
    if mode == "word":
        out.append(("word", "".join(cur)))
    elif mode == "num":
        out.append(("num", "".join(cur)))
    elif mode == "num_dot":
        out.append(("num", "".join(cur)))
        out.append(("sym", "."))
    return out


def _lean_dec_digits(s: str, min_len: int, max_len: int) -> int | None:
    if not (min_len <= len(s) <= max_len) or not all("0" <= c <= "9" for c in s):
        return None
    return int(s)


def _lean_dec_norm_num(s: str) -> int | None:
    if not s:
        return None
    parts = s.split(".")
    if len(parts) == 1:
        return _lean_dec_digits(parts[0], 1, 6)
    if not (1 <= len(parts[0]) <= 3) or any(len(p) != 3 for p in parts[1:]):
        return None
    return _lean_dec_digits("".join(parts), 1, 6)


def _lean_skip_comma(ts: list[tuple[str, str]], i: int) -> int:
    return i + 1 if i < len(ts) and ts[i] == ("sym", ",") else i


def _lean_skip_dot(ts: list[tuple[str, str]], i: int) -> int:
    return i + 1 if i < len(ts) and ts[i] == ("sym", ".") else i


def _lean_skip_ordinal(ts: list[tuple[str, str]], i: int) -> int:
    if i < len(ts) and ts[i] in (("sym", "º"), ("sym", "°"), ("word", "o")):
        return i + 1
    return i


def _lean_match_words(
    ts: list[tuple[str, str]], i: int, words: tuple[str, ...]
) -> int | None:
    end = i + len(words)
    if end > len(ts):
        return None
    for off, w in enumerate(words):
        if ts[i + off] != ("word", w):
            return None
    return end


def _lean_consume_ext_date(ts: list[tuple[str, str]], i: int) -> tuple[int, int] | None:
    if i >= len(ts) or ts[i][0] != "num":
        return None
    dia = _lean_dec_digits(ts[i][1], 1, 2)
    if dia is None:
        return None
    j = _lean_skip_ordinal(ts, i + 1)
    if (
        j + 3 >= len(ts)
        or ts[j] != ("word", "de")
        or ts[j + 1][0] != "word"
        or ts[j + 2] != ("word", "de")
        or ts[j + 3][0] != "num"
    ):
        return None
    mes = STRICT_MONTHS_PT.get(ts[j + 1][1])
    ano = _lean_dec_digits(ts[j + 3][1], 4, 4)
    if mes is None or ano is None or not is_valid_ymd(ano, mes, dia):
        return None
    return ano * 10000 + mes * 100 + dia, j + 4


def _lean_consume_ref_lei(
    ts: list[tuple[str, str]], i: int
) -> tuple[str, int, int, int | None, int] | None:
    tipo = None
    j = i
    for words, sigla in _LEAN_TIPO_LEI_PREFIXES:
        nxt = _lean_match_words(ts, i, words)
        if nxt is not None:
            tipo = sigla
            j = nxt
            break
    if tipo is None:
        return None
    if j < len(ts) and ts[j] == ("word", "n"):
        j = _lean_skip_dot(ts, _lean_skip_ordinal(ts, _lean_skip_dot(ts, j + 1)))
    elif j < len(ts) and ts[j] == ("word", "no"):
        j = _lean_skip_dot(ts, j + 1)
    if j >= len(ts) or ts[j][0] != "num":
        return None
    num = _lean_dec_norm_num(ts[j][1])
    if num is None:
        return None
    j += 1
    if j + 1 < len(ts) and ts[j] == ("sym", "/") and ts[j + 1][0] == "num":
        y_str = ts[j + 1][1]
        if len(y_str) == 4:
            ano = _lean_dec_digits(y_str, 4, 4)
        elif len(y_str) == 2:
            y2 = _lean_dec_digits(y_str, 2, 2)
            ano = (1900 + y2 if y2 >= 50 else 2000 + y2) if y2 is not None else None
        else:
            ano = None
        if ano is None:
            return None
        return tipo, num, ano, None, j + 2
    j = _lean_skip_comma(ts, j)
    if j < len(ts) and ts[j] == ("word", "de"):
        res = _lean_consume_ext_date(ts, j + 1)
        if res is None:
            return None
        data_esc, k = res
        return tipo, num, data_esc // 10000, data_esc, k
    return None


def _lean_consume_commencement_preface(ts: list[tuple[str, str]], i: int) -> int | None:
    j = None
    for subj in (
        ("esta", "lei", "complementar"),
        ("esta", "lei", "municipal"),
        ("esta", "lei", "ordinaria"),
        ("esta", "lei"),
    ):
        nxt = _lean_match_words(ts, i, subj)
        if nxt is not None:
            j = nxt
            break
    if j is None:
        return None
    k = _lean_match_words(ts, j, ("entra", "em", "vigor"))
    if k is None:
        k = _lean_match_words(ts, j, ("entrara", "em", "vigor"))
    if k is None:
        return None
    k = _lean_skip_comma(ts, k)
    m = _lean_match_words(ts, k, ("na", "data", "de", "sua", "publicacao"))
    if m is None:
        m = _lean_match_words(ts, k, ("na", "data", "da", "sua", "publicacao"))
    if m is None:
        for pref in (("no", "dia"), ("a", "partir", "de"), ("em",)):
            p_end = _lean_match_words(ts, k, pref)
            if p_end is not None:
                dt = _lean_consume_ext_date(ts, p_end)
                if dt is not None:
                    m = dt[1]
                break
    if m is None or m >= len(ts) or ts[m] != ("sym", ","):
        return None
    return m + 1


def _lean_consume_repeal_verb(ts: list[tuple[str, str]], i: int) -> int | None:
    if i + 1 < len(ts) and ts[i] == ("word", "fica") and ts[i + 1][0] == "word":
        if ts[i + 1][1] in ("revogada", "revogado", "revogadas", "revogados"):
            return i + 2
    if i + 1 < len(ts) and ts[i] == ("word", "ficam") and ts[i + 1][0] == "word":
        if ts[i + 1][1] in ("revogadas", "revogados", "revogada", "revogado"):
            return i + 2
    if (
        i + 2 < len(ts)
        and ts[i][0] == "word"
        and ts[i][1] in ("revoga", "revogam", "revogando")
        and ts[i + 1] == ("sym", "-")
        and ts[i + 2] == ("word", "se")
    ):
        return i + 3
    if i < len(ts) and ts[i] == ("word", "revoga"):
        return i + 1
    return None


def _lean_consume_disp_contrario_esp(ts: list[tuple[str, str]], i: int) -> int | None:
    if i >= len(ts) or ts[i][0] != "word":
        return None
    w = ts[i][1]
    if w not in ("revogada", "revogadas", "revogando"):
        return None
    j = i + 1
    if (
        w == "revogando"
        and j + 1 < len(ts)
        and ts[j] == ("sym", "-")
        and ts[j + 1] == ("word", "se")
    ):
        j += 2
    k = _lean_match_words(ts, j, ("as", "disposicoes", "em", "contrario"))
    if k is None:
        return None
    k = _lean_skip_comma(ts, k)
    for esp in (("especialmente",), ("em", "especial")):
        nxt = _lean_match_words(ts, k, esp)
        if nxt is not None:
            return nxt
    return None


def _lean_skip_integral_and_article(ts: list[tuple[str, str]], i: int) -> int:
    cand = _lean_skip_comma(ts, i)
    j = i
    for mod in (
        ("na", "integra"),
        ("integralmente",),
        ("em", "seu", "inteiro", "teor"),
        ("em", "sua", "totalidade"),
        ("totalmente",),
    ):
        nxt = _lean_match_words(ts, cand, mod)
        if nxt is not None:
            j = _lean_skip_comma(ts, nxt)
            break
    if j < len(ts) and ts[j] in (("word", "a"), ("word", "o")):
        j += 1
    return j


def _lean_consume_amendment_attribution(ts: list[tuple[str, str]], i: int) -> bool:
    if i >= len(ts) or ts[i] != ("sym", ","):
        return False
    j = _lean_match_words(
        ts, i + 1, ("com", "as", "alteracoes", "introduzidas", "a", "partir")
    )
    if j is None or j >= len(ts) or ts[j] not in (("word", "da"), ("word", "do")):
        return False
    ref = _lean_consume_ref_lei(ts, j + 1)
    if ref is None:
        return False
    end = ref[4]
    return ts[end:] == [("sym", ".")]


def _lean_consume_ementa_tail(
    ts: list[tuple[str, str]], i: int
) -> list[tuple[str, str]] | None:
    if i + 1 >= len(ts) or ts[i] != ("sym", ",") or ts[i + 1] != ("word", "que"):
        return None
    acc: list[tuple[str, str]] = []
    j = i + 2
    while j < len(ts):
        if j == len(ts) - 1 and ts[j] == ("sym", "."):
            return acc if acc else None
        if ts[j] == ("sym", ";"):
            return None
        if _lean_consume_amendment_attribution(ts, j):
            return acc if acc else None
        acc.append(ts[j])
        j += 1
    return None


def _strip_trailing_dot_tokens(
    ts: list[tuple[str, str]],
) -> list[tuple[str, str]]:
    return ts[:-1] if ts and ts[-1] == ("sym", ".") else ts


def decode_repeal_clause_norms_strict(quote: str) -> list[dict] | None:
    """Decode an operative whole-norm repeal clause matching `BrLaw.Evidencia.decodificarClausulaRevogacaoNormas`."""
    ts = _tokenize_lean_text(quote)
    i = _lean_consume_commencement_preface(ts, 0)
    if i is None:
        i = 0
    rest = _lean_consume_repeal_verb(ts, i)
    if rest is None:
        rest = _lean_consume_disp_contrario_esp(ts, i)
    if rest is None:
        return None
    ref1 = _lean_consume_ref_lei(ts, _lean_skip_integral_and_article(ts, rest))
    if ref1 is None:
        return None
    tipo1, num1, ano1, data_esc1, tail_idx = ref1
    if (
        tail_idx + 1 < len(ts)
        and ts[tail_idx] == ("sym", ",")
        and ts[tail_idx + 1] == ("word", "que")
    ):
        em_toks = _lean_consume_ementa_tail(ts, tail_idx)
        if em_toks is None:
            return None
        return [
            {
                "tipo": tipo1,
                "numero": num1,
                "ano": ano1,
                "artigo": 0,
                "data_escrita": data_esc1,
                "ementa_citada": em_toks,
            }
        ]
    events = [
        {
            "tipo": tipo1,
            "numero": num1,
            "ano": ano1,
            "artigo": 0,
            "data_escrita": data_esc1,
            "ementa_citada": None,
        }
    ]
    while True:
        if tuple(ts[tail_idx:]) in _LEAN_WHOLE_NORM_TAILS:
            return events
        if (
            tail_idx + 1 < len(ts)
            and ts[tail_idx] == ("sym", ",")
            and ts[tail_idx + 1] == ("word", "e")
        ):
            nxt = tail_idx + 2
        elif tail_idx < len(ts) and ts[tail_idx] in (("sym", ","), ("word", "e")):
            nxt = tail_idx + 1
        else:
            return None
        ref_n = _lean_consume_ref_lei(ts, _lean_skip_integral_and_article(ts, nxt))
        if ref_n is None:
            return None
        tipo_n, num_n, ano_n, data_esc_n, tail_idx = ref_n
        events.append(
            {
                "tipo": tipo_n,
                "numero": num_n,
                "ano": ano_n,
                "artigo": 0,
                "data_escrita": data_esc_n,
                "ementa_citada": None,
            }
        )


def ementa_citada_matches_catalog_text(
    em_cit: list[tuple[str, str]], catalog_ementa: str
) -> bool:
    """Mirror `BrLaw.Evidencia.ementaCitadaConfereComCatalogo` on raw catalog ementa text."""
    if not em_cit or not catalog_ementa:
        return False
    return em_cit == _strip_trailing_dot_tokens(_tokenize_lean_text(catalog_ementa))


def repeal_events_match_meta(
    events: list[dict] | None, meta: NormaMeta
) -> tuple[bool, bool]:
    """Return `(matches, uses_ementa)` mirroring `BrLaw.Evidencia.eventosRevogamAlvoIntegral`."""
    if not events:
        return False, False
    num = _parse_positive_norm_num(meta.numero)
    if num is None:
        return False, False
    tipo_upper = meta.tipo_sigla.upper()
    matching = [
        ev
        for ev in events
        if ev["tipo"] == tipo_upper and ev["numero"] == num and ev["ano"] == meta.ano
    ]
    if not matching:
        return False, False
    uses_ementa = False
    for ev in matching:
        if ev["artigo"] != 0 or not _decoded_key_matches_meta(ev, meta):
            return False, False
        em_cit = ev.get("ementa_citada")
        if em_cit is not None:
            if not ementa_citada_matches_catalog_text(em_cit, meta.ementa):
                return False, False
            uses_ementa = True
    return True, uses_ementa


def decode_repeal_clause_strict(quote: str) -> dict | None:
    """Decode an operative repeal clause matching `BrLaw.Evidencia.decodificarClausulaRevogacao`."""
    m = _STRICT_REVOGA_ARTIGO_RE.match(quote)
    if m:
        num = _parse_positive_norm_num(m.group("num"))
        yd = _decode_norm_year_and_date(
            m.group("y_slash"), m.group("w_dia"), m.group("w_mes"), m.group("w_ano")
        )
        art_n = int(m.group("art"))
        if num is None or yd is None or art_n <= 0:
            return None
        ano, data_escrita = yd
        tipo = _decode_strict_norm_tipo(m.group("tipo"))
        art = encode_artigo(
            art_n, m.group("art_suf").upper() if m.group("art_suf") else None
        )
        return {
            "tipo": tipo,
            "numero": num,
            "ano": ano,
            "artigo": art,
            "data_escrita": data_escrita,
        }
    m = _STRICT_REVOGA_NORMA_RE.match(quote)
    if m:
        num = _parse_positive_norm_num(m.group("num"))
        yd = _decode_norm_year_and_date(
            m.group("y_slash"), m.group("w_dia"), m.group("w_mes"), m.group("w_ano")
        )
        if num is None or yd is None:
            return None
        ano, data_escrita = yd
        tipo = _decode_strict_norm_tipo(m.group("tipo"))
        return {
            "tipo": tipo,
            "numero": num,
            "ano": ano,
            "artigo": 0,
            "data_escrita": data_escrita,
        }
    return None


def decode_consolidated_repeal_header_strict(quote: str) -> dict | None:
    """Decode a parenthesized consolidated repeal header matching
    `BrLaw.Evidencia.decodificarCabecalhoRevogacao`."""
    m = _STRICT_CABECALHO_REVOGACAO_RE.match(quote)
    if not m:
        return None
    num = _parse_positive_norm_num(m.group("num"))
    yd = _decode_norm_year_and_date(
        m.group("y_slash"), m.group("w_dia"), m.group("w_mes"), m.group("w_ano")
    )
    if num is None or yd is None:
        return None
    ano, data_escrita = yd
    tipo = _decode_strict_norm_tipo(m.group("tipo"))
    return {
        "tipo": tipo,
        "numero": num,
        "ano": ano,
        "data_escrita": data_escrita,
    }


def _decode_hier_match(m: re.Match[str], operacao: str) -> dict | None:
    gd = m.groupdict()
    has_par1 = bool(gd.get("par1") or gd.get("par1_u"))
    has_par2 = bool(gd.get("par2") or gd.get("par2_u"))
    if has_par1 and has_par2:
        return None
    num = _parse_positive_norm_num(gd["num"])
    yd = _decode_norm_year_and_date(
        gd.get("y_slash"), gd.get("w_dia"), gd.get("w_mes"), gd.get("w_ano")
    )
    if num is None or yd is None:
        return None
    ano, data_escrita = yd
    tipo = _decode_strict_norm_tipo(gd["tipo"])

    art_raw = gd.get("art") or gd.get("art1") or gd.get("art2")
    art_suf = gd.get("art_suf") or gd.get("art1_suf") or gd.get("art2_suf")
    art = 0
    if art_raw:
        art_n = int(art_raw)
        if art_n <= 0:
            return None
        art = encode_artigo(art_n, art_suf.upper() if art_suf else None)

    par = 0
    if gd.get("par1_u") or gd.get("par2_u"):
        par = encode_paragrafo(unico=True)
    elif gd.get("par1"):
        par_n = int(gd["par1"])
        if par_n <= 0:
            return None
        par = encode_paragrafo(
            par_n, gd["par1_suf"].upper() if gd.get("par1_suf") else None
        )
    elif gd.get("par2"):
        par_n = int(gd["par2"])
        if par_n <= 0:
            return None
        par = encode_paragrafo(
            par_n, gd["par2_suf"].upper() if gd.get("par2_suf") else None
        )

    return {
        "operacao": operacao,
        "tipo": tipo,
        "numero": num,
        "ano": ano,
        "artigo": art,
        "paragrafo": par,
        "data_escrita": data_escrita,
    }


def decode_hierarchy_clause_strict(quote: str) -> dict | None:
    """Decode an operative repeal/amendment clause matching `BrLaw.Evidencia.decodificarClausulaHierarquia`."""
    dec_rev = decode_repeal_clause_strict(quote)
    if dec_rev is not None:
        return {
            "operacao": "revoga",
            "tipo": dec_rev["tipo"],
            "numero": dec_rev["numero"],
            "ano": dec_rev["ano"],
            "artigo": dec_rev["artigo"],
            "paragrafo": 0,
            "data_escrita": dec_rev["data_escrita"],
        }
    for pattern, op in (
        (_STRICT_HIER_REVOGA_DISP_RE, "revoga"),
        (_STRICT_HIER_ALTERA_RE, "altera"),
        (_STRICT_HIER_ACRESCENTA_RE, "altera"),
        (_STRICT_HIER_PASSA_VIGORAR_RE, "altera"),
    ):
        m = pattern.match(quote)
        if m:
            return _decode_hier_match(m, op)
    return None


_COLLISION_CHAR_FOLD: dict[str, str] = {
    **dict.fromkeys("AÁÀÂÃÄáàâãä", "a"),
    "B": "b",
    **dict.fromkeys("CÇç", "c"),
    "D": "d",
    **dict.fromkeys("EÉÈÊËéèêë", "e"),
    "F": "f",
    "G": "g",
    "H": "h",
    **dict.fromkeys("IÍÌÎÏíìîï", "i"),
    "J": "j",
    "K": "k",
    "L": "l",
    "M": "m",
    "N": "n",
    **dict.fromkeys("OÓÒÔÕÖóòôõö", "o"),
    "P": "p",
    "Q": "q",
    "R": "r",
    "S": "s",
    "T": "t",
    **dict.fromkeys("UÚÙÛÜúùûü", "u"),
    "V": "v",
    "W": "w",
    "X": "x",
    "Y": "y",
    "Z": "z",
}

_COLLISION_ORDINAL_LIVRO: dict[str, str] = {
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


def _tokenize_evidencia_texto(s: str) -> list[tuple[str, str]]:
    """Tokenize text identically to `BrLaw.Evidencia.tokenizarTexto`."""
    toks: list[tuple[str, str]] = []
    mode = "idle"
    buf: list[str] = []

    def _flush() -> None:
        nonlocal mode, buf
        if mode == "word":
            toks.append(("word", "".join(buf)))
        elif mode == "num":
            toks.append(("num", "".join(buf)))
        elif mode == "num_dot":
            toks.append(("num", "".join(buf)))
            toks.append(("sym", "."))
        mode = "idle"
        buf = []

    for c in s:
        folded = _COLLISION_CHAR_FOLD.get(c, c)
        is_space = c in (" ", "\t", "\n", "\r", "\u00a0")
        is_digit = "0" <= c <= "9"
        is_letter = "a" <= folded <= "z"
        if mode == "num_dot":
            if is_digit:
                buf.append(".")
                buf.append(c)
                mode = "num"
                continue
            _flush()
        elif mode == "num":
            if is_digit:
                buf.append(c)
                continue
            if c == ".":
                mode = "num_dot"
                continue
            _flush()
        elif mode == "word":
            if is_letter:
                buf.append(folded)
                continue
            _flush()

        if is_space:
            continue
        if is_digit:
            mode = "num"
            buf = [c]
        elif is_letter:
            mode = "word"
            buf = [folded]
        else:
            toks.append(("sym", c))

    _flush()
    return toks


def _tok_match_words(
    toks: list[tuple[str, str]], i: int, words: tuple[str, ...]
) -> int | None:
    if i + len(words) > len(toks):
        return None
    for off, w in enumerate(words):
        if toks[i + off] != ("word", w):
            return None
    return i + len(words)


def _tok_skip_comma(toks: list[tuple[str, str]], i: int) -> int:
    return i + 1 if i < len(toks) and toks[i] == ("sym", ",") else i


def _tok_skip_dot(toks: list[tuple[str, str]], i: int) -> int:
    return i + 1 if i < len(toks) and toks[i] == ("sym", ".") else i


def _tok_skip_ordinal(toks: list[tuple[str, str]], i: int) -> int:
    if i < len(toks) and toks[i] in (("sym", "º"), ("sym", "°"), ("word", "o")):
        return i + 1
    return i


def _tok_dec_nat(s: str, min_len: int, max_len: int) -> int | None:
    if not (min_len <= len(s) <= max_len) or not s.isascii() or not s.isdigit():
        return None
    return int(s)


def _tok_consume_suffix(toks: list[tuple[str, str]], i: int) -> tuple[int, int]:
    if (
        i + 1 < len(toks)
        and toks[i] == ("sym", "-")
        and toks[i + 1][0] == "word"
        and len(toks[i + 1][1]) == 1
        and "a" <= toks[i + 1][1] <= "z"
    ):
        return ord(toks[i + 1][1]) - ord("a") + 1, i + 2
    return 0, i


def _tok_format_suf(suf: int) -> str:
    return "" if suf == 0 else f"-{chr(ord('A') + suf - 1)}"


def _tok_consume_prep(
    toks: list[tuple[str, str]], i: int, allow_acrescimo: bool
) -> int | None:
    if i >= len(toks) or toks[i][0] != "word":
        return None
    allowed = ("da", "do", "na", "no", "a", "ao") if allow_acrescimo else ("da", "do")
    return i + 1 if toks[i][1] in allowed else None


def _tok_consume_ref_lei(
    toks: list[tuple[str, str]], i: int
) -> tuple[str, int, int, int | None, int] | None:
    tipo_patterns: tuple[tuple[tuple[str, ...], str], ...] = (
        (("emenda", "a", "lei", "organica", "municipal"), "ELO"),
        (("emenda", "a", "lei", "organica"), "ELO"),
        (("lei", "complementar", "municipal"), "LC"),
        (("lei", "complementar"), "LC"),
        (("lei", "organica", "municipal"), "LOM"),
        (("lei", "organica"), "LOM"),
        (("lei", "municipal"), "LO"),
        (("lei", "ordinaria"), "LO"),
        (("lei",), "LO"),
    )
    tipo: str | None = None
    j = i
    for pat, sigla in tipo_patterns:
        nxt = _tok_match_words(toks, i, pat)
        if nxt is not None:
            tipo = sigla
            j = nxt
            break
    if tipo is None:
        return None

    if j < len(toks) and toks[j] == ("word", "n"):
        j = _tok_skip_dot(toks, _tok_skip_ordinal(toks, _tok_skip_dot(toks, j + 1)))
    elif j < len(toks) and toks[j] == ("word", "no"):
        j = _tok_skip_dot(toks, j + 1)

    if j >= len(toks) or toks[j][0] != "num":
        return None
    num_raw = toks[j][1]
    digits = num_raw.replace(".", "")
    if not digits.isdigit() or not (1 <= len(digits) <= 5):
        return None
    if "." in num_raw:
        parts = num_raw.split(".")
        if len(parts) != 2 or not (1 <= len(parts[0]) <= 2) or len(parts[1]) != 3:
            return None
    numero_int = int(digits)
    if numero_int <= 0:
        return None
    j += 1

    if j + 1 < len(toks) and toks[j] == ("sym", "/") and toks[j + 1][0] == "num":
        y_str = toks[j + 1][1]
        if len(y_str) == 4 and y_str.isdigit():
            ano = int(y_str)
            if not (1900 <= ano <= 2100):
                return None
        elif len(y_str) == 2 and y_str.isdigit():
            yy = int(y_str)
            ano = 2000 + yy if yy <= 30 else 1900 + yy
        else:
            return None
        return tipo, numero_int, ano, None, j + 2

    j1 = _tok_skip_comma(toks, j)
    if j1 + 1 < len(toks) and toks[j1] == ("word", "de") and toks[j1 + 1][0] == "num":
        d_val = _tok_dec_nat(toks[j1 + 1][1], 1, 2)
        j2 = _tok_skip_ordinal(toks, j1 + 2)
        if (
            d_val is not None
            and j2 + 3 < len(toks)
            and toks[j2] == ("word", "de")
            and toks[j2 + 1][0] == "word"
            and toks[j2 + 2] == ("word", "de")
            and toks[j2 + 3][0] == "num"
        ):
            mes = MONTHS_PT.get(toks[j2 + 1][1])
            ano_val = _tok_dec_nat(toks[j2 + 3][1], 4, 4)
            if (
                mes is not None
                and ano_val is not None
                and is_valid_ymd(ano_val, mes, d_val)
            ):
                data_esc = ano_val * 10000 + mes * 100 + d_val
                return tipo, numero_int, ano_val, data_esc, j2 + 4
    return None


def _tok_consume_artigo(toks: list[tuple[str, str]], i: int) -> tuple[int, int] | None:
    if i >= len(toks) or toks[i] not in (("word", "art"), ("word", "artigo")):
        return None
    j = _tok_skip_dot(toks, i + 1)
    if j >= len(toks) or toks[j][0] != "num":
        return None
    n = _tok_dec_nat(toks[j][1], 1, 4)
    if n is None or n <= 0:
        return None
    j = _tok_skip_ordinal(toks, j + 1)
    suf, j = _tok_consume_suffix(toks, j)
    return n * 100 + suf, j


def _tok_consume_paragrafo(
    toks: list[tuple[str, str]], i: int
) -> tuple[int, int] | None:
    nxt = _tok_match_words(toks, i, ("paragrafo", "unico"))
    if nxt is not None:
        return 1, nxt
    if i + 1 < len(toks) and toks[i] in (("sym", "§"), ("word", "paragrafo")):
        if toks[i + 1][0] != "num":
            return None
        n = _tok_dec_nat(toks[i + 1][1], 1, 3)
        if n is None or n <= 0:
            return None
        j = _tok_skip_ordinal(toks, i + 2)
        suf, j = _tok_consume_suffix(toks, j)
        return n * 100 + suf, j
    return None


def _tok_consume_inciso(
    toks: list[tuple[str, str]], i: int
) -> tuple[str, int, int] | None:
    if i + 1 < len(toks) and toks[i] == ("word", "inciso") and toks[i + 1][0] == "word":
        rom = toks[i + 1][1].upper()
        if roman_to_int(rom, strict=True) is None:
            return None
        suf, j = _tok_consume_suffix(toks, i + 2)
        return rom, suf, j
    return None


def _tok_consume_alinea(
    toks: list[tuple[str, str]], i: int
) -> tuple[str, int, int] | None:
    if i >= len(toks) or toks[i] != ("word", "alinea"):
        return None
    j = i + 1
    quotes = ('"', "'", "“", "”", "‘", "’")
    if j < len(toks) and toks[j][0] == "sym" and toks[j][1] in quotes:
        j += 1
    if j >= len(toks) or toks[j][0] != "word":
        return None
    w = toks[j][1]
    if len(w) != 1 or not ("a" <= w <= "z"):
        return None
    suf, j = _tok_consume_suffix(toks, j + 1)
    if j < len(toks) and toks[j][0] == "sym" and toks[j][1] in quotes:
        j += 1
    if j < len(toks) and toks[j] == ("sym", ")"):
        j += 1
    return w, suf, j


def _tok_consume_item(
    toks: list[tuple[str, str]], i: int
) -> tuple[int, int, int] | None:
    if i + 1 < len(toks) and toks[i] == ("word", "item") and toks[i + 1][0] == "num":
        n = _tok_dec_nat(toks[i + 1][1], 1, 4)
        if n is None or n <= 0:
            return None
        suf, j = _tok_consume_suffix(toks, i + 2)
        return n, suf, j
    return None


def _tok_consume_div_val(
    toks: list[tuple[str, str]], i: int, allow_ord: bool
) -> tuple[str, int] | None:
    if i >= len(toks):
        return None
    kind, val = toks[i]
    if kind == "num":
        n = _tok_dec_nat(val, 1, 4)
        if n is None or n <= 0:
            return None
        return str(n), _tok_skip_ordinal(toks, i + 1)
    if kind == "word":
        if allow_ord and val in _COLLISION_ORDINAL_LIVRO:
            return _COLLISION_ORDINAL_LIVRO[val], i + 1
        rom = val.upper()
        if roman_to_int(rom, strict=True) is not None:
            return rom, i + 1
    return None


def _tok_consume_dispositivo_colisao(
    toks: list[tuple[str, str]], i: int, allow_acrescimo: bool
) -> tuple[str, str, int, int, int | None, int] | None:
    j = i + 1 if i < len(toks) and toks[i] in (("word", "a"), ("word", "o")) else i

    # Shape 1: article-rooted device
    k = j
    item_pre: tuple[int, int] | None = None
    res_it = _tok_consume_item(toks, k)
    if res_it is not None:
        nxt = _tok_consume_prep(toks, _tok_skip_comma(toks, res_it[2]), allow_acrescimo)
        if nxt is None:
            return None
        item_pre = (res_it[0], res_it[1])
        k = nxt

    ali_pre: tuple[str, int] | None = None
    res_al = _tok_consume_alinea(toks, k)
    if res_al is not None:
        nxt = _tok_consume_prep(toks, _tok_skip_comma(toks, res_al[2]), allow_acrescimo)
        if nxt is None:
            return None
        ali_pre = (res_al[0], res_al[1])
        k = nxt

    inc_pre: tuple[str, int] | None = None
    res_inc = _tok_consume_inciso(toks, k)
    if res_inc is not None:
        nxt = _tok_consume_prep(
            toks, _tok_skip_comma(toks, res_inc[2]), allow_acrescimo
        )
        if nxt is None:
            return None
        inc_pre = (res_inc[0], res_inc[1])
        k = nxt

    cap_pre = False
    par_pre = 0
    if k < len(toks) and toks[k] == ("word", "caput"):
        nxt = _tok_consume_prep(toks, _tok_skip_comma(toks, k + 1), allow_acrescimo)
        if nxt is None:
            return None
        cap_pre = True
        k = nxt
    else:
        res_par = _tok_consume_paragrafo(toks, k)
        if res_par is not None:
            nxt = _tok_consume_prep(
                toks, _tok_skip_comma(toks, res_par[1]), allow_acrescimo
            )
            if nxt is None:
                return None
            par_pre = res_par[0]
            k = nxt

    res_art = _tok_consume_artigo(toks, k)
    if res_art is not None:
        art, k = res_art
        k = _tok_skip_comma(toks, k)
        cap_fin, par_fin = cap_pre, par_pre
        if not cap_pre and par_pre == 0:
            if k < len(toks) and toks[k] == ("word", "caput"):
                cap_fin = True
                k = _tok_skip_comma(toks, k + 1)
            else:
                rp2 = _tok_consume_paragrafo(toks, k)
                if rp2 is not None:
                    par_fin = rp2[0]
                    k = _tok_skip_comma(toks, rp2[1])
        inc_fin = inc_pre
        if inc_fin is None:
            ri2 = _tok_consume_inciso(toks, k)
            if ri2 is not None:
                inc_fin = (ri2[0], ri2[1])
                k = _tok_skip_comma(toks, ri2[2])
        ali_fin = ali_pre
        if ali_fin is None:
            ra2 = _tok_consume_alinea(toks, k)
            if ra2 is not None:
                ali_fin = (ra2[0], ra2[1])
                k = _tok_skip_comma(toks, ra2[2])
        item_fin = item_pre
        if item_fin is None:
            rit2 = _tok_consume_item(toks, k)
            if rit2 is not None:
                item_fin = (rit2[0], rit2[1])
                k = _tok_skip_comma(toks, rit2[2])

        k_prep = _tok_consume_prep(toks, k, allow_acrescimo)
        if k_prep is None:
            return None
        ref = _tok_consume_ref_lei(toks, k_prep)
        if ref is None:
            return None
        disp = f"art.{art // 100}{_tok_format_suf(art % 100)}"
        if cap_fin:
            disp += ":caput"
        elif par_fin == 1:
            disp += ":par.unico"
        elif par_fin >= 100:
            disp += f":par.{par_fin // 100}{_tok_format_suf(par_fin % 100)}"
        if inc_fin is not None:
            disp += f":inc.{inc_fin[0]}{_tok_format_suf(inc_fin[1])}"
        if ali_fin is not None:
            disp += f":al.{ali_fin[0]}{_tok_format_suf(ali_fin[1])}"
        if item_fin is not None:
            disp += f":item.{item_fin[0]}{_tok_format_suf(item_fin[1])}"
        return disp, ref[0], ref[1], ref[2], ref[3], ref[4]

    # Shape 2: structural divisions
    div_parts: list[str] = []
    cur = j
    for chave, allow_ord in (
        ("livro", True),
        ("titulo", False),
        ("capitulo", False),
        ("secao", False),
        ("subsecao", False),
    ):
        cand = _tok_skip_comma(toks, cur) if div_parts else cur
        if cand < len(toks) and toks[cand] == ("word", chave):
            val_res = _tok_consume_div_val(toks, cand + 1, allow_ord)
            if val_res is not None:
                div_parts.append(f"{chave}.{val_res[0]}")
                cur = val_res[1]
    if not div_parts:
        return None
    k_prep = _tok_consume_prep(toks, _tok_skip_comma(toks, cur), allow_acrescimo)
    if k_prep is None:
        return None
    ref = _tok_consume_ref_lei(toks, k_prep)
    if ref is None:
        return None
    return ":".join(div_parts), ref[0], ref[1], ref[2], ref[3], ref[4]


def _tok_fim_passa_a_vigorar(toks: list[tuple[str, str]], i: int) -> bool:
    if i + 3 >= len(toks):
        return False
    if toks[i] not in (("word", "passa"), ("word", "passam")):
        return False
    if toks[i + 1] != ("word", "a"):
        return False
    if toks[i + 2] not in (("word", "vigorar"), ("word", "ter")):
        return False
    j = i + 3
    if j < len(toks) and toks[j] == ("word", "com"):
        j += 1
    return toks[j:] in (
        [("word", "a"), ("word", "seguinte"), ("word", "redacao"), ("sym", ":")],
        [("word", "a"), ("word", "seguinte"), ("word", "alteracao"), ("sym", ":")],
    )


def _tok_fim_clausula_alteracao_colisao(toks: list[tuple[str, str]], i: int) -> bool:
    tail = toks[i:]
    if tail in ([("sym", ".")], [("sym", ":")]):
        return True
    j = _tok_skip_comma(toks, i)
    if toks[j:] in (
        [
            ("word", "com"),
            ("word", "a"),
            ("word", "seguinte"),
            ("word", "redacao"),
            ("sym", ":"),
        ],
        [
            ("word", "com"),
            ("word", "a"),
            ("word", "seguinte"),
            ("word", "alteracao"),
            ("sym", ":"),
        ],
    ):
        return True
    if j < len(toks) and toks[j] == ("word", "que"):
        j += 1
    return _tok_fim_passa_a_vigorar(toks, j)


def decode_collision_action_clause_strict(quote: str) -> dict | None:
    """Decode an operative device action clause matching `BrLaw.Evidencia.decodificarClausulaAcaoDispositivo`."""
    toks = _tokenize_evidencia_texto(quote)
    if not toks:
        return None

    # 1. Revoga
    rev_idx: int | None = None
    if len(toks) >= 2 and toks[0] in (("word", "fica"), ("word", "ficam")):
        if toks[1][0] == "word" and toks[1][1] in (
            "revogada",
            "revogado",
            "revogadas",
            "revogados",
            "suprimida",
            "suprimido",
            "suprimidas",
            "suprimidos",
        ):
            rev_idx = 2
    elif (
        len(toks) >= 3
        and toks[0][0] == "word"
        and toks[0][1] in ("revoga", "revogam", "suprime", "suprimem")
        and toks[1] == ("sym", "-")
        and toks[2] == ("word", "se")
    ):
        rev_idx = 3
    elif toks[0][0] == "word" and toks[0][1] in (
        "revoga",
        "revogam",
        "suprime",
        "suprimem",
    ):
        rev_idx = 1

    if rev_idx is not None:
        res = _tok_consume_dispositivo_colisao(toks, rev_idx, False)
        if res is not None and toks[res[5] :] == [("sym", ".")]:
            return {
                "operacao": "revoga",
                "dispositivo": res[0],
                "tipo": res[1],
                "numero": res[2],
                "ano": res[3],
                "data_escrita": res[4],
            }
        return None

    # 2. Altera (direct verb)
    alt_idx: int | None = None
    if len(toks) >= 2 and toks[0] in (("word", "fica"), ("word", "ficam")):
        if toks[1][0] == "word" and toks[1][1] in (
            "alterada",
            "alterado",
            "alteradas",
            "alterados",
            "modificada",
            "modificado",
            "modificadas",
            "modificados",
        ):
            alt_idx = 2
    elif (
        len(toks) >= 3
        and toks[0][0] == "word"
        and toks[0][1] in ("altera", "alteram", "modifica", "modificam")
        and toks[1] == ("sym", "-")
        and toks[2] == ("word", "se")
    ):
        alt_idx = 3
    elif toks[0][0] == "word" and toks[0][1] in (
        "altera",
        "alteram",
        "modifica",
        "modificam",
    ):
        alt_idx = 1
    elif (
        len(toks) >= 4
        and toks[0] in (("word", "da"), ("word", "dao"))
        and toks[1] == ("word", "nova")
        and toks[2] == ("word", "redacao")
        and toks[3] in (("word", "ao"), ("word", "a"))
    ):
        alt_idx = 4

    if alt_idx is not None:
        if (
            alt_idx + 2 < len(toks)
            and toks[alt_idx] == ("word", "a")
            and toks[alt_idx + 1] == ("word", "redacao")
            and toks[alt_idx + 2] in (("word", "do"), ("word", "da"))
        ):
            alt_idx += 3
        res = _tok_consume_dispositivo_colisao(toks, alt_idx, False)
        if res is not None and _tok_fim_clausula_alteracao_colisao(toks, res[5]):
            return {
                "operacao": "altera",
                "dispositivo": res[0],
                "tipo": res[1],
                "numero": res[2],
                "ano": res[3],
                "data_escrita": res[4],
            }
        return None

    # 3. Acrescimo
    acr_idx: int | None = None
    if len(toks) >= 2 and toks[0] in (("word", "fica"), ("word", "ficam")):
        if toks[1][0] == "word" and toks[1][1] in (
            "acrescentado",
            "acrescentada",
            "acrescentados",
            "acrescentadas",
            "acrescido",
            "acrescida",
            "acrescidos",
            "acrescidas",
            "incluido",
            "incluida",
            "incluidos",
            "incluidas",
        ):
            acr_idx = 2
    elif (
        len(toks) >= 3
        and toks[0][0] == "word"
        and toks[0][1]
        in ("acrescenta", "acrescentam", "acresce", "acrescem", "inclui", "incluem")
        and toks[1] == ("sym", "-")
        and toks[2] == ("word", "se")
    ):
        acr_idx = 3
    elif toks[0][0] == "word" and toks[0][1] in (
        "acrescenta",
        "acrescentam",
        "acresce",
        "acrescem",
        "inclui",
        "incluem",
    ):
        acr_idx = 1

    if acr_idx is not None:
        res = _tok_consume_dispositivo_colisao(toks, acr_idx, True)
        if res is not None and _tok_fim_clausula_alteracao_colisao(toks, res[5]):
            return {
                "operacao": "altera",
                "dispositivo": res[0],
                "tipo": res[1],
                "numero": res[2],
                "ano": res[3],
                "data_escrita": res[4],
            }
        return None

    # 4. Subject-first alteration
    res = _tok_consume_dispositivo_colisao(toks, 0, False)
    if res is not None and _tok_fim_passa_a_vigorar(
        toks, _tok_skip_comma(toks, res[5])
    ):
        return {
            "operacao": "altera",
            "dispositivo": res[0],
            "tipo": res[1],
            "numero": res[2],
            "ano": res[3],
            "data_escrita": res[4],
        }
    return None


def decode_collision_vigencia_clause_strict(quote: str) -> dict | None:
    """Decode a commencement clause matching `BrLaw.Evidencia.decodificarClausulaVigenciaColisao`."""
    toks = _tokenize_evidencia_texto(quote)
    if not toks:
        return None

    # Subject
    i = 0
    if toks[0] == ("word", "esta"):
        subj_pats = (
            ("esta", "lei", "complementar", "municipal"),
            ("esta", "lei", "complementar"),
            ("esta", "lei", "ordinaria"),
            ("esta", "lei", "municipal"),
            ("esta", "lei"),
            ("esta", "resolucao"),
            ("esta", "emenda", "a", "lei", "organica", "municipal"),
            ("esta", "emenda", "a", "lei", "organica"),
            ("esta", "emenda"),
        )
        matched = None
        for pat in subj_pats:
            matched = _tok_match_words(toks, 0, pat)
            if matched is not None:
                break
        if matched is None:
            return None
        i = matched
    elif (
        len(toks) >= 2
        and toks[0] == ("word", "este")
        and toks[1] == ("word", "decreto")
    ):
        i = 2
    elif (
        len(toks) >= 2 and toks[0] == ("word", "a") and toks[1] == ("word", "presente")
    ):
        subj_pats = (
            ("a", "presente", "lei", "complementar", "municipal"),
            ("a", "presente", "lei", "complementar"),
            ("a", "presente", "lei", "ordinaria"),
            ("a", "presente", "lei", "municipal"),
            ("a", "presente", "lei"),
            ("a", "presente", "resolucao"),
            ("a", "presente", "emenda", "a", "lei", "organica", "municipal"),
            ("a", "presente", "emenda", "a", "lei", "organica"),
            ("a", "presente", "emenda"),
        )
        matched = None
        for pat in subj_pats:
            matched = _tok_match_words(toks, 0, pat)
            if matched is not None:
                break
        if matched is None:
            return None
        i = matched
    elif (
        len(toks) >= 3
        and toks[0] == ("word", "o")
        and toks[1] == ("word", "presente")
        and toks[2] == ("word", "decreto")
    ):
        i = 3

    # Verb
    if (
        i + 2 < len(toks)
        and toks[i] in (("word", "entra"), ("word", "entrara"))
        and toks[i + 1] == ("word", "em")
        and toks[i + 2] == ("word", "vigor")
    ):
        i += 3
    elif i < len(toks) and toks[i] in (("word", "vigora"), ("word", "vigorara")):
        i += 1
    else:
        return None

    def _fim_vigencia(idx: int) -> bool:
        if toks[idx:] == [("sym", ".")]:
            return True
        j = _tok_skip_comma(toks, idx)
        return toks[j:] in (
            [
                ("word", "revogadas"),
                ("word", "as"),
                ("word", "disposicoes"),
                ("word", "em"),
                ("word", "contrario"),
                ("sym", "."),
            ],
            [
                ("word", "revogada"),
                ("word", "as"),
                ("word", "disposicoes"),
                ("word", "em"),
                ("word", "contrario"),
                ("sym", "."),
            ],
            [
                ("word", "revogando"),
                ("sym", "-"),
                ("word", "se"),
                ("word", "as"),
                ("word", "disposicoes"),
                ("word", "em"),
                ("word", "contrario"),
                ("sym", "."),
            ],
        )

    # Branch 1: na publicacao
    na_pub_pats = (
        ("na", "data", "de", "sua", "publicacao"),
        ("na", "data", "da", "sua", "publicacao"),
        ("na", "data", "da", "publicacao"),
        ("a", "partir", "da", "data", "de", "sua", "publicacao"),
        ("a", "partir", "da", "data", "da", "sua", "publicacao"),
        ("a", "partir", "da", "data", "da", "publicacao"),
        ("a", "partir", "de", "sua", "publicacao"),
        ("a", "partir", "da", "sua", "publicacao"),
        ("a", "partir", "da", "publicacao"),
        ("no", "ato", "de", "sua", "publicacao"),
    )
    for pat in na_pub_pats:
        nxt = _tok_match_words(toks, i, pat)
        if nxt is not None:
            return {"modo": "na_publicacao"} if _fim_vigencia(nxt) else None

    # Branch 2: dias pos publicacao
    j = i
    if j < len(toks) and toks[j] in (
        ("word", "decorridos"),
        ("word", "decorrido"),
        ("word", "apos"),
        ("word", "em"),
    ):
        j += 1
    else:
        nxt_np = _tok_match_words(toks, j, ("no", "prazo", "de"))
        if nxt_np is not None:
            j = nxt_np

    if j < len(toks) and toks[j][0] == "num":
        dias = _tok_dec_nat(toks[j][1], 1, 4)
        if dias is not None and 1 <= dias <= 3650:
            k = j + 1
            paren_ok = True
            if k < len(toks) and toks[k] == ("sym", "("):
                k += 1
                words_in_paren: list[str] = []
                while k < len(toks) and toks[k][0] == "word":
                    words_in_paren.append(toks[k][1])
                    k += 1
                if (
                    k >= len(toks)
                    or toks[k] != ("sym", ")")
                    or not words_in_paren
                    or _parse_cardinal_tokens(words_in_paren, allow_historic_hum=False)
                    != dias
                ):
                    paren_ok = False
                else:
                    k += 1
            if (
                paren_ok
                and k < len(toks)
                and toks[k][0] == "word"
                and (
                    (dias == 1 and toks[k][1] == "dia")
                    or (dias > 1 and toks[k][1] == "dias")
                )
            ):
                k += 1
                if k < len(toks) and toks[k] == ("word", "corridos"):
                    k += 1
                while True:
                    if _tok_match_words(toks, k, ("a", "contar")) is not None:
                        k += 2
                    elif k < len(toks) and toks[k] == ("word", "contados"):
                        k += 1
                    elif _tok_match_words(toks, k, ("a", "partir")) is not None:
                        k += 2
                    else:
                        break
                pub_tails = (
                    ("apos", "a", "data", "de", "sua", "publicacao"),
                    ("apos", "a", "data", "da", "publicacao"),
                    ("apos", "a", "sua", "publicacao"),
                    ("apos", "a", "publicacao"),
                    ("apos", "sua", "publicacao"),
                    ("da", "data", "de", "sua", "publicacao"),
                    ("da", "data", "da", "sua", "publicacao"),
                    ("da", "data", "da", "publicacao"),
                    ("de", "sua", "publicacao"),
                    ("da", "sua", "publicacao"),
                    ("da", "publicacao"),
                )
                for pat in pub_tails:
                    nxt = _tok_match_words(toks, k, pat)
                    if nxt is not None:
                        if _fim_vigencia(nxt):
                            return {"modo": "dias_pos_publicacao", "dias": dias}
                        return None
                return None

    # Branch 3: explicit date
    date_preps = (
        ("a", "partir", "do", "dia"),
        ("a", "partir", "de"),
        ("no", "dia"),
        ("na", "data", "de"),
        ("em",),
    )
    d_idx: int | None = None
    for pat in date_preps:
        nxt = _tok_match_words(toks, i, pat)
        if nxt is not None:
            d_idx = nxt
            break
    if d_idx is None:
        return None

    if (
        d_idx + 4 < len(toks)
        and toks[d_idx][0] == "num"
        and toks[d_idx + 1] == ("sym", "/")
        and toks[d_idx + 2][0] == "num"
        and toks[d_idx + 3] == ("sym", "/")
        and toks[d_idx + 4][0] == "num"
    ):
        dd = _tok_dec_nat(toks[d_idx][1], 1, 2)
        mm = _tok_dec_nat(toks[d_idx + 2][1], 1, 2)
        aa = _tok_dec_nat(toks[d_idx + 4][1], 4, 4)
        if (
            dd is not None
            and mm is not None
            and aa is not None
            and 1800 <= aa <= 2200
            and is_valid_ymd(aa, mm, dd)
            and _fim_vigencia(d_idx + 5)
        ):
            return {"modo": "data_explicita", "data": aa * 10000 + mm * 100 + dd}
        return None

    if d_idx < len(toks) and toks[d_idx][0] == "num":
        dd = _tok_dec_nat(toks[d_idx][1], 1, 2)
        k = _tok_skip_ordinal(toks, d_idx + 1)
        if (
            dd is not None
            and k + 3 < len(toks)
            and toks[k] == ("word", "de")
            and toks[k + 1][0] == "word"
            and toks[k + 2] == ("word", "de")
            and toks[k + 3][0] == "num"
        ):
            mm = MONTHS_PT.get(toks[k + 1][1])
            aa = _tok_dec_nat(toks[k + 3][1], 4, 4)
            if (
                mm is not None
                and aa is not None
                and 1800 <= aa <= 2200
                and is_valid_ymd(aa, mm, dd)
                and _fim_vigencia(k + 4)
            ):
                return {"modo": "data_explicita", "data": aa * 10000 + mm * 100 + dd}
    return None


def resolve_collision_effective_date_strict(
    vig: dict, data_publicacao: str | None
) -> int | None:
    """Resolve effective date matching `BrLaw.Evidencia.resolverDataVigenciaColisao`."""
    modo = vig.get("modo")
    if modo == "data_explicita":
        d = vig.get("data")
        return int(d) if isinstance(d, int) and d > 0 else None
    if not data_publicacao:
        return None
    pub_int = _valid_iso_date_int(data_publicacao)
    if pub_int <= 0:
        return None
    if modo == "na_publicacao":
        return pub_int
    if modo == "dias_pos_publicacao":
        dias = vig.get("dias")
        if not isinstance(dias, int) or not (1 <= dias <= 3650):
            return None
        ano, rem = divmod(pub_int, 10000)
        mes, dia = divmod(rem, 100)
        if not (1800 <= ano <= 2200):
            return None
        eff = date(ano, mes, dia) + timedelta(days=dias)
        return eff.year * 10000 + eff.month * 100 + eff.day
    return None


def _article_header_span(span: TextSpan | None) -> TextSpan | None:
    """Slice an article-line TextSpan down to its exact heading (`Art. 1º`, `Art. 14-A.`)."""
    if span is None:
        return None
    m = _STRICT_ART_HEAD_RE.match(span.trecho_exato)
    if not m:
        return None
    head = span.trecho_exato[: m.end()].rstrip()
    if not head:
        return None
    return TextSpan(
        inicio=span.inicio,
        fim=span.inicio + len(head),
        linha_inicio=span.linha_inicio,
        linha_fim=span.linha_inicio,
        trecho_exato=head,
    )


def decode_article_header_strict(quote: str) -> int | None:
    """Decode an article heading matching `BrLaw.Evidencia.decodificarCabecalhoArtigo`."""
    m = _STRICT_ART_HEAD_RE.fullmatch(quote.strip())
    if not m:
        return None
    n = int(m.group(1))
    if n <= 0:
        return None
    suf = m.group(2).upper() if m.group(2) else None
    return encode_artigo(n, suf)


MAX_RECORTE_CODEPOINTS = 8192
MAX_RECORTE_LINES = 256
MAX_REPEATED_WORD_LEN = 64

_TIPO_NIVEL = {
    "artigo": 0,
    "paragrafo": 1,
    "inciso": 2,
    "alinea": 3,
}


def _is_latin_letter(c: str) -> bool:
    n = ord(c)
    return (
        (65 <= n <= 90)
        or (97 <= n <= 122)
        or (0xC0 <= n <= 0xD6)
        or (0xD8 <= n <= 0xF6)
        or (0xF8 <= n <= 0xFF)
    )


def _latin_lower(c: str) -> str:
    n = ord(c)
    if (65 <= n <= 90) or (0xC0 <= n <= 0xD6) or (0xD8 <= n <= 0xDE):
        return chr(n + 32)
    return c


def decode_repeated_word_pair_strict(quote: str) -> tuple[str, str] | None:
    """Decode strict adjacent repeated word pair matching BrLaw.Texto.decodificarParPalavras."""
    parts = quote.split(" ")
    if len(parts) != 2:
        return None
    w1_raw, w2_raw = parts
    if not (
        1 <= len(w1_raw) <= MAX_REPEATED_WORD_LEN
        and 1 <= len(w2_raw) <= MAX_REPEATED_WORD_LEN
    ):
        return None
    if not (
        all(_is_latin_letter(c) for c in w1_raw)
        and all(_is_latin_letter(c) for c in w2_raw)
    ):
        return None
    w1 = "".join(_latin_lower(c) for c in w1_raw)
    w2 = "".join(_latin_lower(c) for c in w2_raw)
    return (w1, w2)


def _is_hspace(c: str) -> bool:
    return c in (" ", "\t", "\u00a0")


def _skip_hspace(s: str, i: int) -> int:
    n = len(s)
    while i < n and _is_hspace(s[i]):
        i += 1
    return i


def _rstrip_line(s: str) -> str:
    end = len(s)
    while end > 0 and (_is_hspace(s[end - 1]) or s[end - 1] == "\r"):
        end -= 1
    return s[:end]


def _is_alnum_latin(c: str) -> bool:
    return ("0" <= c <= "9") or _is_latin_letter(c)


def _leading_word_no_accent(s: str, i: int) -> str:
    out: list[str] = []
    n = len(s)
    while i < n and _is_latin_letter(s[i]):
        out.append(fold_latin1_lower(s[i]))
        i += 1
    return "".join(out)


def _parse_coupled_suffix(s: str, i: int) -> tuple[int, int] | None:
    if i >= len(s) or s[i] not in ("-", "\u2013", "\u2014"):
        return (0, i)
    if i + 1 < len(s) and "A" <= s[i + 1] <= "Z":
        if i + 2 >= len(s) or not _is_alnum_latin(s[i + 2]):
            return (ord(s[i + 1]) - ord("A") + 1, i + 2)
        return None
    if i + 1 < len(s) and (
        _is_alnum_latin(s[i + 1]) or s[i + 1] in ("-", "\u2013", "\u2014")
    ):
        return None
    return (0, i)


def _is_post_heading_delim(s: str, i: int) -> bool:
    if i >= len(s):
        return True
    ch = s[i]
    return ch in (".", ",", ":", ";", "\r", "-", "\u2013", "\u2014") or _is_hspace(ch)


def _is_article_citation_after_comma(s: str, i: int) -> bool:
    j = _skip_hspace(s, i)
    if j >= len(s) or s[j] != ",":
        return False
    j = _skip_hspace(s, j + 1)
    if j < len(s) and s[j] == "§":
        return True
    w = _leading_word_no_accent(s, j)
    return w in ("par", "inciso", "alinea")


def _is_article_citation_line(trimmed: str) -> bool:
    if trimmed.startswith("Artigo"):
        i = 6
    elif trimmed.startswith("Art"):
        i = 3
    else:
        return False
    if i < len(trimmed) and trimmed[i] == ".":
        i += 1
    i = _skip_hspace(trimmed, i)
    d_start = i
    while i < len(trimmed) and "0" <= trimmed[i] <= "9":
        i += 1
    if i == d_start or i - d_start > 4:
        return False
    j = _skip_hspace(trimmed, i)
    if j < len(trimmed) and trimmed[j] in ("º", "°", "o"):
        i = j + 1
    return _is_article_citation_after_comma(trimmed, i)


def _has_ocr_o_dot(s: str, i: int) -> bool:
    if i >= len(s) or not _is_hspace(s[i]):
        return False
    j = _skip_hspace(s, i + 1)
    return j + 1 < len(s) and s[j] == "O" and s[j + 1] == "."


def _decode_article_heading_strict(line: str) -> int | None:
    trimmed = line[_skip_hspace(line, 0) :]
    if trimmed.startswith("Artigo"):
        i = 6
        if i < len(trimmed) and trimmed[i] == ".":
            i += 1
        elif i >= len(trimmed) or not _is_hspace(trimmed[i]):
            return None
    elif trimmed.startswith("Art."):
        i = 4
    elif trimmed.startswith("Art"):
        i = 3
        if i >= len(trimmed) or not _is_hspace(trimmed[i]):
            return None
    else:
        return None
    i = _skip_hspace(trimmed, i)
    d_start = i
    while i < len(trimmed) and "0" <= trimmed[i] <= "9":
        i += 1
    if i == d_start or i - d_start > 4:
        return None
    num = int(trimmed[d_start:i])
    if num == 0 or _has_ocr_o_dot(trimmed, i):
        return None
    j = _skip_hspace(trimmed, i)
    if j < len(trimmed) and trimmed[j] in ("º", "°"):
        i = j + 1
    suf_res = _parse_coupled_suffix(trimmed, i)
    if suf_res is None:
        return None
    suf, i = suf_res
    if not _is_post_heading_delim(trimmed, i):
        return None
    if _is_article_citation_after_comma(trimmed, i):
        return None
    return num * 100 + suf


def _decode_paragraph_heading_strict(line: str) -> int | None:
    trimmed = line[_skip_hspace(line, 0) :]
    if trimmed.startswith("§"):
        i = _skip_hspace(trimmed, 1)
        d_start = i
        while i < len(trimmed) and "0" <= trimmed[i] <= "9":
            i += 1
        if i == d_start or i - d_start > 3:
            return None
        num = int(trimmed[d_start:i])
        if num == 0:
            return None
        if i < len(trimmed) and trimmed[i] == "ª":
            suf_res = _parse_coupled_suffix(trimmed, i + 1)
            if suf_res is None:
                return None
            suf, i = suf_res
            if i >= len(trimmed) or not _is_hspace(trimmed[i]):
                return None
            j = _skip_hspace(trimmed, i + 1)
            if j >= len(trimmed) or not ("A" <= trimmed[j] <= "Z"):
                return None
            w = _leading_word_no_accent(trimmed, j)
            if w in ("do", "da", "dos", "das", "deste", "desta", "destes", "destas"):
                return None
            return num * 100 + suf
        j = _skip_hspace(trimmed, i)
        if j < len(trimmed) and trimmed[j] in ("º", "°"):
            i = j + 1
        suf_res = _parse_coupled_suffix(trimmed, i)
        if suf_res is None:
            return None
        suf, i = suf_res
        if not _is_post_heading_delim(trimmed, i):
            return None
        return num * 100 + suf
    folded = fold_latin1_lower(trimmed)
    if folded.startswith("paragrafo"):
        i = 9
        if i >= len(trimmed) or not _is_hspace(trimmed[i]):
            return None
        i = _skip_hspace(trimmed, i)
        if not folded[i:].startswith("unico"):
            return None
        i += 5
        if not _is_post_heading_delim(trimmed, i):
            return None
        j = _skip_hspace(trimmed, i)
        w = _leading_word_no_accent(trimmed, j)
        if w in ("do", "da", "dos", "das", "deste", "desta", "destes", "destas"):
            return None
        return 1
    return None


def _decode_inciso_heading_strict(line: str) -> int | None:
    trimmed = line[_skip_hspace(line, 0) :]
    i = 0
    while i < len(trimmed) and trimmed[i] in ROMAN_CHARS:
        i += 1
    if i == 0 or i > 15 or i >= len(trimmed):
        return None
    rom = trimmed[:i]
    if _is_alnum_latin(trimmed[i]):
        return None
    suf_res = _parse_coupled_suffix(trimmed, i)
    if suf_res is None:
        return None
    suf, i = suf_res
    i = _skip_hspace(trimmed, i)
    if i >= len(trimmed):
        return None
    delim = trimmed[i]
    if delim not in ("-", "\u2013", "\u2014", ".", ")"):
        return None
    if i + 1 < len(trimmed) and not (
        _is_hspace(trimmed[i + 1]) or trimmed[i + 1] == "\r"
    ):
        return None
    if delim == ")" and len(rom) == 1 and suf == 0:
        return None
    val = roman_to_int(rom, strict=True)
    if val is None:
        return None
    return val * 100 + suf


def _decode_alinea_heading_strict(line: str) -> int | None:
    trimmed = line[_skip_hspace(line, 0) :]
    if not trimmed or not ("a" <= trimmed[0] <= "z"):
        return None
    suf_res = _parse_coupled_suffix(trimmed, 1)
    if suf_res is None:
        return None
    suf, i = suf_res
    if i >= len(trimmed) or trimmed[i] != ")":
        return None
    if i + 1 < len(trimmed) and not (
        _is_hspace(trimmed[i + 1]) or trimmed[i + 1] == "\r"
    ):
        return None
    return (ord(trimmed[0]) - ord("a") + 1) * 100 + suf


def _has_isolated_word_no_accent(line: str, target: str) -> bool:
    folded = fold_latin1_lower(line)
    tlen = len(target)
    n = len(folded)
    prev_letter = False
    for i in range(n):
        cur_letter = _is_latin_letter(line[i])
        if not prev_letter and cur_letter:
            if folded[i : i + tlen] == target:
                end = i + tlen
                if end == n or not _is_latin_letter(line[end]):
                    return True
        prev_letter = cur_letter
    return False


def _has_truncation_or_amendment_strict(line: str) -> bool:
    if "..." in line or "…" in line:
        return True
    if _has_isolated_word_no_accent(line, "omissis") or _has_isolated_word_no_accent(
        line, "ilegivel"
    ):
        return True
    return "seguinte redacao:" in fold_latin1_lower(line)


def _has_revoked_marker_strict(line: str) -> bool:
    rev_words = {"revogado", "revogada", "vetado", "vetada", "suprimido", "suprimida"}
    for i, ch in enumerate(line):
        if ch == "(":
            j = _skip_hspace(line, i + 1)
            if _leading_word_no_accent(line, j) in rev_words:
                return True
    return False


def _is_norm_end_line_strict(line: str) -> bool:
    trimmed = line[_skip_hspace(line, 0) :]
    if trimmed.startswith("ANEXO"):
        rest = trimmed[5:]
        if not rest or rest[0] in (":", "-", "\u2013", "\u2014", "\r"):
            return True
        if _is_hspace(rest[0]):
            j = _skip_hspace(rest, 1)
            if (
                j == len(rest)
                or rest[j] in (":", "-", "\u2013", "\u2014")
                or ("0" <= rest[j] <= "9")
                or (rest[j] in ROMAN_CHARS)
            ):
                return True
    i = 0
    while i < len(trimmed) and (_is_hspace(trimmed[i]) or trimmed[i] in "'\".,;:|-`"):
        i += 1
    sig = fold_latin1_lower(trimmed[i:])
    for phrase in ("gabinete do prefeito", "paco municipal", "sala das sessoes"):
        if sig.startswith(phrase):
            end = i + len(phrase)
            if end == len(trimmed) or not _is_latin_letter(trimmed[end]):
                return True
    return False


def _prev_line_indicates_wrapped_ref_strict(prev: str, is_art_or_par: bool) -> bool:
    trimmed = _rstrip_line(prev)
    if not trimmed:
        return False
    if trimmed[-1] == ",":
        return is_art_or_par
    i = len(trimmed) - 1
    chars: list[str] = []
    while i >= 0 and _is_latin_letter(trimmed[i]):
        chars.append(fold_latin1_lower(trimmed[i]))
        i -= 1
    w = "".join(reversed(chars))
    if w in ("do", "da", "no", "na", "ao", "pelo", "pela"):
        return True
    if is_art_or_par:
        return w in ("o", "a", "e")
    return w in ("inciso", "alinea")


def _is_suspicious_heading_strict(line: str) -> bool:
    trimmed = line[_skip_hspace(line, 0) :]
    if _is_article_citation_line(trimmed):
        return False
    for prefix in ("Artigo", "Art"):
        if trimmed.startswith(prefix):
            rest = trimmed[len(prefix) :]
            if rest.startswith("."):
                return True
            if rest and _is_hspace(rest[0]):
                j = _skip_hspace(rest, 1)
                if j < len(rest) and "0" <= rest[j] <= "9":
                    return True
    if trimmed.startswith("§"):
        return True
    if len(trimmed) >= 2 and "a" <= trimmed[0] <= "z" and trimmed[1] == ")":
        return True
    if (
        len(trimmed) >= 4
        and "a" <= trimmed[0] <= "z"
        and trimmed[1] == "-"
        and trimmed[3] == ")"
    ):
        if len(trimmed) == 4 or _is_hspace(trimmed[4]) or trimmed[4] == "\r":
            return True
    i = 0
    while i < len(trimmed) and trimmed[i] in "IVXLCDMivxlcdm":
        i += 1
    if 1 <= i <= 15:
        rom = trimmed[:i]
        if rom not in ("Vi", "Li", "Ci", "Di", "Mi", "vi", "li", "ci", "di", "mi"):
            j = i
            if (
                j + 1 < len(trimmed)
                and trimmed[j] == "-"
                and _is_alnum_latin(trimmed[j + 1])
            ):
                j += 2
            j = _skip_hspace(trimmed, j)
            if j < len(trimmed) and trimmed[j] in ("-", "\u2013", "\u2014", ".", ")"):
                delim = trimmed[j]
                if (
                    j + 1 == len(trimmed)
                    or _is_hspace(trimmed[j + 1])
                    or trimmed[j + 1] == "\r"
                ):
                    all_upper = all(c in ROMAN_CHARS for c in rom)
                    if all_upper or (len(rom) >= 2 and delim != ")"):
                        return True
    return False


def _classify_recorte_line_strict(
    ln: str,
    prev_ref_art: bool,
    prev_ref_sub: bool,
) -> tuple[str, str | None, int, bool] | None:
    if _has_truncation_or_amendment_strict(ln):
        return None
    if _is_norm_end_line_strict(ln):
        return ("fim_norma", None, 0, False)
    rev = _has_revoked_marker_strict(ln)
    art_d = _decode_article_heading_strict(ln)
    if art_d is not None:
        if prev_ref_art:
            return None
        return ("cabecalho", "artigo", art_d, rev)
    par_d = _decode_paragraph_heading_strict(ln)
    if par_d is not None:
        if prev_ref_art:
            return None
        return ("cabecalho", "paragrafo", par_d, rev)
    inc_d = _decode_inciso_heading_strict(ln)
    if inc_d is not None:
        if prev_ref_sub:
            return None
        return ("cabecalho", "inciso", inc_d, rev)
    ali_d = _decode_alinea_heading_strict(ln)
    if ali_d is not None:
        if prev_ref_sub:
            return None
        return ("cabecalho", "alinea", ali_d, rev)
    if _is_suspicious_heading_strict(ln):
        return None
    return ("texto", None, 0, False)


def trace_recorte_partes_strict(
    partes: list[str],
) -> (
    tuple[
        list[
            tuple[
                tuple[list[str], int, int, bool, bool, bool],
                list[tuple[tuple[str, str | None, int, bool], bool]],
            ]
        ],
        tuple[tuple[str, str | None, int, bool], bool],
    ]
    | None
):
    """Mirror BrLaw.Evidencia.escanearPartes + finalizarScan across contiguous UTF-8 chunks."""
    if not partes or any(not p for p in partes):
        return None
    cur_chars: list[str] = []
    char_count = 0
    line_count = 0
    prev_ref_art = False
    prev_ref_sub = False
    steps: list[
        tuple[
            tuple[list[str], int, int, bool, bool, bool],
            list[tuple[tuple[str, str | None, int, bool], bool]],
        ]
    ] = []
    for p in partes:
        if "\n" not in p:
            char_count += len(p)
            if char_count > MAX_RECORTE_CODEPOINTS:
                return None
            cur_chars.extend(p)
            cursor = (
                list(reversed(p)),
                char_count,
                line_count,
                prev_ref_art,
                prev_ref_sub,
                True,
            )
            steps.append((cursor, []))
            continue
        emitidas: list[tuple[tuple[str, str | None, int, bool], bool]] = []
        for c in p:
            char_count += 1
            if char_count > MAX_RECORTE_CODEPOINTS:
                return None
            if c == "\n":
                line_count += 1
                if line_count > MAX_RECORTE_LINES:
                    return None
                ln = "".join(
                    cur_chars[:-1] if cur_chars and cur_chars[-1] == "\r" else cur_chars
                )
                item = _classify_recorte_line_strict(ln, prev_ref_art, prev_ref_sub)
                if item is None:
                    return None
                if _skip_hspace(ln, 0) < len(ln):
                    prev_ref_art = _prev_line_indicates_wrapped_ref_strict(ln, True)
                    prev_ref_sub = _prev_line_indicates_wrapped_ref_strict(ln, False)
                emitidas.append((item, _has_revoked_marker_strict(ln)))
                cur_chars = []
            else:
                cur_chars.append(c)
        cursor = (
            list(reversed(cur_chars)),
            char_count,
            line_count,
            prev_ref_art,
            prev_ref_sub,
            False,
        )
        steps.append((cursor, emitidas))
    if char_count == 0:
        return None
    line_count += 1
    if line_count > MAX_RECORTE_LINES:
        return None
    ln = "".join(cur_chars[:-1] if cur_chars and cur_chars[-1] == "\r" else cur_chars)
    ultima_item = _classify_recorte_line_strict(ln, prev_ref_art, prev_ref_sub)
    if ultima_item is None:
        return None
    return steps, (ultima_item, _has_revoked_marker_strict(ln))


def _scan_recorte_strict(quote: str) -> list[tuple[str, str | None, int, bool]] | None:
    """Mirror BrLaw.Evidencia.escanearRecorte on a contiguous source slice."""
    if not quote or len(quote) > MAX_RECORTE_CODEPOINTS:
        return None
    raw_lines = [ln[:-1] if ln.endswith("\r") else ln for ln in quote.split("\n")]
    if not raw_lines or len(raw_lines) > MAX_RECORTE_LINES:
        return None
    classified: list[tuple[tuple[str, str | None, int, bool], bool]] = []
    prev_ref_art = False
    prev_ref_sub = False
    for ln in raw_lines:
        item = _classify_recorte_line_strict(ln, prev_ref_art, prev_ref_sub)
        if item is None:
            return None
        classified.append((item, _has_revoked_marker_strict(ln)))
        if _skip_hspace(ln, 0) < len(ln):
            prev_ref_art = _prev_line_indicates_wrapped_ref_strict(ln, True)
            prev_ref_sub = _prev_line_indicates_wrapped_ref_strict(ln, False)
    out: list[tuple[str, str | None, int, bool]] = []
    n = len(classified)
    for idx, (item, _) in enumerate(classified):
        if item[0] == "cabecalho":
            body_rev = False
            j = idx + 1
            while j < n and classified[j][0][0] == "texto":
                if classified[j][1]:
                    body_rev = True
                    break
                j += 1
            out.append((item[0], item[1], item[2], item[3] or body_rev))
        else:
            out.append(item)
    return out


def _extract_same_parent_seq_strict(
    lines: list[tuple[str, str | None, int, bool]],
    tipo: str,
    numbered_paragraphs_only: bool,
) -> list[int] | None:
    target_lvl = _TIPO_NIVEL[tipo]
    seq: list[int] = []
    for idx, (kind, ltipo, desig, _rev) in enumerate(lines):
        if kind == "fim_norma":
            return None
        if kind == "texto":
            continue
        assert ltipo is not None
        lvl = _TIPO_NIVEL[ltipo]
        if lvl < target_lvl:
            if idx == 0:
                continue
            return None
        if ltipo == tipo:
            if numbered_paragraphs_only and tipo == "paragrafo" and desig < 100:
                return None
            seq.append(desig)
    return seq


def _lean_duplicados(seq: list[int]) -> list[int]:
    seen: set[int] = set()
    dups: list[int] = []
    for d in seq:
        if d in seen:
            if d not in dups:
                dups.append(d)
        else:
            seen.add(d)
    return dups


def _lean_saltos(seq: list[int]) -> list[tuple[int, int]]:
    gaps: list[tuple[int, int]] = []
    for a, b in zip(seq, seq[1:], strict=False):
        na, nb = a // 100, b // 100
        if na >= 1 and nb > na + 1:
            gaps.append((a, b))
    return gaps


def verify_duplicado_recorte_strict(quote: str, tipo: str, dups: list[int]) -> bool:
    """Mirror BrLaw.Evidencia.verificarDuplicadoExtraido."""
    if not dups:
        return False
    lines = _scan_recorte_strict(quote)
    if lines is None:
        return False
    seq = _extract_same_parent_seq_strict(lines, tipo, tipo == "paragrafo")
    if seq is None:
        return False
    found = set(_lean_duplicados(seq))
    return all(d in found for d in dups)


def verify_remissao_dispositivo_duplicado_alvo_strict(
    quote: str,
    caminho: dict[str, int],
    pos1: int,
    pos2: int,
) -> bool:
    """Mirror BrLaw.Evidencia.verificarAlvoDuplicadoLinhas over `_scan_recorte_strict`."""
    art = int(caminho.get("artigo", 0))
    par = int(caminho.get("paragrafo", 0))
    inc = int(caminho.get("inciso", 0))
    ali = int(caminho.get("alinea", 0))
    if not _caminho_valido(art, par, inc, ali) or not (0 <= pos1 < pos2):
        return False
    lines = _scan_recorte_strict(quote)
    if lines is None:
        return False

    eh_artigo = par == 0 and inc == 0 and ali == 0
    eh_paragrafo = par != 0 and inc == 0 and ali == 0
    eh_inciso = inc != 0 and ali == 0

    def par_ok(cur_par: int | None, cur_par_rev: bool) -> bool:
        if par == 0:
            return cur_par is None
        return cur_par == par and not cur_par_rev

    cur_par: int | None = None
    cur_par_rev = False
    par_seen = 0
    cur_inc: int | None = None
    cur_inc_rev = False
    inc_seen = 0
    m1 = False
    m2 = False

    for idx, (kind, ltipo, desig, rev) in enumerate(lines):
        if kind == "fim_norma":
            return False
        if idx == 0:
            if kind != "cabecalho" or ltipo != "artigo" or desig != art or rev:
                return False
            if eh_artigo:
                if pos1 != 0:
                    return False
                m1 = True
            else:
                if pos1 == 0:
                    return False
            continue

        if eh_artigo:
            if idx == pos2:
                if (
                    kind == "cabecalho"
                    and ltipo == "artigo"
                    and desig == art
                    and not rev
                ):
                    m2 = True
                else:
                    return False
        elif eh_paragrafo:
            if kind == "cabecalho" and ltipo == "artigo":
                return False
            if idx == pos1:
                if (
                    kind == "cabecalho"
                    and ltipo == "paragrafo"
                    and desig == par
                    and not rev
                ):
                    m1 = True
                else:
                    return False
            elif idx == pos2:
                if (
                    kind == "cabecalho"
                    and ltipo == "paragrafo"
                    and desig == par
                    and not rev
                ):
                    m2 = True
                else:
                    return False
        elif eh_inciso:
            if kind == "cabecalho" and ltipo == "artigo":
                return False
            if kind == "cabecalho" and ltipo == "paragrafo":
                if idx == pos1 or idx == pos2 or par == 0 or m1:
                    return False
                if desig == par:
                    par_seen += 1
                    if par_seen > 1:
                        return False
                cur_par = desig
                cur_par_rev = rev
                cur_inc = None
                cur_inc_rev = False
                inc_seen = 0
            elif kind == "cabecalho" and ltipo == "inciso":
                if idx == pos1:
                    if desig == inc and not rev and par_ok(cur_par, cur_par_rev):
                        m1 = True
                    else:
                        return False
                elif idx == pos2:
                    if desig == inc and not rev and par_ok(cur_par, cur_par_rev):
                        m2 = True
                    else:
                        return False
            else:
                if idx == pos1 or idx == pos2:
                    return False
        else:
            # Alínea
            if kind == "cabecalho" and ltipo == "artigo":
                return False
            if kind == "cabecalho" and ltipo == "paragrafo":
                if idx == pos1 or idx == pos2 or par == 0 or m1:
                    return False
                if desig == par:
                    par_seen += 1
                    if par_seen > 1:
                        return False
                cur_par = desig
                cur_par_rev = rev
                cur_inc = None
                cur_inc_rev = False
                inc_seen = 0
            elif kind == "cabecalho" and ltipo == "inciso":
                if idx == pos1 or idx == pos2 or m1:
                    return False
                if par_ok(cur_par, cur_par_rev) and desig == inc:
                    inc_seen += 1
                    if inc_seen > 1:
                        return False
                cur_inc = desig
                cur_inc_rev = rev
            elif kind == "cabecalho" and ltipo == "alinea":
                if idx == pos1:
                    if (
                        desig == ali
                        and not rev
                        and par_ok(cur_par, cur_par_rev)
                        and cur_inc == inc
                        and not cur_inc_rev
                    ):
                        m1 = True
                    else:
                        return False
                elif idx == pos2:
                    if (
                        desig == ali
                        and not rev
                        and par_ok(cur_par, cur_par_rev)
                        and cur_inc == inc
                        and not cur_inc_rev
                    ):
                        m2 = True
                    else:
                        return False
            else:
                if idx == pos1 or idx == pos2:
                    return False

    return m1 and m2


_NORMA_ALVO_INVALID_WORDS = frozenset({"omissis", "ilegivel", "anexo", "anexos"})

_NORMA_ALVO_INVALID_SEQS: tuple[tuple[str, ...], ...] = (
    ("seguinte", "redacao", ":"),
    ("revogada", "pela", "lei"),
    ("revogado", "pela", "lei"),
    ("revogada", "pelo", "decreto"),
    ("revogado", "pelo", "decreto"),
    ("segue", "fls"),
    ("segue", "fis"),
    ("segue", "fl"),
)

_NORMA_ALVO_VIGENCIA_SEQS: tuple[tuple[str, ...], ...] = (
    ("esta", "lei", "entra", "em", "vigor"),
    ("esta", "lei", "entrara", "em", "vigor"),
    ("esta", "lei", "vigora", "a", "partir"),
    ("esta", "lei", "complementar", "entra", "em", "vigor"),
    ("esta", "lei", "complementar", "entrara", "em", "vigor"),
    ("esta", "lei", "complementar", "vigora", "a", "partir"),
    ("este", "decreto", "entra", "em", "vigor"),
    ("este", "decreto", "entrara", "em", "vigor"),
    ("esta", "resolucao", "entra", "em", "vigor"),
    ("esta", "resolucao", "entrara", "em", "vigor"),
    ("esta", "emenda", "entra", "em", "vigor"),
    ("esta", "emenda", "entrara", "em", "vigor"),
    ("a", "presente", "lei", "entra", "em", "vigor"),
    ("a", "presente", "lei", "entrara", "em", "vigor"),
    ("a", "presente", "lei", "complementar", "entra", "em", "vigor"),
    ("a", "presente", "lei", "complementar", "entrara", "em", "vigor"),
)

_NORMA_ALVO_REVOGACAO_FINAL_SEQS: tuple[tuple[str, ...], ...] = (
    ("revogam", "se", "as", "disposicoes"),
    ("revogadas", "as", "disposicoes"),
    ("ficam", "revogadas", "as", "disposicoes"),
)

_NORMA_ALVO_PROMULGACAO_SEQS: tuple[tuple[str, ...], ...] = (
    ("sanciono", "e", "promulgo", "a", "seguinte", "lei"),
    ("sanciono", "a", "seguinte", "lei"),
    ("promulgo", "a", "seguinte", "lei"),
    ("decreta", "e", "eu", "sanciono"),
)

_NORMA_ALVO_VIGENCIA_ANCORAS = frozenset(
    {"publicacao", "efeitos", "exercicio", "dias", "meses"}
)

_NORMA_ALVO_VIGENCIA_DANGLING = frozenset(
    {
        "de",
        "da",
        "do",
        "das",
        "dos",
        "em",
        "na",
        "no",
        "nas",
        "nos",
        "a",
        "ao",
        "aos",
        "as",
        "o",
        "os",
        "e",
        "ou",
        "para",
        "por",
        "com",
        "que",
        "sua",
        "seu",
        "suas",
        "seus",
        "partir",
        "data",
        "apos",
        "dia",
    }
)

_TRACOS_ALVO = ("-", "\u2013", "\u2014")


def _extract_words_norma_alvo_strict(line: str) -> list[str]:
    words: list[str] = []
    cur: list[str] = []
    for ch in line:
        if _is_latin_letter(ch) or ("0" <= ch <= "9"):
            cur.append(fold_latin1_lower(ch))
        elif ch in (":", ".", ";", "?", "!"):
            if cur:
                words.append("".join(cur))
                cur = []
            words.append(ch)
        else:
            if cur:
                words.append("".join(cur))
                cur = []
    if cur:
        words.append("".join(cur))
    return words


def _ends_with_vigencia_start_alvo(window: list[str]) -> bool:
    for sv in _NORMA_ALVO_VIGENCIA_SEQS:
        need = len(sv) + 1
        if len(window) >= need and window[-need] in ("^", ".", ";"):
            if tuple(window[-len(sv) :]) == sv:
                return True
    return False


def _is_year_4_digits_alvo(w: str) -> bool:
    return len(w) == 4 and all("0" <= c <= "9" for c in w) and w[0] in ("1", "2")


def _is_vigencia_anchor_alvo(w: str) -> bool:
    return w in _NORMA_ALVO_VIGENCIA_ANCORAS or _is_year_4_digits_alvo(w)


def _process_vigencia_tokens_alvo(
    prev_tail: list[str],
    vig_ag: bool,
    vig_anc: bool,
    vig_dang: bool,
    toks: list[str],
) -> tuple[list[str], bool, bool, bool, int] | None:
    win = list(prev_tail[-8:])
    ag = vig_ag
    anc = vig_anc
    dang = vig_dang
    cnt = 0
    for tok in toks:
        win.append(tok)
        if len(win) > 8:
            win = win[-8:]
        if ag:
            if tok in (".", ";"):
                if anc and not dang:
                    ag = False
                    anc = False
                    dang = True
                    cnt += 1
                else:
                    return None
            elif tok in ("?", "!"):
                return None
            elif tok == ":":
                dang = True
            else:
                anc = anc or _is_vigencia_anchor_alvo(tok)
                dang = tok in _NORMA_ALVO_VIGENCIA_DANGLING
        else:
            if _ends_with_vigencia_start_alvo(win):
                ag = True
                anc = False
                dang = True
    return (win, ag, anc, dang, cnt)


def _count_enacting_formulas_alvo(prefix_len: int, words: list[str]) -> int:
    acc = 0
    i = 0
    n = len(words)
    while i < n:
        matched = 0
        for seq in _NORMA_ALVO_PROMULGACAO_SEQS:
            m = len(seq)
            if i + m <= n and tuple(words[i : i + m]) == seq:
                matched = m
                break
        if matched > 0:
            if i + matched > prefix_len:
                acc += 1
            i += matched
        else:
            i += 1
    return acc


def _is_signature_line_norma_alvo_strict(line: str) -> bool:
    trimmed = line[_skip_hspace(line, 0) :]
    i = 0
    while i < len(trimmed) and (_is_hspace(trimmed[i]) or trimmed[i] in "'\".,;:|-`"):
        i += 1
    sig = fold_latin1_lower(trimmed[i:])
    for phrase in ("gabinete do prefeito", "paco municipal", "sala das sessoes"):
        if sig.startswith(phrase):
            end = i + len(phrase)
            if end == len(trimmed) or not _is_latin_letter(trimmed[end]):
                return True
    return False


def _starts_article_marker_no_accent_alvo(s: str) -> bool:
    folded = fold_latin1_lower(s)
    for word, allow_glued in (
        ("artigos", False),
        ("artigo", False),
        ("arts", False),
        ("art", True),
    ):
        if not folded.startswith(word):
            continue
        rest = s[len(word) :]
        if not rest:
            continue
        if rest[0] == ".":
            return True
        if allow_glued and "0" <= rest[0] <= "9":
            return True
        if _is_hspace(rest[0]):
            j = _skip_hspace(rest, 1)
            if j < len(rest):
                if "0" <= rest[j] <= "9":
                    return True
                tail_folded = fold_latin1_lower(rest[j:])
                if tail_folded.startswith("unico"):
                    after_u = j + 5
                    if after_u == len(rest) or not _is_latin_letter(rest[after_u]):
                        return True
    return False


def _is_suspicious_heading_norma_alvo_strict(line: str) -> bool:
    i = 0
    while i < len(line) and not (_is_latin_letter(line[i]) or ("0" <= line[i] <= "9")):
        i += 1
    return _starts_article_marker_no_accent_alvo(line[i:])


def _has_embedded_article_heading_alvo(s: str) -> bool:
    for idx, ch in enumerate(s):
        if ch in (".", ";", ":", "!", "?"):
            if _is_suspicious_heading_norma_alvo_strict(s[idx + 1 :]):
                return True
    return False


_ROMAN_UPPER_DIGITS = frozenset("IVXLCDM")


def _starts_subdevice_marker_header(s: str) -> bool:
    i0 = _skip_hspace(s, 0)
    if i0 + 1 < len(s) and "a" <= s[i0] <= "z" and s[i0 + 1] == ")":
        return True
    r_end = i0
    while r_end < len(s) and s[r_end] in _ROMAN_UPPER_DIGITS:
        r_end += 1
    if r_end > i0:
        dash_i = _skip_hspace(s, r_end)
        if dash_i < len(s) and s[dash_i] in ("-", "–", "—"):
            return True
    i = i0
    while (
        i < len(s)
        and s[i] != "§"
        and not (_is_latin_letter(s[i]) or ("0" <= s[i] <= "9"))
    ):
        i += 1
    if i >= len(s):
        return False
    if s[i] == "§":
        return True
    rest_s = s[i:]
    folded = fold_latin1_lower(rest_s)
    if folded.startswith("paragrafo") and len(rest_s) > 9 and _is_hspace(rest_s[9]):
        j = _skip_hspace(rest_s, 10)
        if j < len(rest_s):
            if "0" <= rest_s[j] <= "9":
                return True
            if fold_latin1_lower(rest_s[j:]).startswith("unico"):
                end_u = j + 5
                if end_u == len(rest_s) or not _is_latin_letter(rest_s[end_u]):
                    return True
    if folded.startswith("inciso") and len(rest_s) > 6 and _is_hspace(rest_s[6]):
        j = _skip_hspace(rest_s, 7)
        if j < len(rest_s) and (
            ("0" <= rest_s[j] <= "9") or _is_latin_letter(rest_s[j])
        ):
            return True
    if folded.startswith("alinea") and len(rest_s) > 6 and _is_hspace(rest_s[6]):
        j = _skip_hspace(rest_s, 7)
        if j < len(rest_s) and (
            rest_s[j] in ('"', "'", "“", "‘") or _is_latin_letter(rest_s[j])
        ):
            return True
    return False


def _has_embedded_subdevice_marker_header(s: str) -> bool:
    for idx, ch in enumerate(s):
        if ch in (".", ";", ":", "!", "?"):
            if _starts_subdevice_marker_header(s[idx + 1 :]):
                return True
    return False


_ENACTING_CLAUSE_HEADER_RE = re.compile(
    r"\b(?:sanciono\s+a\s+(?:seguinte|presente)|"
    r"promulgo\s+a\s+(?:seguinte|presente)|"
    r"aprovou\s+a\s+seguinte|"
    r"faco\s+saber)\b|\b(?:decreta|resolve)\s*:"
)

_MASCULINE_NORM_TIPOS = frozenset({"DEC", "DL"})


def header_gender_matches_tipo(tipo_sigla: str, texto: str) -> bool:
    """Mirror `BrLaw.Evidencia.generoCabecalhoCompativel`."""
    folded = fold_latin1_lower(texto).strip()
    if not folded.startswith("("):
        return False
    inner = folded[1:].lstrip()
    expected = "revogado" if tipo_sigla in _MASCULINE_NORM_TIPOS else "revogada"
    return inner.startswith(expected) and (
        len(inner) == len(expected) or not _is_latin_letter(inner[len(expected)])
    )


def header_prefix_has_no_device_marker(prefix_text: str) -> bool:
    """Mirror `BrLaw.Evidencia.prefixoAntesCabecalhoSemDispositivo`."""
    lines = [raw_line.replace("\r", "") for raw_line in prefix_text.split("\n")]
    if lines and _skip_hspace(lines[-1], 0) != len(lines[-1]):
        return False
    if _ENACTING_CLAUSE_HEADER_RE.search(fold_latin1_lower(prefix_text)):
        return False
    for line in lines:
        if (
            _is_suspicious_heading_norma_alvo_strict(line)
            or _has_embedded_article_heading_alvo(line)
            or _starts_subdevice_marker_header(line)
            or _has_embedded_subdevice_marker_header(line)
        ):
            return False
    return True


def _decode_article_header_with_rest_alvo(line: str) -> tuple[int, str] | None:
    trimmed = line[_skip_hspace(line, 0) :]
    after_prefix: str | None = None
    for prefix in ("Artigo", "Art"):
        if trimmed.startswith(prefix):
            rest = trimmed[len(prefix) :]
            if rest.startswith("."):
                after_prefix = rest[1:][_skip_hspace(rest[1:], 0) :]
                break
            if rest and _is_hspace(rest[0]):
                after_prefix = rest[_skip_hspace(rest, 0) :]
                break
    if after_prefix is None:
        return None
    i = 0
    while i < len(after_prefix) and i < 4 and "0" <= after_prefix[i] <= "9":
        i += 1
    if i == 0 or (i < len(after_prefix) and "0" <= after_prefix[i] <= "9"):
        return None
    num = int(after_prefix[:i])
    if num == 0:
        return None
    r_after_num = after_prefix[i:]
    if r_after_num and _is_hspace(r_after_num[0]):
        j = _skip_hspace(r_after_num, 1)
        if r_after_num[j : j + 2] == "O.":
            return None
    r_ord_ws = r_after_num[_skip_hspace(r_after_num, 0) :]
    if r_ord_ws and r_ord_ws[0] in ("º", "°"):
        r_after_ord = r_ord_ws[1:]
    else:
        r_after_ord = r_after_num
    suf = 0
    r_after_suf = r_after_ord
    if len(r_after_ord) >= 2 and r_after_ord[0] == "-":
        c = r_after_ord[1]
        if "A" <= c <= "Z":
            if len(r_after_ord) > 2 and _is_latin_letter(r_after_ord[2]):
                return None
            suf = ord(c) - ord("A") + 1
            r_after_suf = r_after_ord[2:]
        elif _is_latin_letter(c):
            return None
    if r_after_suf and not (
        r_after_suf[0] in (".", ",", "\r")
        or r_after_suf[0] in _TRACOS_ALVO
        or _is_hspace(r_after_suf[0])
    ):
        return None
    # Reject inline citation after comma (`Art. 2º, § / Par / inciso / alínea`)
    r_cm = r_after_suf[_skip_hspace(r_after_suf, 0) :]
    if r_cm.startswith(","):
        r_ac = r_cm[1:][_skip_hspace(r_cm[1:], 0) :]
        if r_ac.startswith("§") or _leading_word_no_accent(r_ac, 0) in (
            "par",
            "inciso",
            "alinea",
        ):
            return None
    return (num * 100 + suf, r_after_suf)


def _is_ambiguous_article_rest_alvo(r_after_suf: str) -> bool:
    r0 = r_after_suf[_skip_hspace(r_after_suf, 0) :]
    if len(r0) >= 2 and r0[0] in _TRACOS_ALVO:
        tail = r0[1:][_skip_hspace(r0[1:], 0) :]
        if tail and (("A" <= tail[0] <= "Z") or ("a" <= tail[0] <= "z")):
            if len(tail) == 1 or not _is_latin_letter(tail[1]):
                return True
    r1 = r0[1:][_skip_hspace(r0[1:], 0) :] if r0.startswith(".") else r0
    if not r1:
        return False
    if r1[0] in (",", "/") or r1[0] in _TRACOS_ALVO:
        after_sep = r1[1:][_skip_hspace(r1[1:], 0) :]
        return bool(
            after_sep
            and (
                ("0" <= after_sep[0] <= "9")
                or _starts_article_marker_no_accent_alvo(after_sep)
            )
        )
    folded = fold_latin1_lower(r1)
    for w in ("a", "ao", "ate", "e", "ou"):
        if folded.startswith(w) and len(r1) > len(w) and _is_hspace(r1[len(w)]):
            after_sp = r1[len(w) + 1 :][_skip_hspace(r1[len(w) + 1 :], 0) :]
            if not after_sp:
                continue
            if "0" <= after_sp[0] <= "9" or _starts_article_marker_no_accent_alvo(
                after_sp
            ):
                return True
            if (
                fold_latin1_lower(after_sp[0]) == "o"
                and len(after_sp) > 1
                and _is_hspace(after_sp[1])
            ):
                after_o = after_sp[2:][_skip_hspace(after_sp[2:], 0) :]
                if after_o and _starts_article_marker_no_accent_alvo(after_o):
                    return True
    return False


def _strip_article_body_separators_alvo(s: str) -> str:
    i = 0
    while i < len(s) and (
        _is_hspace(s[i]) or s[i] in (".", ":") or s[i] in _TRACOS_ALVO
    ):
        i += 1
    return s[i:]


NormaAlvoLine = tuple[str, int, bool, int, bool, int]
NormaAlvoCursor = tuple[list[str], int, int, bool, list[str], bool, bool, bool, bool]


def _classify_line_norma_alvo_strict(
    line: str,
    prev_ref_art: bool,
    prev_tail_words: list[str],
    vig_ag: bool,
    vig_anc: bool,
    vig_dang: bool,
) -> tuple[NormaAlvoLine, list[str], bool, bool, bool] | None:
    if "..." in line or "\u2026" in line or "¢" in line or "\ufffd" in line:
        return None
    words = _extract_words_norma_alvo_strict(line)
    cross_window = prev_tail_words + words
    if any(w in _NORMA_ALVO_INVALID_WORDS for w in words):
        return None
    if any(_has_token_seq(cross_window, seq) for seq in _NORMA_ALVO_INVALID_SEQS):
        return None
    if _is_signature_line_norma_alvo_strict(line):
        if (
            vig_ag
            or _has_embedded_article_heading_alvo(line)
            or _count_enacting_formulas_alvo(len(prev_tail_words), cross_window) > 0
            or any(w in ("art", "artigo", "arts", "artigos") for w in words)
        ):
            return None
        return (
            ("assinatura", 0, False, 0, False, 0),
            cross_window[-8:],
            False,
            False,
            True,
        )
    dec = _decode_article_header_with_rest_alvo(line)
    if dec is not None:
        desig, r_after_suf = dec
        if (
            vig_ag
            or prev_ref_art
            or _is_ambiguous_article_rest_alvo(r_after_suf)
            or _has_embedded_article_heading_alvo(r_after_suf)
        ):
            return None
        body_words = _extract_words_norma_alvo_strict(
            _strip_article_body_separators_alvo(r_after_suf)
        )
        vig_res = _process_vigencia_tokens_alvo(["^"], False, False, True, body_words)
        if vig_res is None:
            return None
        next_tail, n_ag, n_anc, n_dang, vig_cnt = vig_res
        rev = _has_revoked_marker_strict(line)
        tem_rev = any(
            _has_token_seq(body_words, seq) for seq in _NORMA_ALVO_REVOGACAO_FINAL_SEQS
        )
        prom_cnt = _count_enacting_formulas_alvo(0, body_words)
        return (
            ("artigo", desig, rev, vig_cnt, tem_rev, prom_cnt),
            next_tail,
            n_ag,
            n_anc,
            n_dang,
        )
    if _is_suspicious_heading_norma_alvo_strict(
        line
    ) or _has_embedded_article_heading_alvo(line):
        return None
    if not words:
        return (
            ("texto", 0, _has_revoked_marker_strict(line), 0, False, 0),
            prev_tail_words,
            vig_ag,
            vig_anc,
            vig_dang,
        )
    vig_res = _process_vigencia_tokens_alvo(
        prev_tail_words, vig_ag, vig_anc, vig_dang, words
    )
    if vig_res is None:
        return None
    next_tail, n_ag, n_anc, n_dang, vig_cnt = vig_res
    tem_rev = any(
        _has_token_seq(cross_window, seq) for seq in _NORMA_ALVO_REVOGACAO_FINAL_SEQS
    )
    tem_marc_rev = _has_revoked_marker_strict(line)
    prom_cnt = _count_enacting_formulas_alvo(len(prev_tail_words), cross_window)
    return (
        ("texto", 0, tem_marc_rev, vig_cnt, tem_rev, prom_cnt),
        next_tail,
        n_ag,
        n_anc,
        n_dang,
    )


def trace_norma_alvo_partes_strict(
    partes: list[str],
) -> (
    tuple[
        list[tuple[NormaAlvoCursor, list[NormaAlvoLine]]],
        NormaAlvoLine | None,
    ]
    | None
):
    """Mirror BrLaw.Evidencia.escanearPartesNormaAlvo + finalizarScanNormaAlvo across UTF-8 chunks."""
    if not partes or any(not p for p in partes):
        return None
    cur_chars: list[str] = []
    char_count = 0
    line_count = 0
    prev_ref_art = False
    prev_tail_words: list[str] = ["^"]
    vig_ag = False
    vig_anc = False
    vig_dang = True
    steps: list[tuple[NormaAlvoCursor, list[NormaAlvoLine]]] = []
    for p in partes:
        if "\n" not in p:
            char_count += len(p)
            if char_count > MAX_RECORTE_CODEPOINTS:
                return None
            cur_chars.extend(p)
            cursor: NormaAlvoCursor = (
                list(reversed(p)),
                char_count,
                line_count,
                prev_ref_art,
                list(prev_tail_words),
                vig_ag,
                vig_anc,
                vig_dang,
                True,
            )
            steps.append((cursor, []))
            continue
        emitidas: list[NormaAlvoLine] = []
        for c in p:
            char_count += 1
            if char_count > MAX_RECORTE_CODEPOINTS:
                return None
            if c == "\n":
                line_count += 1
                if line_count > MAX_RECORTE_LINES:
                    return None
                ln = "".join(
                    cur_chars[:-1] if cur_chars and cur_chars[-1] == "\r" else cur_chars
                )
                classified = _classify_line_norma_alvo_strict(
                    ln, prev_ref_art, prev_tail_words, vig_ag, vig_anc, vig_dang
                )
                if classified is None:
                    return None
                item, prev_tail_words, vig_ag, vig_anc, vig_dang = classified
                if _skip_hspace(ln, 0) < len(ln):
                    prev_ref_art = _prev_line_indicates_wrapped_ref_strict(ln, True)
                emitidas.append(item)
                cur_chars = []
            else:
                cur_chars.append(c)
        cursor = (
            list(reversed(cur_chars)),
            char_count,
            line_count,
            prev_ref_art,
            list(prev_tail_words),
            vig_ag,
            vig_anc,
            vig_dang,
            False,
        )
        steps.append((cursor, emitidas))
    if char_count == 0:
        return None
    if not cur_chars:
        if vig_ag:
            return None
        return steps, None
    line_count += 1
    if line_count > MAX_RECORTE_LINES:
        return None
    ln = "".join(cur_chars[:-1] if cur_chars and cur_chars[-1] == "\r" else cur_chars)
    classified = _classify_line_norma_alvo_strict(
        ln, prev_ref_art, prev_tail_words, vig_ag, vig_anc, vig_dang
    )
    if classified is None or classified[2]:
        return None
    return steps, classified[0]


def verify_remissao_artigo_inexistente_alvo_strict(
    full_text: str,
    artigo_esperado: int,
    linha_fim: int,
) -> bool:
    """Mirror BrLaw.Evidencia.escanearTextoCompletoAlvo + verificarTextoCompletoAlvoLinhas."""
    if not full_text or artigo_esperado <= 0 or len(full_text) > MAX_RECORTE_CODEPOINTS:
        return False
    traced = trace_norma_alvo_partes_strict([full_text])
    if traced is None:
        return False
    steps, ultima = traced
    last_cursor = steps[-1][0]
    cur_rev, char_count, line_count, _, _, _, _, _, _ = last_cursor
    if char_count != len(full_text):
        return False
    expected_linha_fim = line_count if not cur_rev else line_count + 1
    if linha_fim != expected_linha_fim:
        return False
    linhas = list(steps[0][1])
    if ultima is not None:
        linhas.append(ultima)

    viu_assinatura = False
    enacting_count = 0
    atual: list | None = None  # [desig, rev, vig_cnt, tem_rev]
    artigos: list[tuple[int, bool, int, bool]] = []
    for kind, desig, rev_or_marc, vig_cnt, tem_rev, prom_cnt in linhas:
        if kind == "assinatura":
            if atual is not None:
                artigos.append((atual[0], atual[1], atual[2], atual[3]))
                atual = None
            viu_assinatura = True
        elif kind == "artigo":
            enacting_count += prom_cnt
            if viu_assinatura or enacting_count > 1:
                return False
            if atual is not None:
                artigos.append((atual[0], atual[1], atual[2], atual[3]))
            atual = [desig, rev_or_marc, vig_cnt, tem_rev]
        elif kind == "texto":
            enacting_count += prom_cnt
            if enacting_count > 1:
                return False
            if viu_assinatura:
                if vig_cnt > 0 or prom_cnt > 0:
                    return False
            elif atual is None:
                if vig_cnt > 0:
                    return False
            else:
                atual[1] = atual[1] or rev_or_marc
                atual[2] += vig_cnt
                atual[3] = atual[3] or tem_rev
        else:
            return False
    if enacting_count > 1:
        return False
    if atual is not None:
        artigos.append((atual[0], atual[1], atual[2], atual[3]))
    if not artigos:
        return False
    for idx in range(len(artigos) - 1):
        if not (artigos[idx][0] < artigos[idx + 1][0]):
            return False
    vig_total = sum(vc for _, _, vc, _ in artigos)
    if vig_total != 1:
        return False
    _, _, v_last, rv_last = artigos[-1]
    if v_last != 1:
        if not (rv_last and len(artigos) >= 2 and artigos[-2][2] == 1):
            return False
    return all(d != artigo_esperado for d, _, _, _ in artigos)


def verify_salto_recorte_strict(
    quote: str, tipo: str, anterior: int, posterior: int
) -> bool:
    """Mirror BrLaw.Evidencia.verificarSaltoExtraido."""
    lines = _scan_recorte_strict(quote)
    if lines is None:
        return False
    seq = _extract_same_parent_seq_strict(lines, tipo, tipo == "paragrafo")
    if seq is None:
        return False
    return (anterior, posterior) in _lean_saltos(seq)


def verify_coexistencia_paragrafo_unico_strict(
    quote: str, paragrafos_ativos: list[int]
) -> bool:
    """Mirror BrLaw.Evidencia.verificarCoexistenciaParagrafoUnico."""
    lines = _scan_recorte_strict(quote)
    if lines is None:
        return False
    ativos: list[int] = []
    for idx, (kind, ltipo, desig, rev) in enumerate(lines):
        if kind == "fim_norma":
            return False
        if kind == "texto":
            continue
        if ltipo == "artigo":
            if idx == 0:
                continue
            return False
        if ltipo == "paragrafo" and not rev:
            ativos.append(desig)

    def has_conflict(ps: list[int]) -> bool:
        return (1 in ps) and any(p >= 100 for p in ps)

    return (
        has_conflict(ativos)
        and has_conflict(paragrafos_ativos)
        and all(p in ativos for p in paragrafos_ativos)
    )


def verify_paragrafo_unico_numerado_strict(quote: str, artigo: int) -> bool:
    """Mirror BrLaw.Evidencia.verificarParagrafoUnicoNumerado."""
    lines = _scan_recorte_strict(quote)
    if not lines or len(lines) < 2:
        return False
    first = lines[0]
    if first != ("cabecalho", "artigo", artigo, False):
        return False
    last = lines[-1]
    if not (last[0] == "fim_norma" or (last[0] == "cabecalho" and last[1] == "artigo")):
        return False
    ativos: list[int] = []
    revogados: list[int] = []
    for kind, ltipo, desig, rev in lines[1:-1]:
        if kind == "fim_norma" or (kind == "cabecalho" and ltipo == "artigo"):
            return False
        if kind == "cabecalho" and ltipo == "paragrafo":
            if rev:
                revogados.append(desig)
            else:
                ativos.append(desig)
    return (not revogados) and (1 not in ativos) and ativos == [100]


def _try_append_structural_slice(
    meta: NormaMeta,
    parsed: ParsedNorma,
    evidencias: list[EvidenciaFonte],
    start: int | None,
    end: int | None,
    predicate: Callable[[str], bool],
) -> str:
    """Append a verified `recorte_estrutural` span if eligible; otherwise fail closed."""
    if start is None or end is None or start >= end:
        return "nao_verificada"
    slice_sp = parsed.slice_span(start, end)
    if slice_sp is None or not predicate(slice_sp.trecho_exato):
        return "nao_verificada"
    evidencias.append(text_span_evidence(meta, parsed, slice_sp, "recorte_estrutural"))
    return "verificada_no_kernel"


_ASCII_SPACES = " \t\n\r"
_HEADING_DASHES = "-–—"
_ORDINAL_MARKERS = "º°"
_RE_STRICT_SANCTION_DATE = re.compile(r'"data":"([0-9]{4})-([0-9]{2})-([0-9]{2})"')


def _is_lc95_heading_final_separator(tail: str) -> bool:
    if not tail:
        return False
    ch = tail[0]
    if ch in _ASCII_SPACES:
        return True
    if ch in ".,":
        return len(tail) == 1 or tail[1] not in _HEADING_DASHES
    if ch in _HEADING_DASHES:
        return len(tail) == 1 or tail[1] in _ASCII_SPACES
    return False


def decode_lc95_article_heading_strict(quote: str) -> tuple[int, bool, bool] | None:
    """Decode strict article heading matching BrLaw.Evidencia.decodificarCabecalhoArtigoLC95."""
    lower = quote[:7].translate(_PT_LOWER_MAP)
    if lower.startswith("artigo."):
        usa_prefixo_art = False
        pos = 7
    elif lower.startswith("artigo"):
        usa_prefixo_art = False
        pos = 6
    elif lower.startswith("art."):
        usa_prefixo_art = True
        pos = 4
    else:
        return None

    n = len(quote)
    while pos < n and quote[pos] in _ASCII_SPACES:
        pos += 1

    dig_start = pos
    while pos < n and "0" <= quote[pos] <= "9":
        pos += 1
    dig_len = pos - dig_start
    if not (1 <= dig_len <= 4):
        return None
    numero = int(quote[dig_start:pos])
    if numero <= 0:
        return None

    after_digits = pos
    ws_pos = after_digits
    while ws_pos < n and quote[ws_pos] in _ASCII_SPACES:
        ws_pos += 1
    if ws_pos < n and quote[ws_pos] in _ORDINAL_MARKERS:
        usa_ordinal = True
        tail = quote[ws_pos + 1 :]
    else:
        usa_ordinal = False
        tail = quote[after_digits:]

    if len(tail) >= 2 and tail[0] in _HEADING_DASHES and "A" <= tail[1] <= "Z":
        if not _is_lc95_heading_final_separator(tail[2:]):
            return None
    elif not _is_lc95_heading_final_separator(tail):
        return None

    return (numero, usa_prefixo_art, usa_ordinal)


def decode_sanction_date_strict(quote: str) -> int | None:
    """Decode strict canonical SAPL `/data` field matching BrLaw.Evidencia.decodificarDataSancao."""
    return decode_catalog_date_field_strict("data", quote)


_GENERIC_REPEAL_WS = " \t\n\r\xa0"


def is_generic_repeal_clause_strict(quote: str) -> bool:
    """Recognize exact generic repeal clause span matching BrLaw.Evidencia.ehClausulaRevogacaoGenerica."""
    if not quote or quote[0] in _GENERIC_REPEAL_WS or quote[-1] in _GENERIC_REPEAL_WS:
        return False
    tokens: list[str] = []
    cur: list[str] = []
    for ch in quote:
        if ch in _GENERIC_REPEAL_WS:
            if cur:
                tokens.append("".join(cur))
                cur = []
        else:
            cur.append(ch)
    if cur:
        tokens.append("".join(cur))
    if len(tokens) != 5:
        return False

    def _lower_ascii(s: str) -> str:
        return "".join(chr(ord(c) + 32) if "A" <= c <= "Z" else c for c in s)

    w1, w2, w3, w4, w5 = (_lower_ascii(t) for t in tokens)
    if w1 not in ("revogam-se", "revogada", "revogadas"):
        return False
    if w2 != "as" or w4 != "em":
        return False
    if (
        len(w3) != 11
        or w3[:7] != "disposi"
        or w3[7] not in "cçÇ"
        or w3[8] not in "oõÕ"
        or w3[9:] != "es"
    ):
        return False
    if len(w5) != 9 or w5[:5] != "contr" or w5[5] not in "aáÁ" or w5[6:] != "rio":
        return False
    return True


VALID_TAX_SPECIES = frozenset(
    {"iptuBaseCalculo", "iptuAliquota", "issqn", "itbi", "taxa", "contribuicao"}
)

_MES_PT_NUM = {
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


def _tokenize_ascii_words(s: str) -> list[str]:
    return re.findall(r"[a-z0-9]+", fold_accents_lower(s))


_SANCTION_FORMULA_TOKENS: frozenset[tuple[str, ...]] = frozenset(
    {
        ("sanciono", "a", "seguinte", "lei"),
        ("sanciono", "seguinte", "lei"),
        ("promulgo", "a", "seguinte", "lei"),
        ("promulgo", "seguinte", "lei"),
        ("sanciono", "e", "promulgo", "a", "seguinte", "lei"),
        ("sanciona", "e", "promulga", "a", "seguinte", "lei"),
    }
)


def is_sanction_formula_strict(quote: str) -> bool:
    """Recognize exact sanction/promulgation formula matching BrLaw.Evidencia.ehFormulaSancao."""
    tokens = tuple(normalize_ascii(tok) for tok in quote.split())
    return tokens in _SANCTION_FORMULA_TOKENS


def _decode_grouped_int_obrigatorio2(raw_int: str) -> int | None:
    """Decode pt-BR integer part matching BrLaw.Texto.decodificarInteiroAgrupado (exigeAgrupamento4=true)."""
    if not raw_int:
        return None
    if "." in raw_int:
        parts = raw_int.split(".")
        if len(parts) < 2:
            return None
        if not (1 <= len(parts[0]) <= 3 and parts[0].isascii() and parts[0].isdigit()):
            return None
        for grp in parts[1:]:
            if not (len(grp) == 3 and grp.isascii() and grp.isdigit()):
                return None
        return int("".join(parts))
    if not (raw_int.isascii() and raw_int.isdigit()):
        return None
    if len(raw_int) > 3:
        return None
    return int(raw_int)


def decode_brl_value_strict(quote: str) -> int | None:
    """Decode exact BRL monetary quote (`R$ 26.535,60`) matching BrLaw.Evidencia.decodificarValorBrl."""
    tokens = quote.split()
    if len(tokens) == 2 and tokens[0] == "R$":
        num_tok = tokens[1]
    elif len(tokens) == 1 and tokens[0].startswith("R$"):
        num_tok = tokens[0][2:]
    else:
        return None
    parts = num_tok.split(",")
    if len(parts) != 2:
        return None
    int_val = _decode_grouped_int_obrigatorio2(parts[0])
    frac = parts[1]
    if int_val is None or len(frac) != 2 or not (frac.isascii() and frac.isdigit()):
        return None
    return int_val * 100 + int(frac)


def decode_written_date_dia_strict(quote: str) -> int | None:
    """Decode Portuguese written date to valid YYYYMMDD matching BrLaw.Evidencia.decodificarDataExtensoDia."""
    parsed_date = decode_written_date_strict(quote)
    if parsed_date is None:
        return None
    dia, mes, ano = parsed_date
    if not is_valid_ymd(ano, mes, dia):
        return None
    return ano * 10000 + mes * 100 + dia


def is_municipal_election_year(ano: int) -> bool:
    return ano >= 2000 and ano % 4 == 0


def municipal_mandate_end(ano: int) -> int:
    ano_fim = ano + ((4 - ano % 4) % 4)
    return ano_fim * 10000 + 1231


def municipal_executive_mandate(ano: int) -> tuple[int, int]:
    """Return `(inicio_mandato, fim_mandato)` for the regular 4-year municipal Executive term."""
    ano_fim = ano + ((4 - ano % 4) % 4)
    ano_inicio = ano_fim - 3
    return ano_inicio * 10000 + 101, ano_fim * 10000 + 1231


def _ymd_to_date(d: int) -> date | None:
    if d < 10000101:
        return None
    ano = d // 10000
    mes = (d // 100) % 100
    dia = d % 100
    if not is_valid_ymd(ano, mes, dia):
        return None
    return date(ano, mes, dia)


def is_within_mandate(d: int, inicio: int, fim: int) -> bool:
    d_dt = _ymd_to_date(d)
    ini_dt = _ymd_to_date(inicio)
    fim_dt = _ymd_to_date(fim)
    if d_dt is None or ini_dt is None or fim_dt is None or ini_dt > fim_dt:
        return False
    return ini_dt <= d_dt <= fim_dt


def is_last_180_days_of_mandate(d: int, inicio: int, fim: int) -> bool:
    d_dt = _ymd_to_date(d)
    ini_dt = _ymd_to_date(inicio)
    fim_dt = _ymd_to_date(fim)
    if d_dt is None or ini_dt is None or fim_dt is None or ini_dt > fim_dt:
        return False
    if not (ini_dt <= d_dt <= fim_dt):
        return False
    return 0 <= (fim_dt - d_dt).days < 180


def is_last_180_days_mandate(d: int) -> bool:
    d_dt = _ymd_to_date(d)
    if d_dt is None:
        return False
    ano = d_dt.year
    if not is_municipal_election_year(ano):
        return False
    ini, fim = municipal_executive_mandate(ano)
    return is_last_180_days_of_mandate(d, ini, fim)


_LRF21_EXPEDITION_DATE_ROLES = frozenset(
    {"sancao", "promulgacao", "edicao", "aprovacao"}
)
_LRF21_INCISO_IV_ACTORS = frozenset(
    {
        "chefe_executivo",
        "mesa_legislativo",
        "presidente_tribunal",
        "chefe_ministerio_publico",
    }
)
_LRF21_INCISO_II_III_ACTORS = _LRF21_INCISO_IV_ACTORS | frozenset({"outro_orgao_art20"})
_LRF21_INCISO_II_III_SCOPES = frozenset(
    {
        "subsidio_agente_politico",
        "plano_carreira",
        "nomeacao_concurso",
        "outro_ato_despesa_pessoal",
    }
)
_LRF21_INCISO_IV_SCOPES = frozenset({"plano_carreira", "nomeacao_concurso"})


@dataclass(frozen=True)
class LrfArt21Verdict:
    viola_ii: bool
    viola_iii: bool
    viola_iv_a: bool
    viola_iv_b: bool

    @property
    def viola_iv(self) -> bool:
        return self.viola_iv_a or self.viola_iv_b

    @property
    def any_violation(self) -> bool:
        return self.viola_ii or self.viola_iii or self.viola_iv


def evaluate_lrf_art21(
    *,
    data_ato: int,
    papel_data: str,
    agente: str,
    escopo: str,
    mandato_titular: tuple[int, int] | None,
    mandato_executivo: tuple[int, int] | None,
    datas_parcelas: Sequence[int],
    comprova_aumento: bool,
    titular_reeleito: bool = False,
    anterioridade_constitucional_eletiva: bool = False,
) -> LrfArt21Verdict:
    """Evaluate LRF art. 21 incisos II, III, IV(a), and IV(b) matching BrLaw.Regras.Lrf."""
    # Reelection never resets or shifts any LRF art. 21 clock.
    _ = titular_reeleito
    if _ymd_to_date(data_ato) is None or not comprova_aumento:
        return LrfArt21Verdict(False, False, False, False)

    valid_parcelas = [d for d in datas_parcelas if _ymd_to_date(d) is not None]

    viola_ii = False
    viola_iii = False
    if (
        mandato_titular is not None
        and papel_data in _LRF21_EXPEDITION_DATE_ROLES
        and agente in _LRF21_INCISO_II_III_ACTORS
        and escopo in _LRF21_INCISO_II_III_SCOPES
    ):
        ini_t, fim_t = mandato_titular
        if data_ato >= LRF_EFFECTIVE_DATE and is_last_180_days_of_mandate(
            data_ato, ini_t, fim_t
        ):
            viola_ii = True
        if (
            data_ato >= LC173_EFFECTIVE_DATE
            and is_within_mandate(data_ato, ini_t, fim_t)
            and not (
                escopo == "subsidio_agente_politico"
                and anterioridade_constitucional_eletiva
            )
            and any(d > fim_t for d in valid_parcelas)
        ):
            viola_iii = True

    viola_iv_a = False
    viola_iv_b = False
    papel_ok_iv = (
        escopo == "plano_carreira" and papel_data in _LRF21_EXPEDITION_DATE_ROLES
    ) or (escopo == "nomeacao_concurso" and papel_data == "edicao")
    if (
        mandato_executivo is not None
        and data_ato >= LC173_EFFECTIVE_DATE
        and papel_ok_iv
        and agente in _LRF21_INCISO_IV_ACTORS
        and escopo in _LRF21_INCISO_IV_SCOPES
    ):
        ini_e, fim_e = mandato_executivo
        if is_within_mandate(data_ato, ini_e, fim_e):
            if not datas_parcelas:
                viola_iv_a = is_last_180_days_of_mandate(data_ato, ini_e, fim_e)
            else:
                viola_iv_a = any(
                    is_last_180_days_of_mandate(d, ini_e, fim_e) for d in valid_parcelas
                )
            viola_iv_b = any(d > fim_e for d in valid_parcelas)

    return LrfArt21Verdict(viola_ii, viola_iii, viola_iv_a, viola_iv_b)


def violates_lrf_art21(
    data_sancao: int,
    data_eficacia: int,
    valor_anterior: int,
    valor_novo: int,
) -> tuple[bool, bool]:
    """Return `(viola_inciso_ii, viola_inciso_iii)` for legacy political-pay callers."""
    s_dt = _ymd_to_date(data_sancao)
    if s_dt is None:
        return False, False
    m_exec = municipal_executive_mandate(s_dt.year)
    parcelas = [data_eficacia] if data_eficacia > 0 else []
    verdict = evaluate_lrf_art21(
        data_ato=data_sancao,
        papel_data="sancao",
        agente="chefe_executivo",
        escopo="subsidio_agente_politico",
        mandato_titular=m_exec,
        mandato_executivo=m_exec,
        datas_parcelas=parcelas,
        comprova_aumento=valor_novo > valor_anterior,
        anterioridade_constitucional_eletiva=False,
    )
    return verdict.viola_ii, verdict.viola_iii


_LEAN_ASCII_LOWER_MAP = str.maketrans(
    "ABCDEFGHIJKLMNOPQRSTUVWXYZÁÀÂÃÄáàâãäÇçÉÈÊËéèêëÍÌÎÏíìîïÓÒÔÕÖóòôõöÚÙÛÜúùûü",
    "abcdefghijklmnopqrstuvwxyzaaaaaaaaaacceeeeeeeeiiiiiiiioooooooooouuuuuuuu",
)

_SELF_ANNEX_REF_SEQS: tuple[tuple[str, ...], ...] = (
    ("desta", "lei"),
    ("da", "presente", "lei"),
    ("deste", "decreto"),
    ("do", "presente", "decreto"),
    ("desta", "resolucao"),
    ("da", "presente", "resolucao"),
    ("deste", "ato"),
    ("parte", "integrante", "desta", "lei"),
    ("parte", "integrante", "da", "presente", "lei"),
    ("e", "parte", "integrante", "desta", "lei"),
    ("e", "e", "parte", "integrante", "desta", "lei"),
    ("que", "faz", "parte", "integrante", "desta", "lei"),
    ("que", "faz", "parte", "integrante", "da", "presente", "lei"),
    ("integrante", "desta", "lei"),
    ("integrante", "da", "presente", "lei"),
    ("que", "integra", "esta", "lei"),
    ("que", "integra", "a", "presente", "lei"),
)


def _tokens_alfanum_ascii(s: str) -> list[str]:
    """Mirror BrLaw.Evidencia.tokensAlfanumAscii."""
    tokens: list[str] = []
    cur: list[str] = []
    for ch in s.translate(_LEAN_ASCII_LOWER_MAP):
        if ("a" <= ch <= "z") or ("0" <= ch <= "9"):
            cur.append(ch)
        elif cur:
            tokens.append("".join(cur))
            cur = []
    if cur:
        tokens.append("".join(cur))
    return tokens


def has_anterioridade_safeguard_strict(clause: str) -> bool:
    """Match BrLaw.Evidencia.contemRessalvaAnterioridade."""
    toks = _tokenize_ascii_words(clause)
    return (
        _has_token_seq(toks, ["art", "150"])
        or _has_token_seq(toks, ["artigo", "150"])
        or _has_token_seq(toks, ["noventa", "dias"])
        or _has_token_seq(toks, ["90", "dias"])
        or _has_token_seq(toks, ["noventa", "90"])
        or _has_token_seq(toks, ["90", "noventa"])
        or "anterioridade" in toks
        or "nonagesimal" in toks
        or "noventena" in toks
    )


def _decode_day_token(tok: str) -> int | None:
    if tok in ("1o", "1a"):
        return 1
    if 1 <= len(tok) <= 2 and tok.isdigit():
        return int(tok)
    return None


def _extract_date_after_trigger(toks: list[str]) -> tuple[int, int, int] | None:
    for i in range(len(toks) - 4):
        if toks[i + 1] == "de" and toks[i + 3] == "de":
            dia = _decode_day_token(toks[i])
            mes = _MES_PT_NUM.get(toks[i + 2])
            ano_tok = toks[i + 4]
            if (
                dia is not None
                and mes is not None
                and len(ano_tok) == 4
                and ano_tok.isdigit()
            ):
                ano = int(ano_tok)
                if is_valid_ymd(ano, mes, dia):
                    return (ano, mes, dia)
    return None


def decode_vigencia_tributaria_strict(
    clause: str, pub_date: tuple[int, int, int]
) -> tuple[int, int, int] | None:
    """Match BrLaw.Evidencia.decodificarVigenciaTributaria."""
    if not is_valid_ymd(*pub_date) or has_anterioridade_safeguard_strict(clause):
        return None
    toks = _tokenize_ascii_words(clause)
    if not (_has_token_seq(toks, ["em", "vigor"]) or "efeitos" in toks):
        return None
    # Pass 1: explicit effects / retroactivity date takes precedence over general commencement date.
    for i, t in enumerate(toks):
        if t in ("efeitos", "retroagindo", "retroativos"):
            d = _extract_date_after_trigger(toks[i + 1 :])
            if d is not None:
                return d
    if any(
        w in toks
        for w in ("efeitos", "eteitos", "retroagindo", "retroativos", "retroativo")
    ):
        return None
    # Pass 2: explicit general commencement date.
    for i in range(len(toks)):
        if toks[i : i + 3] in (
            ["a", "partir", "de"],
            ["a", "contar", "de"],
            ["em", "vigor", "em"],
        ):
            d = _extract_date_after_trigger(toks[i + 3 :])
            if d is not None:
                return d
    if (
        _has_token_seq(toks, ["na", "data", "de", "sua", "publicacao"])
        or _has_token_seq(toks, ["a", "partir", "de", "sua", "publicacao"])
        or _has_token_seq(
            toks, ["a", "partir", "da", "data", "de", "sua", "publicacao"]
        )
        or _has_token_seq(toks, ["na", "data", "da", "sua", "publicacao"])
    ):
        return pub_date
    return None


_TAX_BURDEN_TOKENS = frozenset(
    {
        "institui",
        "instituido",
        "instituida",
        "instituidos",
        "instituidas",
        "cria",
        "criado",
        "criada",
        "criados",
        "criadas",
        "majora",
        "majorado",
        "majorada",
        "majorados",
        "majoradas",
        "aumenta",
        "aumentado",
        "aumentada",
        "eleva",
        "elevado",
        "elevada",
        "altera",
        "alterado",
        "alterada",
        "alterados",
        "alteradas",
        "atualiza",
        "atualizado",
        "atualizada",
        "reajusta",
        "reajustado",
        "reajustada",
        "corrige",
        "corrigido",
        "corrigida",
        "fixa",
        "fixado",
        "fixada",
        "fixados",
        "fixadas",
        "estabelece",
        "estabelecido",
        "estabelecida",
        "estabelecidos",
        "estabelecidas",
        "aprova",
        "aprovado",
        "aprovada",
        "aprovados",
        "aprovadas",
        "acrescenta",
        "acrescentado",
        "acrescentada",
        "inclui",
        "incluido",
        "incluida",
        "incide",
        "incidira",
        "incidencia",
        "cobranca",
        "cobrado",
        "cobrada",
        "cobrados",
        "cobradas",
    }
)


def tax_clause_indicates_burden_strict(quote: str) -> bool:
    """Match BrLaw.Evidencia.clausulaTributariaIndicaOneracao."""
    toks = _tokenize_ascii_words(quote)
    return (
        any(w in _TAX_BURDEN_TOKENS for w in toks)
        or _has_token_seq(toks, ["passa", "a", "vigorar"])
        or _has_token_seq(toks, ["passam", "a", "vigorar"])
        or _has_token_seq(toks, ["passa", "a", "ser"])
        or _has_token_seq(toks, ["passam", "a", "ser"])
        or _has_token_seq(toks, ["nova", "redacao"])
        or _has_token_seq(toks, ["fato", "gerador"])
        or _has_token_seq(toks, ["tem", "como", "base", "de", "calculo"])
    )


_TAX_RATE_PRESERVATION_TOKENS = frozenset(
    {
        "mantida",
        "mantidas",
        "mantido",
        "mantidos",
        "mantem",
        "inalterada",
        "inalteradas",
        "permanece",
        "permanecem",
        "conservada",
        "conservadas",
        "observada",
        "observadas",
        "respeitada",
        "respeitadas",
        "conforme",
        "sem",
    }
)


_IPTU_NAME_PREFIXES_AFTER_RATE: tuple[list[str], ...] = (
    [
        "do",
        "imposto",
        "sobre",
        "a",
        "propriedade",
        "predial",
        "e",
        "territorial",
        "urbana",
        "iptu",
    ],
    [
        "do",
        "imposto",
        "sobre",
        "a",
        "propriedade",
        "predial",
        "e",
        "territorial",
        "urbana",
    ],
    ["do", "imposto", "predial", "e", "territorial", "urbano", "iptu"],
    ["do", "imposto", "predial", "e", "territorial", "urbano"],
    ["do", "imposto", "predial", "iptu"],
    ["do", "imposto", "predial"],
    ["do", "iptu"],
)


def _skip_iptu_name_after_rate(after: list[str]) -> list[str]:
    for prefix in _IPTU_NAME_PREFIXES_AFTER_RATE:
        if after[: len(prefix)] == prefix:
            return after[len(prefix) :]
    return after


def _clause_indicates_rate_burden_tokens(toks: list[str]) -> bool:
    """Match BrLaw.Evidencia.clausulaIndicaOneracaoAliquota."""
    for i, tok in enumerate(toks):
        if tok not in ("aliquota", "aliquotas"):
            continue
        pre3 = toks[max(0, i - 3) : i]
        after_rate = _skip_iptu_name_after_rate(toks[i + 1 :])
        post3 = after_rate[:3]
        if any(w in _TAX_RATE_PRESERVATION_TOKENS for w in pre3) or any(
            w in _TAX_RATE_PRESERVATION_TOKENS for w in post3
        ):
            continue
        pre4 = toks[max(0, i - 4) : i]
        if any(w in _TAX_BURDEN_TOKENS for w in pre4):
            return True
        pre10 = toks[max(0, i - 10) : i]
        coordinated_with_e = (i >= 1 and toks[i - 1] == "e") or (
            i >= 2 and toks[i - 2] == "e" and toks[i - 1] in ("a", "as", "sua", "suas")
        )
        if (
            coordinated_with_e
            and any(w in _TAX_BURDEN_TOKENS for w in pre10)
            and not any(w in _TAX_RATE_PRESERVATION_TOKENS for w in pre10)
        ):
            return True
        post7 = after_rate[:7]
        if (
            any(w in _TAX_BURDEN_TOKENS for w in post7)
            or _has_token_seq(post7, ["passa", "a", "vigorar"])
            or _has_token_seq(post7, ["passam", "a", "vigorar"])
            or _has_token_seq(post7, ["passa", "a", "ser"])
            or _has_token_seq(post7, ["passam", "a", "ser"])
            or _has_token_seq(post7, ["nova", "redacao"])
        ):
            return True
    return False


def _mentions_iptu_tokens(toks: list[str]) -> bool:
    return (
        "iptu" in toks
        or _has_token_seq(toks, ["imposto", "predial"])
        or _has_token_seq(
            toks,
            [
                "imposto",
                "sobre",
                "a",
                "propriedade",
                "predial",
                "e",
                "territorial",
                "urbana",
            ],
        )
    )


def tax_clause_matches_species_strict(quote: str, especie: str) -> bool:
    """Match BrLaw.Evidencia.clausulaTributariaConfereEspecie."""
    toks = _tokenize_ascii_words(quote)
    if especie == "iptuBaseCalculo":
        return (
            _has_token_seq(toks, ["planta", "generica", "de", "valores"])
            or _has_token_seq(toks, ["planta", "genenca", "de", "valores"])
            or _has_token_seq(toks, ["planta", "de", "valores"])
            or _has_token_seq(toks, ["valor", "venal"])
            or (
                _mentions_iptu_tokens(toks)
                and _has_token_seq(toks, ["base", "de", "calculo"])
            )
        )
    if especie == "iptuAliquota":
        return _mentions_iptu_tokens(toks) and _clause_indicates_rate_burden_tokens(
            toks
        )
    if especie == "issqn":
        return (
            "issqn" in toks
            or "iss" in toks
            or _has_token_seq(toks, ["imposto", "sobre", "servicos"])
            or _has_token_seq(toks, ["servicos", "de", "qualquer", "natureza"])
        )
    if especie == "itbi":
        return (
            "itbi" in toks
            or _has_token_seq(toks, ["transmissao", "de", "bens", "imoveis"])
            or _has_token_seq(toks, ["inter", "vivos"])
        )
    if especie == "taxa":
        return "taxa" in toks or "taxas" in toks
    if especie == "contribuicao":
        return (
            "cosip" in toks
            or "cip" in toks
            or _has_token_seq(toks, ["iluminacao", "publica"])
            or _has_token_seq(toks, ["contribuicao", "de", "melhoria"])
        )
    return False


def tax_violation_kinds(
    pub_date: tuple[int, int, int],
    eff_date: tuple[int, int, int],
    especie: str,
    onera: bool,
) -> list[str]:
    """Return list of violated CF/88 art. 150, III principles matching BrLaw.Regras."""
    if not onera or not is_valid_ymd(*pub_date) or not is_valid_ymd(*eff_date):
        return []
    if pub_date < (1988, 10, 5):
        return []
    out: list[str] = []
    if eff_date < pub_date:
        out.append("irretroatividade")
    if eff_date[0] <= pub_date[0]:
        out.append("anterioridade_anual")
    if especie != "iptuBaseCalculo" and pub_date >= (2003, 12, 19):
        days = max(0, (date(*eff_date) - date(*pub_date)).days)
        if days < 90:
            out.append("noventena")
    return out


_RE_TAX_EMENTA_EXCLUDE = re.compile(
    r"\b("
    r"isencao|isenta\w*|anistia|remissao|refis|parcelamento|desconto|"
    r"recuperacao fiscal|reducao d[eao]s?|prorroga\w*|beneficio fiscal|"
    r"incentivo\w*|autorregularizacao|domicilio tributario eletronico|"
    r"semana municipal|conscientizacao|cargos|fiscal fazendario|"
    r"fiscal de tributos|pmat|modernizacao da administracao|protesto|"
    r"direitos,?\s+garantias\s+e\s+deveres\s+do\s+contribuinte|"
    r"dacao em pagamento|credito adicional|abertura de credito|"
    r"subvencao|convenio|doacao|desafetacao|denomina\w*|utilidade publica|"
    r"reajuste|vencimentos|subsidio|diarias?|concurso|estagio|"
    r"plano diretor|zoneamento|codigo de obras|codigo de posturas|"
    r"plano\s+plurianual|diretrizes\s+orcamentarias|orcamento\s+anual|"
    r"padronizacao\s+e\s+uso\s+das\s+calcadas|"
    r"calendario\s+oficial|torneio\s+de\s+pesca|prova\s+aberta|"
    r"nfs-e|nota\s+fiscal\s+de\s+servicos\s+eletronica|"
    r"regime\s+tributario\s+das\s+microempresas|"
    r"ampliacao\s+d[ae]\s+rede\s+de\s+iluminacao"
    r")\b"
)

_RE_TAX_NON_FISCAL_TAXA = re.compile(
    r"\btaxa\s+de\s+("
    r"juros|administracao|selic|inflacao|mortalidade|natalidade|cambio|"
    r"crescimento|desconto|retorno|rendimento|ocupacao\s+(?:maxima|minima|do\s+solo|urbana)|"
    r"permeabilidade|aproveitamento|escolaridade|alfabetizacao|evasao|inscric\w*"
    r")\b"
)

_RE_TAX_DESONERATIVE_CLAUSE = re.compile(
    r"\b("
    r"nao\s+incide|nao\s+se\s+aplica|nao\s+sera\s+aplicada|fica\w*\s+isent[oa]s?|"
    r"isencao|anistia|remissao|desconto|reducao|reduz\w*|redutor\w*|beneficio\s+fiscal|"
    r"revoga(?:-se|m-se)?|ficam?\s+revogad[oa]s?|parcelamento"
    r")\b"
)

_RE_TAX_SUBSTANTIVE_BURDEN = re.compile(
    r"\b("
    r"fato\s+gerador|base\s+de\s+calculo|aliquota\w*|planta\s+gen[eê]r?i?ca|planta\s+genenca|"
    r"planta\s+de\s+valores|valor\s+venal|tabela\s+[ivx0-9]|"
    r"incide\b|incidira\b|incidencia|lancamento\s+do\s+iptu|"
    r"valor\s+de\s+referencia|cobranca\s+da\s+taxa|cria\s+a\s+taxa|institui\s+a\s+taxa|"
    r"fica\w*\s+(?:instituid[ao]|criad[ao]|majorad[ao]|estabelecid[ao])s?|"
    r"custeio\s+do\s+servico\s+de\s+iluminacao|construcao,?\s+montagem"
    r")\b"
)

_RE_BODY_CUTOFF = re.compile(
    r"(?im)^\s*(?:gabinete\s+do\s+prefeito|paco\s+municipal|sala\s+das\s+sessoes|anexo\s+[ivx0-9]|anexo\s+unico)\b"
)

_RE_VIGENCIA_CLAUSE = re.compile(
    r"(?is)\b(?:esta\s+lei(?:\s+complementar)?|a\s+presente\s+lei(?:\s+complementar)?)\s+"
    r"entra(?:r[aá])?\s+em\s+vigor\b[^\n.;]*(?:\n[^\n.;]*){0,2}[.;]?"
)


def _detect_anterioridade_tributaria(
    meta: NormaMeta, parsed: ParsedNorma
) -> dict | None:
    """Detect high-precision CF/88 art. 150, III (a/b/c) tax anteriority/irretroactivity violations."""
    pub_field = "data_publicacao" if meta.data_publicacao else "data"
    pub_str = meta.data_publicacao or meta.data
    pub_int = _valid_iso_date_int(pub_str)
    if pub_int is None or pub_int < 19881005:
        return None
    pub_date = (pub_int // 10000, (pub_int // 100) % 100, pub_int % 100)

    ementa_norm = fold_accents_lower(meta.ementa or "")
    if _RE_TAX_EMENTA_EXCLUDE.search(ementa_norm):
        return None

    raw_text = parsed._source_text or ""
    if not raw_text:
        return None

    cutoff_m = _RE_BODY_CUTOFF.search(raw_text)
    body_end = cutoff_m.start() if cutoff_m else len(raw_text)
    body_text = raw_text[:body_end]
    body_norm = fold_accents_lower(body_text)

    vig_matches = list(_RE_VIGENCIA_CLAUSE.finditer(body_text))
    if not vig_matches:
        return None
    vig_m = vig_matches[-1]
    vig_start, vig_end = vig_m.start(), vig_m.end()
    vig_quote = raw_text[vig_start:vig_end].strip()
    lead_ws = len(raw_text[vig_start:vig_end]) - len(
        raw_text[vig_start:vig_end].lstrip()
    )
    vig_start += lead_ws
    vig_end = vig_start + len(vig_quote)

    vig_window = raw_text[max(0, vig_start - 80) : min(body_end, vig_end + 240)]
    if has_anterioridade_safeguard_strict(vig_window):
        return None

    eff_date = decode_vigencia_tributaria_strict(vig_quote, pub_date)
    if eff_date is None:
        return None

    combined_norm = f"{ementa_norm}\n{body_norm}"
    has_pgv = bool(
        re.search(
            r"\b(planta\s+gen[eê]r?i?ca|planta\s+genenca|planta\s+de\s+valores)\b",
            combined_norm,
        )
    )
    has_iptu = bool(
        re.search(
            r"\b(iptu|imposto\s+predial|imposto\s+sobre\s+a\s+propriedade\s+predial\s+e\s+territorial\s+urbana)\b",
            combined_norm,
        )
    )
    has_iptu_base = has_pgv or bool(
        re.search(r"\bvalor\s+venal\b", combined_norm)
        or (has_iptu and re.search(r"\bbase\s+de\s+calculo\b", combined_norm))
    )
    has_iptu_aliquota = has_iptu and bool(re.search(r"\baliquotas?\b", combined_norm))
    has_issqn = bool(
        re.search(
            r"\b(issqn|iss|imposto\s+sobre\s+servicos|servicos\s+de\s+qualquer\s+natureza)\b",
            combined_norm,
        )
    )
    has_itbi = bool(
        re.search(
            r"\b(itbi|transmissao\s+de\s+bens\s+imoveis|inter\s+vivos)\b", combined_norm
        )
    )
    has_cosip = bool(
        re.search(
            r"\b(cosip|cip|iluminacao\s+publica|contribuicao\s+de\s+melhoria)\b",
            combined_norm,
        )
    )
    has_taxa_raw = bool(re.search(r"\btaxas?\b", combined_norm))
    has_taxa = has_taxa_raw and not (
        _RE_TAX_NON_FISCAL_TAXA.search(combined_norm)
        and not re.search(
            r"\btaxa\s+de\s+(coleta|lixo|vigilancia|sanitaria|licenca|fiscalizacao|combate|"
            r"servicos|limpeza|expediente|publicidade|obras|alvara|saude|iluminacao|conservacao|policia)\b",
            combined_norm,
        )
    )
    if not (
        has_iptu_base
        or has_iptu_aliquota
        or has_issqn
        or has_itbi
        or has_cosip
        or has_taxa
    ):
        return None

    species_candidates: list[str] = []
    if has_iptu_base:
        species_candidates.append("iptuBaseCalculo")
    if has_issqn:
        species_candidates.append("issqn")
    if has_itbi:
        species_candidates.append("itbi")
    if has_taxa:
        species_candidates.append("taxa")
    if has_cosip:
        species_candidates.append("contribuicao")
    if has_iptu_aliquota:
        species_candidates.append("iptuAliquota")

    chunk_spans: list[tuple[int, int, str]] = []
    # Prefer individual non-empty lines first, then 2-3 line wrapped clauses,
    # avoiding overlap with the vigência clause.
    for pat in (r"[^\n]{15,}", r"[^\n]{15,}(?:\n[^\n]{1,180}){1,2}"):
        for m in re.finditer(pat, body_text):
            s0, e0 = m.start(), m.end()
            txt = raw_text[s0:e0].strip()
            if not txt or len(txt) > 500:
                continue
            lws = len(raw_text[s0:e0]) - len(raw_text[s0:e0].lstrip())
            s0 += lws
            e0 = s0 + len(txt)
            if not (e0 <= vig_start or s0 >= vig_end):
                continue
            chunk_spans.append((s0, e0, txt))

    best_match: tuple[str, int, int, str] | None = None
    for especie in species_candidates:
        if not tax_violation_kinds(pub_date, eff_date, especie, onera=True):
            continue
        for s0, e0, txt in chunk_spans:
            if not tax_clause_matches_species_strict(txt, especie):
                continue
            if not tax_clause_indicates_burden_strict(txt):
                continue
            txt_norm = fold_accents_lower(txt)
            ctx_norm = fold_accents_lower(
                raw_text[max(0, s0 - 40) : min(body_end, e0 + 120)]
            )
            if _RE_TAX_DESONERATIVE_CLAUSE.search(ctx_norm):
                continue
            if especie == "taxa" and _RE_TAX_NON_FISCAL_TAXA.search(ctx_norm):
                continue
            if not _RE_TAX_SUBSTANTIVE_BURDEN.search(txt_norm):
                continue
            best_match = (especie, s0, e0, txt)
            break
        if best_match is not None:
            break

    if best_match is None:
        return None

    especie, trib_start, trib_end, trib_quote = best_match
    violations = tax_violation_kinds(pub_date, eff_date, especie, onera=True)
    if not violations:
        return None

    trib_span = parsed.slice_span(trib_start, trib_end)
    vig_span = parsed.slice_span(vig_start, vig_end)
    if trib_span is None or vig_span is None:
        return None
    return {
        "especie": especie,
        "publicacao": pub_date,
        "efeitos": eff_date,
        "pub_field": pub_field,
        "violations": violations,
        "trib_span": trib_span,
        "vig_span": vig_span,
        "trib_quote": trib_quote,
        "vig_quote": vig_quote,
    }


def is_self_annex_reference_strict(quote: str, anexo_id: str) -> bool:
    """Mirror BrLaw.Evidencia.ehReferenciaAnexoProprio."""
    id_toks = _tokens_alfanum_ascii(anexo_id)
    if len(id_toks) != 2 or id_toks[0] not in ("anexo", "tabela") or not id_toks[1]:
        return False
    toks = _tokens_alfanum_ascii(quote)
    id_variants = (tuple(id_toks), (id_toks[0], "n", id_toks[1]))
    return any(
        _has_token_seq(toks, id_seq + suf)
        for id_seq in id_variants
        for suf in _SELF_ANNEX_REF_SEQS
    )


def is_complete_closing_strict(quote: str) -> bool:
    """Mirror BrLaw.Evidencia.ehFechoNormaCompleto."""
    toks = _tokens_alfanum_ascii(quote)
    has_vigencia = (
        _has_token_seq(toks, ("entra", "em", "vigor"))
        or _has_token_seq(toks, ("entrara", "em", "vigor"))
        or _has_token_seq(toks, ("vigora", "a", "partir"))
    )
    has_assinatura = (
        _has_token_seq(toks, ("gabinete", "do", "prefeito"))
        or _has_token_seq(toks, ("paco", "municipal"))
        or _has_token_seq(toks, ("sala", "das", "sessoes"))
        or "prefeito" in toks
        or "prefeita" in toks
        or "presidente" in toks
    )
    sem_truncamento = (
        not _has_token_seq(toks, ("segue", "fls"))
        and not _has_token_seq(toks, ("segue", "fis"))
        and not _has_token_seq(toks, ("segue", "fl"))
        and not _has_token_seq(toks, ("download", "anexo"))
    )
    return has_vigencia and has_assinatura and sem_truncamento


_CMD_DIV_GUARD_WORDS = frozenset(
    {
        "arts",
        "artigos",
        "passam",
        "ficam",
        "alteram",
        "acrescentam",
        "dispositivo",
        "dispositivos",
        "capitulo",
        "secao",
        "subsecao",
        "titulo",
        "anexo",
        "quadro",
        "tabela",
        "apos",
        "antes",
        "depois",
        "seguida",
        "subsequente",
        "posterior",
        "anterior",
    }
)
_RE_CMD_DIV_HEAD_STRICT = re.compile(
    r"^[ \t\u00a0]*(?:Artigo(?:\.|[ \t\u00a0]+)|Art(?:\.|[ \t\u00a0]+))[ \t\u00a0]*(\d{1,4})(?:\.?[ \t\u00a0]*[º°])?(?:[-–—]([A-Z])(?![A-Za-zÀ-ÖØ-öø-ÿ0-9]))?(?=[.,:; \t\u00a0\r–—-]|$)"
)
_RE_CMD_DIV_END_STRICT = re.compile(
    r"\bseguinte\s+(?:reda[çc][ãa]o|altera[çc][ãa]o|teor)\s*:\s*$",
    re.IGNORECASE,
)
_RE_CMD_DIV_ART_BODY_STRICT = re.compile(
    r"(?<![A-Za-zÀ-ÖØ-öø-ÿ0-9])(?:artigo|art)(?:\.|[ \t\r\n\u00a0]+)[ \t\u00a0]*(\d{1,4})(?:\.?[ \t\u00a0]*[º°])?(?:[-–—]([A-Z])(?![A-Za-zÀ-ÖØ-öø-ÿ0-9]))?",
    re.IGNORECASE,
)
_RE_CMD_DIV_MULTI_CONT = re.compile(
    r"^[ \t\r\n\u00a0]*(?:,[ \t\r\n\u00a0]*\d|(?:e|a|at[ée])[ \t\r\n\u00a0]+\d)",
    re.IGNORECASE,
)
_RE_CMD_DIV_BAD_ATTACHED_DASH = re.compile(r"^[-–—][A-Za-zÀ-ÖØ-öø-ÿ0-9\-–—]")
_RE_CMD_DIV_TRANS_STRICT = re.compile(
    r"""^[ \t\u00a0]*(?P<q>["“«])?[ \t\u00a0]*(?:Art\.|Artigo[ \t\u00a0]+)[ \t\u00a0]*(?P<num>\d{1,4})(?:\.?[ \t\u00a0]*[º°])?(?:[-–—](?P<suf>[A-Z])(?![A-Za-zÀ-ÖØ-öø-ÿ0-9]))?(?P<after>.*)$"""
)
_RE_CMD_DIV_DELIM_STRICT = re.compile(r"^[ \t\u00a0]*(?:[.,:;–—-]|[ \t\u00a0\r]|$)")
_RE_CMD_DIV_COMMA_CIT_STRICT = re.compile(
    r"^[ \t\u00a0]*,[ \t\u00a0]*(?:§|par\b|inciso\b|al[íi]nea\b)",
    re.IGNORECASE,
)
_RE_CMD_DIV_META_STRICT = re.compile(
    r"(?:esta\s+lei|revogam-se|entra\s+em\s+vigor|fica\s+revogad)",
    re.IGNORECASE,
)


def verify_comando_alterador_divergente_strict(
    trecho_exato: str,
    art_comando: int,
    art_transcrito: int,
    texto_comando: str,
    texto_transcrito: str,
) -> bool:
    """Strict Python mirror of BrLaw.Evidencia.verificarComandoAlteradorDivergente."""
    if not trecho_exato or not texto_comando or not texto_transcrito:
        return False
    if len(trecho_exato) > MAX_RECORTE_CODEPOINTS:
        return False
    if art_comando == art_transcrito or art_comando <= 0 or art_transcrito <= 0:
        return False
    pos_cmd = trecho_exato.find(texto_comando)
    pos_trans = trecho_exato.find(texto_transcrito)
    if pos_cmd < 0 or pos_trans < 0:
        return False
    fim_cmd = pos_cmd + len(texto_comando)
    if not (pos_cmd < pos_trans and fim_cmd <= pos_trans):
        return False
    meio = trecho_exato[fim_cmd:pos_trans]
    for ln in meio.split("\n"):
        stripped = ln.strip()
        if not stripped:
            continue
        after_leading_quote = stripped[1:] if stripped.startswith('"') else stripped
        if (
            decode_article_header_strict(ln) is not None
            or "”" in stripped
            or "»" in stripped
            or '"' in after_leading_quote
            or stripped.startswith("§")
            or stripped.endswith(":")
        ):
            return False
    hm = _RE_CMD_DIV_HEAD_STRICT.match(texto_comando)
    if not hm:
        return False
    art_lei_num = int(hm.group(1))
    if art_lei_num == 0:
        return False
    resto = texto_comando[hm.end() :]
    if not _RE_CMD_DIV_END_STRICT.search(resto):
        return False
    words = re.findall(r"[a-z]+", fold_accents_lower(resto))
    if any(w in _CMD_DIV_GUARD_WORDS for w in words):
        return False
    refs: list[int] = []
    for rm in _RE_CMD_DIV_ART_BODY_STRICT.finditer(resto):
        rnum = int(rm.group(1))
        if rnum == 0:
            return False
        if not rm.group(2) and _RE_CMD_DIV_BAD_ATTACHED_DASH.match(resto[rm.end() :]):
            return False
        if _RE_CMD_DIV_MULTI_CONT.match(resto[rm.end() :]):
            return False
        refs.append(encode_artigo(rnum, rm.group(2)))
    if refs != [art_comando]:
        return False
    tm = _RE_CMD_DIV_TRANS_STRICT.match(texto_transcrito)
    if not tm:
        return False
    t_num = int(tm.group("num"))
    t_suf = tm.group("suf")
    after = tm.group("after")
    if (
        t_num == 0
        or (not t_suf and _RE_CMD_DIV_BAD_ATTACHED_DASH.match(after))
        or not _RE_CMD_DIV_DELIM_STRICT.match(after)
        or _RE_CMD_DIV_COMMA_CIT_STRICT.match(after)
    ):
        return False
    decoded_trans = encode_artigo(t_num, t_suf)
    if decoded_trans != art_transcrito:
        return False
    if not tm.group("q"):
        if t_num == art_lei_num + 1 and not t_suf:
            return False
        if _RE_CMD_DIV_META_STRICT.search(fold_accents_lower(texto_transcrito)):
            return False
    return True


def decode_catalog_date_field_strict(field_name: str, quote: str) -> int | None:
    """Decode exact canonical JSON date fragment `"field":"YYYY-MM-DD"` matching Lean."""
    prefix = f'"{field_name}":"'
    if (
        len(quote) != len(prefix) + 11
        or not quote.startswith(prefix)
        or not quote.endswith('"')
    ):
        return None
    iso = quote[len(prefix) : len(prefix) + 10]
    if iso[4] != "-" or iso[7] != "-":
        return None
    y_s, m_s, d_s = iso[0:4], iso[5:7], iso[8:10]
    if not (
        all("0" <= c <= "9" for c in y_s)
        and all("0" <= c <= "9" for c in m_s)
        and all("0" <= c <= "9" for c in d_s)
    ):
        return None
    ano, mes, dia = int(y_s), int(m_s), int(d_s)
    if not is_valid_ymd(ano, mes, dia):
        return None
    return ano * 10000 + mes * 100 + dia


def _fold_pt_word_strict(tok: str) -> str | None:
    if not tok or not all(c in _PT_ALLOWED_FOLD_CHARS for c in tok):
        return None
    return tok.translate(_PT_FOLD_MAP)


def decode_deadline_strict(quote: str) -> int | None:
    """Decode strict trigger-led deadline phrase matching BrLaw.Texto.decodificarPrazoExtenso."""
    stripped = quote.strip(" \t\n\r")
    if not stripped:
        return None
    tokens = re.split(r"[ \t\n\r]+", stripped)
    if len(tokens) < 7:
        return None
    w0 = _fold_pt_word_strict(tokens[0])
    w1 = _fold_pt_word_strict(tokens[1])
    if (w0, w1) in (
        ("no", "prazo"),
        ("prazo", "maximo"),
        ("prazo", "limite"),
        ("prazo", "final"),
        ("prestar", "contas"),
    ):
        rest = tokens[2:]
    elif w0 in (
        "entrega",
        "entregue",
        "apresentar",
        "protocolar",
        "requerer",
        "recolher",
        "enviar",
        "encaminhar",
        "vencera",
    ):
        rest = tokens[1:]
    else:
        return None
    if not rest or _fold_pt_word_strict(rest[0]) != "ate":
        return None
    after_ate = rest[1:]
    if (
        len(after_ate) >= 2
        and _fold_pt_word_strict(after_ate[0]) == "o"
        and _fold_pt_word_strict(after_ate[1]) == "dia"
    ):
        after_ate = after_ate[2:]
    decoded = decode_written_date_strict(" ".join(after_ate))
    if decoded is None:
        return None
    dia, mes, ano = decoded
    if not is_valid_ymd(ano, mes, dia):
        return None
    return ano * 10000 + mes * 100 + dia


_VIGENCIA_EDGE_PUNCT = ".,;:()"
_VIGENCIA_SIGNATURE_ANCHORS = frozenset(
    ("gabinete", "paco", "sala", "prefeitura", "camara", "em")
)
_VIGENCIA_EFFECT_ADJECTIVES = frozenset(
    (
        "financeiro",
        "financeiros",
        "juridico",
        "juridicos",
        "legal",
        "legais",
        "fiscal",
        "fiscais",
        "funcional",
        "funcionais",
        "orcamentario",
        "orcamentarios",
        "pecuniario",
        "pecuniarios",
        "tributario",
        "tributarios",
    )
)


def _has_retroactivity_phrase_strict(norm_toks: list[str | None]) -> bool:
    for i, w in enumerate(norm_toks):
        if w is None:
            continue
        if w.startswith("retroag") or w.startswith("retroativ"):
            return True
        if w in ("efeito", "efeitos"):
            j = i + 1
            if j < len(norm_toks) and norm_toks[j] in _VIGENCIA_EFFECT_ADJECTIVES:
                j += 1
            tail = norm_toks[j : j + 3]
            if (
                tail[:3] == ["a", "contar", "de"]
                or tail[:3] == ["a", "partir", "de"]
                or tail[:2] == ["no", "dia"]
                or (tail and tail[0] in ("desde", "em"))
            ):
                return True
    return False


def _strip_vigencia_edge_punct(tok: str) -> str:
    return tok.strip(_VIGENCIA_EDGE_PUNCT)


def _consume_written_date_prefix_strict(
    tokens: list[str],
) -> tuple[int, list[str]] | None:
    if len(tokens) < 5:
        return None
    cand5 = [
        tokens[0],
        tokens[1],
        tokens[2],
        tokens[3],
        _strip_vigencia_edge_punct(tokens[4]),
    ]
    decoded = decode_written_date_strict(" ".join(cand5))
    if decoded is not None:
        dia, mes, ano = decoded
        if is_valid_ymd(ano, mes, dia):
            return (ano * 10000 + mes * 100 + dia, tokens[5:])
        return None
    if len(tokens) < 6:
        return None
    cand6 = [
        tokens[0],
        tokens[1],
        tokens[2],
        tokens[3],
        tokens[4],
        _strip_vigencia_edge_punct(tokens[5]),
    ]
    decoded6 = decode_written_date_strict(" ".join(cand6))
    if decoded6 is None:
        return None
    dia, mes, ano = decoded6
    if not is_valid_ymd(ano, mes, dia):
        return None
    return (ano * 10000 + mes * 100 + dia, tokens[6:])


def decode_fixed_vigencia_clause_strict(quote: str) -> tuple[int, bool] | None:
    """Decode fixed-date vigência clause matching BrLaw.Texto.decodificarClausulaVigenciaFixa."""
    stripped = quote.strip(" \t\n\r")
    if not stripped:
        return None
    raw_toks = re.split(r"[ \t\n\r]+", stripped)
    if len(raw_toks) < 2:
        return None
    w0 = _fold_pt_word_strict(_strip_vigencia_edge_punct(raw_toks[0]))
    w1 = _fold_pt_word_strict(_strip_vigencia_edge_punct(raw_toks[1]))
    if w0 == "esta" and w1 in ("lei", "lel"):
        rest = raw_toks[2:]
    elif (
        w0 == "a"
        and w1 == "presente"
        and len(raw_toks) >= 3
        and _fold_pt_word_strict(_strip_vigencia_edge_punct(raw_toks[2]))
        in ("lei", "lel")
    ):
        rest = raw_toks[3:]
    else:
        return None
    if rest and _fold_pt_word_strict(_strip_vigencia_edge_punct(rest[0])) in (
        "complementar",
        "municipal",
        "organica",
    ):
        rest = rest[1:]
    if len(rest) < 4:
        return None
    v0 = _fold_pt_word_strict(rest[0])
    v1 = _fold_pt_word_strict(rest[1])
    v2 = _fold_pt_word_strict(rest[2])
    if v0 not in ("entra", "entrara") or v1 != "em" or v2 != "vigor":
        return None
    after_vigor = rest[3:]
    if not after_vigor:
        return None
    p0 = _fold_pt_word_strict(after_vigor[0])
    if p0 == "em":
        data_and_rest = after_vigor[1:]
    elif (
        len(after_vigor) >= 2
        and p0 == "no"
        and _fold_pt_word_strict(after_vigor[1]) == "dia"
    ):
        data_and_rest = after_vigor[2:]
    elif (
        len(after_vigor) >= 3
        and p0 == "a"
        and _fold_pt_word_strict(after_vigor[1]) == "partir"
        and _fold_pt_word_strict(after_vigor[2]) == "de"
    ):
        data_and_rest = after_vigor[3:]
    else:
        return None
    consumed = _consume_written_date_prefix_strict(data_and_rest)
    if consumed is None:
        return None
    data_vigencia, _ = consumed
    norm_toks = [
        _fold_pt_word_strict(_strip_vigencia_edge_punct(tok)) for tok in raw_toks
    ]
    declara_retro = _has_retroactivity_phrase_strict(norm_toks)
    return (data_vigencia, declara_retro)


def decode_signature_date_strict(quote: str) -> int | None:
    """Decode internal closing signature date matching BrLaw.Texto.decodificarDataAssinaturaTexto."""
    stripped = quote.strip(" \t\n\r")
    if not stripped:
        return None
    raw_toks = re.split(r"[ \t\n\r]+", stripped)
    if len(raw_toks) < 5:
        return None
    first = _fold_pt_word_strict(_strip_vigencia_edge_punct(raw_toks[0]))
    if first not in _VIGENCIA_SIGNATURE_ANCHORS:
        return None
    res5 = _consume_written_date_prefix_strict(raw_toks[-5:])
    if res5 is not None and not res5[1]:
        return res5[0]
    if len(raw_toks) >= 6:
        res6 = _consume_written_date_prefix_strict(raw_toks[-6:])
        if res6 is not None and not res6[1]:
            return res6[0]
    return None


def is_supported_numeral_quote_strict(quote: str) -> bool:
    """Check lexical eligibility of a numeral/words quote for BrLaw.Texto.decodificarParNumeral."""
    if not quote.endswith(")") or quote.count("(") != 1 or quote.count(")") != 1:
        return False
    open_idx = quote.index("(")
    inner = quote[open_idx + 1 : -1]
    if not inner or re.search(r"\n[ \t\r]*\n", inner):
        return False
    for ch in inner:
        if ch in (" ", "\t", "\n", "\r", ","):
            continue
        if ch not in _PT_ALLOWED_FOLD_CHARS:
            return False
    left = quote[:open_idx]
    sep = left[len(left.rstrip(" \t\r\n")) :]
    if sep.count("\n") > 1 or ("\r" in sep and "\r\n" not in sep):
        return False
    return bool(left.rstrip(" \t\r\n"))


from scripts.parsers.creditos import (  # noqa: E402, F401
    AuthAusenciaResumo,
    CursorAusencia,
    decode_credito_ausencia_strict,
    decode_credito_positivo_strict,
    trace_credito_ausencia_partes_strict,
)


def is_supported_credit_block_strict(
    block_text: str, declarado: int, parcelas: list[int]
) -> bool:
    """Check eligibility of a contiguous credit block for BrLaw.Texto.decodificarBlocoCredito."""
    if declarado <= 0 or len(parcelas) < 2:
        return False
    lines = [ln.rstrip("\r") for ln in block_text.split("\n")]
    if len(lines) < 4:
        return False
    head_toks = re.split(r"[ \t\n\r]+", lines[0].strip(" \t\n\r"))
    if len(head_toks) < 3:
        return False
    h0 = head_toks[0].translate(_PT_FOLD_MAP)
    h1 = head_toks[1].translate(_PT_FOLD_MAP)
    h2 = head_toks[2].translate(_PT_FOLD_MAP).rstrip(",:")
    if h0 != "credito" or h1 != "adicional" or h2 not in ("suplementar", "especial"):
        return False
    head_vals = _RE_CREDIT_BRL_STRICT.findall(lines[0])
    if len(head_vals) != 1 or lines[0].count("R$") != 1:
        return False
    head_int = int(head_vals[0].split(",")[0].replace(".", "")) * 100 + int(
        head_vals[0].split(",")[1]
    )
    if head_int != declarado:
        return False
    last_line = lines[-1]
    if not _RE_CREDIT_TOTAL_STRICT.match(last_line):
        return False
    tot_vals = _RE_CREDIT_BRL_STRICT.findall(last_line)
    if len(tot_vals) != 1 or last_line.count("R$") != 1:
        return False
    tot_int = int(tot_vals[0].split(",")[0].replace(".", "")) * 100 + int(
        tot_vals[0].split(",")[1]
    )
    if tot_int != declarado:
        return False
    found_parcelas: list[int] = []
    for ln in lines[1:-1]:
        if not ln.strip(" \t"):
            continue
        if _RE_CREDIT_TOTAL_STRICT.match(ln):
            return False
        if _RE_CREDIT_LEAF_STRICT.match(ln):
            vals = _RE_CREDIT_BRL_STRICT.findall(ln)
            if len(vals) != 1 or ln.count("R$") != 1:
                return False
            v = int(vals[0].split(",")[0].replace(".", "")) * 100 + int(
                vals[0].split(",")[1]
            )
            found_parcelas.append(v)
        else:
            if "R$" in ln or _RE_CREDIT_LEAF_LIKE.match(ln):
                return False
    return found_parcelas == parcelas


def is_supported_fine_range_strict(raw_range: str) -> bool:
    """Check eligibility of a fine range span for BrLaw.Texto.decodificarFaixaMulta."""
    if any(ch.isspace() and ch not in " \t\n\r" for ch in raw_range):
        return False
    depth = 0
    for ch in raw_range:
        if ch == "(":
            depth += 1
            if depth > 1:
                return False
        elif ch == ")":
            depth -= 1
            if depth < 0:
                return False
    if depth != 0 or "%" in raw_range:
        return False
    folded = raw_range.translate(_PT_FOLD_MAP)
    if not re.match(r"^[ \t\r\n]*multas?(?![a-z])", folded):
        return False
    # Reject bridges containing digits, '$', ';', or parentheticals before the range body
    m_conn = re.search(r"\b(?:de|entre)[ \t\r\n]+(?:r\$[ \t\r\n]*)?[0-9]", folded)
    m_mm = re.search(r"\bminim[oa]\b", folded)
    starts = [m.start() for m in (m_conn, m_mm) if m is not None]
    if not starts:
        return False
    first_body = min(starts)
    bridge = folded[:first_body]
    if any(ch.isdigit() or ch in "$;()" for ch in bridge):
        return False
    return True


_RE_EXT_DATE_PARTS = re.compile(
    r",?\s+de\s+(\d{1,2})\s*[º°o]?\s+de\s+([a-zçãõéíóúâêô]+)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)


def _is_alnum_pt_char(ch: str) -> bool:
    folded = ch.translate(_PT_FOLD_MAP)
    return ("a" <= folded <= "z") or ("0" <= ch <= "9")


def decode_fine_incompat_clause_strict(
    raw_range: str,
    clause_text: str,
    range_start: int,
    range_end: int,
    clause_start: int,
    clause_end: int,
    norm_tipo: str,
    norm_numero: str,
    norm_ano: int,
) -> dict | None:
    """Strict Python mirror of BrLaw.Evidencia.decodificarClausulaMultaEvidencia."""
    from scripts.parse_norma import (
        RE_CLAUSE_INACTIVE,
        RE_FINE_BAD_TRAILING,
        RE_FINE_INSTALLMENT,
        RE_OFFENSE_EXT,
        RE_OFFENSE_MULTI,
        RE_OFFENSE_SELF,
    )
    from scripts.parsers.multas import (
        _extract_fine_ranges_from_clause,
        _extract_liable_party,
        _extract_offense_ref,
        _extract_qualifiers,
    )

    tipo_upper = norm_tipo.upper()
    norm_num_int = _parse_positive_norm_num(norm_numero)
    if (
        tipo_upper not in SUPPORTED_TIPO_SIGLA
        or norm_num_int is None
        or not (1800 <= norm_ano <= 2999)
    ):
        return None
    if not (clause_start <= range_start < range_end <= clause_end):
        return None
    if (
        len(clause_text) != clause_end - clause_start
        or len(raw_range) != range_end - range_start
    ):
        return None
    rel_start = range_start - clause_start
    if clause_text[rel_start : rel_start + len(raw_range)] != raw_range:
        return None
    if rel_start > 0 and _is_alnum_pt_char(clause_text[rel_start - 1]):
        return None
    tail = clause_text[rel_start + len(raw_range) :]
    if tail and (_is_alnum_pt_char(tail[0]) or tail[0] == "\u00b2"):
        return None
    if RE_FINE_BAD_TRAILING.match(tail[:40]):
        return None
    if not is_supported_fine_range_strict(raw_range):
        return None
    if RE_FINE_INSTALLMENT.search(clause_text) or RE_CLAUSE_INACTIVE.search(
        clause_text
    ):
        return None
    if RE_OFFENSE_MULTI.search(clause_text):
        return None

    parsed_ranges = _extract_fine_ranges_from_clause(
        raw_range, 0, len(raw_range), 100, 0, 0, False
    )
    if len(parsed_ranges) != 1:
        return None
    fr = parsed_ranges[0]
    if fr.unit not in ("BRL", "UFM", "VR") or fr.raw_range != raw_range:
        return None

    ref = _extract_offense_ref(clause_text)
    if ref is None:
        return None
    if ref["scope"] == "self":
        for sm in RE_OFFENSE_SELF.finditer(clause_text):
            if "complementar" in sm.group(0).lower() and tipo_upper != "LC":
                return None
        offense = {
            "norma_tipo": tipo_upper,
            "norma_numero": norm_num_int,
            "norma_ano": norm_ano,
            "artigo": ref["artigo"],
            "paragrafo": ref["paragrafo"],
            "inciso": ref["inciso"],
        }
    else:
        ext_matches = list(RE_OFFENSE_EXT.finditer(clause_text))
        if not ext_matches:
            return None
        for em in ext_matches:
            pre_toks = re.findall(
                r"[a-z]+", clause_text[: em.start()].translate(_PT_FOLD_MAP)
            )
            post_toks = re.findall(
                r"[a-z]+", clause_text[em.end() :].translate(_PT_FOLD_MAP)
            )
            if any(w in ("federal", "estadual") for w in pre_toks[-8:] + post_toks[:8]):
                return None
            y_slash = em.group(10)
            if y_slash is not None and len(y_slash) not in (2, 4):
                return None
            if y_slash is None:
                dm = _RE_EXT_DATE_PARTS.search(em.group(0))
                if dm is None:
                    return None
                dia = int(dm.group(1))
                mes = MONTHS_PT.get(dm.group(2).translate(_PT_FOLD_MAP))
                ano = int(dm.group(3))
                if (
                    mes is None
                    or not (1800 <= ano <= 2100)
                    or _ymd_to_date(ano * 10000 + mes * 100 + dia) is None
                ):
                    return None
        target_tipo = str(ref["target_tipo"]).upper()
        target_num = _parse_positive_norm_num(str(ref["target_numero"]))
        target_ano = int(ref["target_ano"])
        if (
            target_tipo not in SUPPORTED_TIPO_SIGLA
            or target_num is None
            or not (1800 <= target_ano <= 2999)
        ):
            return None
        offense = {
            "norma_tipo": target_tipo,
            "norma_numero": target_num,
            "norma_ano": target_ano,
            "artigo": ref["artigo"],
            "paragrafo": ref["paragrafo"],
            "inciso": ref["inciso"],
        }

    liable_party = _extract_liable_party(clause_text)
    if liable_party is None:
        return None
    qualifiers = _extract_qualifiers(clause_text)
    return {
        "min_value": fr.min_value,
        "max_value": fr.max_value,
        "unit": fr.unit,
        "offense": offense,
        "liable_party": liable_party,
        "qualifiers": qualifiers,
    }


@dataclass(frozen=True)
class EvidenciaFonte:
    papel: str
    tipo_fonte: str  # "texto_extraido" | "catalogo_sapl"
    urn: str
    source_id: int
    url: str
    snapshot: str
    sha256: str
    trecho_exato: str
    inicio: int
    fim: int
    linha_inicio: int
    linha_fim: int
    ponteiro_json: str = ""


def canonical_catalog_record(meta: NormaMeta) -> str:
    """Serialize a NormaMeta record deterministically as UTF-8 sorted-key JSON."""
    return json.dumps(
        asdict(meta), ensure_ascii=False, sort_keys=True, separators=(",", ":")
    )


def catalog_field_evidence(
    meta: NormaMeta, field_name: str, papel: str
) -> EvidenciaFonte:
    """Build exact source-evidence span for a top-level field in canonical SAPL catalog metadata."""
    data = asdict(meta)
    if field_name not in data:
        raise KeyError(f"Unknown catalog field: {field_name}")
    keys = sorted(data.keys())
    parts: list[str] = []
    pos = 1  # opening '{'
    field_start = -1
    field_end = -1
    for i, k in enumerate(keys):
        if i > 0:
            pos += 1  # ','
        entry = (
            f"{json.dumps(k, ensure_ascii=False)}:"
            f"{json.dumps(data[k], ensure_ascii=False, sort_keys=True, separators=(',', ':'))}"
        )
        if k == field_name:
            field_start = pos
            field_end = pos + len(entry)
        parts.append(entry)
        pos += len(entry)
    canonical = "{" + ",".join(parts) + "}"
    if field_start < 0:
        raise ValueError(
            f"Failed to locate field {field_name} in canonical catalog record"
        )
    quote = canonical[field_start:field_end]
    digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
    return EvidenciaFonte(
        papel=papel,
        tipo_fonte="catalogo_sapl",
        urn=meta.urn,
        source_id=meta.source_id,
        url=meta.url_norma,
        snapshot=f"catalog.json?source_id={meta.source_id}",
        sha256=digest,
        trecho_exato=quote,
        inicio=field_start,
        fim=field_end,
        linha_inicio=1,
        linha_fim=1,
        ponteiro_json=f"/{field_name}",
    )


def catalog_record_evidence(
    meta: NormaMeta,
    prefix: str,
    *,
    include_pub: bool = False,
    include_materia: bool = False,
    include_ementa: bool = False,
) -> list[EvidenciaFonte]:
    """Emit all required named-role catalog field evidences for `BrLaw.Evidencia.EvidenciaCatalogo`."""
    evs = [
        catalog_field_evidence(meta, "source_id", f"{prefix}_source_id"),
        catalog_field_evidence(meta, "urn", f"{prefix}_urn"),
        catalog_field_evidence(meta, "tipo_sigla", f"{prefix}_tipo_sigla"),
        catalog_field_evidence(meta, "numero", f"{prefix}_numero"),
        catalog_field_evidence(meta, "ano", f"{prefix}_ano"),
        catalog_field_evidence(meta, "data", f"{prefix}_data"),
    ]
    if include_pub and meta.data_publicacao:
        evs.append(
            catalog_field_evidence(meta, "data_publicacao", f"{prefix}_data_publicacao")
        )
    if include_materia and meta.materia_id is not None:
        evs.append(catalog_field_evidence(meta, "materia_id", f"{prefix}_materia_id"))
    if include_ementa and meta.ementa:
        evs.append(catalog_field_evidence(meta, "ementa", f"{prefix}_ementa"))
    return evs


_NORMA_META_FIELDS = frozenset(f.name for f in dataclass_fields(NormaMeta))


def resolve_catalog_evidence(
    catalog_path: Path,
    ev: EvidenciaFonte | dict,
) -> tuple[str, object]:
    """Resolve a `catalogo_sapl` evidence locator against a saved `catalog.json` array.

    Selects the unique record matching `catalog.json?source_id=<id>`, reconstructs
    its canonical UTF-8 sorted-key JSON string (filling default `NormaMeta` fields
    when omitted on disk), verifies its SHA-256 and exact slice, and resolves the
    RFC 6901 `ponteiro_json` field pointer on that record.
    """
    ev_dict = asdict(ev) if isinstance(ev, EvidenciaFonte) else ev
    snapshot = str(ev_dict.get("snapshot", ""))
    prefix = "catalog.json?source_id="
    if not snapshot.startswith(prefix):
        raise ValueError(f"Unsupported catalog snapshot locator: {snapshot!r}")
    source_id_str = snapshot[len(prefix) :]
    if not source_id_str.isdigit():
        raise ValueError(f"Invalid source_id in catalog locator: {snapshot!r}")
    source_id = int(source_id_str)

    records = json.loads(catalog_path.read_text(encoding="utf-8"))
    if not isinstance(records, list):
        raise ValueError(f"Expected JSON array in {catalog_path}")
    matches = [
        rec
        for rec in records
        if isinstance(rec, dict) and rec.get("source_id") == source_id
    ]
    if len(matches) != 1:
        raise KeyError(
            f"Expected 1 record with source_id={source_id} in {catalog_path}, found {len(matches)}"
        )
    raw_record = matches[0]

    record = raw_record
    canonical = json.dumps(
        record, ensure_ascii=False, sort_keys=True, separators=(",", ":")
    )
    digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
    if digest != ev_dict["sha256"] and set(raw_record.keys()).issubset(
        _NORMA_META_FIELDS
    ):
        try:
            normalized = asdict(NormaMeta(**raw_record))
        except TypeError:
            normalized = None
        if normalized is not None:
            norm_canonical = json.dumps(
                normalized, ensure_ascii=False, sort_keys=True, separators=(",", ":")
            )
            norm_digest = hashlib.sha256(norm_canonical.encode("utf-8")).hexdigest()
            if norm_digest == ev_dict["sha256"]:
                record = normalized
                canonical = norm_canonical
                digest = norm_digest

    if digest != ev_dict["sha256"]:
        raise ValueError(
            f"Catalog SHA-256 mismatch for source_id={source_id}: {digest} != {ev_dict['sha256']}"
        )

    inicio = int(ev_dict["inicio"])
    fim = int(ev_dict["fim"])
    if canonical[inicio:fim] != ev_dict["trecho_exato"]:
        raise ValueError(
            f"Catalog slice mismatch for source_id={source_id}: "
            f"{canonical[inicio:fim]!r} != {ev_dict['trecho_exato']!r}"
        )

    pointer = str(ev_dict.get("ponteiro_json", ""))
    if not pointer.startswith("/"):
        raise ValueError(f"Invalid JSON pointer in catalog evidence: {pointer!r}")
    tokens = [t.replace("~1", "/").replace("~0", "~") for t in pointer[1:].split("/")]
    cur: object = record
    for token in tokens:
        if not isinstance(cur, dict) or token not in cur:
            raise KeyError(
                f"JSON pointer {pointer!r} not found on source_id={source_id}"
            )
        cur = cur[token]
    if len(tokens) == 1:
        expected_entry = (
            f"{json.dumps(tokens[0], ensure_ascii=False)}:"
            f"{json.dumps(cur, ensure_ascii=False, sort_keys=True, separators=(',', ':'))}"
        )
        if ev_dict["trecho_exato"] != expected_entry:
            raise ValueError(
                f"Catalog pointer {pointer!r} does not match slice {ev_dict['trecho_exato']!r}"
            )
    return canonical, cur


def vote_record_evidence(
    meta: NormaMeta,
    vote_record: dict,
    *,
    papel: str = "votacao_sapl",
    votacoes_source: str = "votacoes.json",
) -> EvidenciaFonte:
    """Create exact canonical JSON evidence for a SAPL vote record in `votacoes.json`."""
    canonical = json.dumps(
        vote_record, ensure_ascii=False, sort_keys=True, separators=(",", ":")
    )
    digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
    raw_id = vote_record.get("id")
    if isinstance(raw_id, int) and not isinstance(raw_id, bool) and raw_id > 0:
        locator = f"{votacoes_source}?id={raw_id}"
        source_id = raw_id
    else:
        raw_mid = (
            vote_record["materia"]
            if "materia" in vote_record
            else vote_record.get("materia_id")
        )
        locator = f"{votacoes_source}?materia={raw_mid}"
        source_id = meta.source_id
    return EvidenciaFonte(
        papel=papel,
        tipo_fonte="votacao_sapl",
        urn=meta.urn,
        source_id=source_id,
        url=meta.url_norma,
        snapshot=locator,
        sha256=digest,
        trecho_exato=canonical,
        inicio=0,
        fim=len(canonical),
        linha_inicio=1,
        linha_fim=1,
        ponteiro_json="",
    )


def resolve_vote_evidence(
    votacoes_path: Path,
    ev: EvidenciaFonte | dict,
) -> tuple[str, dict]:
    """Resolve a `votacao_sapl` evidence locator (`<file>?id=<vote_id>`) against `votacoes.json`."""
    ev_dict = asdict(ev) if isinstance(ev, EvidenciaFonte) else ev
    snapshot = str(ev_dict.get("snapshot", ""))
    if "?id=" not in snapshot:
        raise ValueError(f"Unsupported vote snapshot locator: {snapshot!r}")
    vote_id_str = snapshot.rsplit("?id=", 1)[1]
    if not vote_id_str.isdigit():
        raise ValueError(f"Invalid vote id in snapshot locator: {snapshot!r}")
    vote_id = int(vote_id_str)

    raw = json.loads(votacoes_path.read_text(encoding="utf-8"))
    if isinstance(raw, list):
        records = raw
    elif isinstance(raw, dict) and isinstance(raw.get("records"), list):
        records = raw["records"]
    else:
        raise ValueError(
            f"Expected JSON list or {{'records': [...]}} in {votacoes_path}"
        )

    matches = [
        rec for rec in records if isinstance(rec, dict) and rec.get("id") == vote_id
    ]
    if len(matches) != 1:
        raise KeyError(
            f"Expected 1 vote record with id={vote_id} in {votacoes_path}, found {len(matches)}"
        )
    record = matches[0]

    canonical = json.dumps(
        record, ensure_ascii=False, sort_keys=True, separators=(",", ":")
    )
    digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
    if digest != ev_dict["sha256"]:
        raise ValueError(
            f"Vote SHA-256 mismatch for id={vote_id}: {digest} != {ev_dict['sha256']}"
        )

    inicio = int(ev_dict["inicio"])
    fim = int(ev_dict["fim"])
    if canonical[inicio:fim] != ev_dict["trecho_exato"]:
        raise ValueError(
            f"Vote slice mismatch for id={vote_id}: "
            f"{canonical[inicio:fim]!r} != {ev_dict['trecho_exato']!r}"
        )
    return canonical, record


def quorum_config_evidence(
    meta: NormaMeta,
    config: QuorumConfig | dict,
    *,
    papel: str = "config_quorum",
    config_source: str = "quorum_config.json",
) -> EvidenciaFonte:
    """Create canonical JSON evidence identifying the quorum rule/membership configuration."""
    raw_cfg = asdict(config) if isinstance(config, QuorumConfig) else dict(config)
    canonical = json.dumps(
        raw_cfg, ensure_ascii=False, sort_keys=True, separators=(",", ":")
    )
    digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
    return EvidenciaFonte(
        papel=papel,
        tipo_fonte="config_quorum",
        urn=meta.urn,
        source_id=meta.source_id,
        url="",
        snapshot=config_source,
        sha256=digest,
        trecho_exato=canonical,
        inicio=0,
        fim=len(canonical),
        linha_inicio=1,
        linha_fim=1,
        ponteiro_json="",
    )


def resolve_quorum_config_evidence(
    config_path: Path,
    ev: EvidenciaFonte | dict,
) -> tuple[str, dict]:
    """Resolve a `config_quorum` evidence locator against a saved quorum config JSON file."""
    ev_dict = asdict(ev) if isinstance(ev, EvidenciaFonte) else ev
    raw = json.loads(config_path.read_text(encoding="utf-8"))
    if not isinstance(raw, dict):
        raise ValueError(f"Expected JSON object in {config_path}")

    candidates = [raw, asdict(QuorumConfig.from_dict(raw))]
    matched_canonical: str | None = None
    matched_dict: dict | None = None
    for cand in candidates:
        canonical = json.dumps(
            cand, ensure_ascii=False, sort_keys=True, separators=(",", ":")
        )
        if hashlib.sha256(canonical.encode("utf-8")).hexdigest() == ev_dict["sha256"]:
            matched_canonical = canonical
            matched_dict = cand
            break
    if matched_canonical is None or matched_dict is None:
        raw_canonical = json.dumps(
            raw, ensure_ascii=False, sort_keys=True, separators=(",", ":")
        )
        raw_digest = hashlib.sha256(raw_canonical.encode("utf-8")).hexdigest()
        raise ValueError(
            f"Quorum config SHA-256 mismatch: {raw_digest} != {ev_dict['sha256']}"
        )

    inicio = int(ev_dict["inicio"])
    fim = int(ev_dict["fim"])
    if matched_canonical[inicio:fim] != ev_dict["trecho_exato"]:
        raise ValueError(
            f"Quorum config slice mismatch: {matched_canonical[inicio:fim]!r} != {ev_dict['trecho_exato']!r}"
        )
    return matched_canonical, matched_dict


def text_span_evidence(
    meta: NormaMeta,
    parsed: ParsedNorma,
    span: TextSpan | None,
    papel: str,
) -> EvidenciaFonte:
    """Build exact source-evidence span from a parsed TextSpan."""
    if span is None:
        raise ValueError(f"Missing exact TextSpan for {meta.urn} ({papel})")
    if not parsed.source_sha256:
        raise ValueError(f"Missing source_sha256 for {meta.urn}")
    if not (0 <= span.inicio <= span.fim <= parsed.source_length):
        raise ValueError(f"Span out of bounds for {meta.urn}: {span}")
    return EvidenciaFonte(
        papel=papel,
        tipo_fonte="texto_extraido",
        urn=meta.urn,
        source_id=meta.source_id,
        url=meta.url_norma,
        snapshot=f"txt/{meta.source_id}.txt",
        sha256=parsed.source_sha256,
        trecho_exato=span.trecho_exato,
        inicio=span.inicio,
        fim=span.fim,
        linha_inicio=span.linha_inicio,
        linha_fim=span.linha_fim,
        ponteiro_json="",
    )


@dataclass
class Achado:
    prefixo: InitVar[str]
    id: str = field(init=False)
    categoria: str
    grau: str  # "certo" | "provavel"
    urn_origem: str
    norma_origem: str
    url_origem: str
    urn_alvo: str
    norma_alvo: str
    url_alvo: str
    artigo: int
    paragrafo: int
    detalhe: str
    trecho: str
    teorema: str = field(init=False)
    # Extra structured fields for Lean code generation
    payload: dict
    evidencia: Evidencia = "structurally_checked"
    evidencias: list[EvidenciaFonte] = field(default_factory=list)
    extracao: str = "nao_verificada"
    extracao_motivo: str = ""

    def __post_init__(self, prefixo: str) -> None:
        identity = (
            self.categoria,
            self.urn_origem,
            self.urn_alvo,
            self.artigo,
            self.paragrafo,
            self.payload,
            self.extracao,
            [asdict(ev) for ev in self.evidencias],
        )
        data = json.dumps(
            identity, sort_keys=True, ensure_ascii=False, separators=(",", ":")
        )
        self.id = hashlib.sha256(data.encode()).hexdigest()[:16]
        self.teorema = f"{prefixo}_{self.id}"


def _iso_to_int(iso: str | None) -> int | None:
    if not iso or len(iso) < 10:
        return None
    digits = iso[:10].replace("-", "")
    if len(digits) == 8 and digits.isdigit():
        return int(digits)
    return None


def _norm_key(tipo_sigla: str, numero: str, ano: int) -> tuple[str, str, int]:
    clean_num = numero.replace(".", "").lstrip("0") or "0"
    return (tipo_sigla.upper(), clean_num, ano)


def _find_dups(seq: list[int]) -> list[int]:
    seen: set[int] = set()
    dups: list[int] = []
    for d in seq:
        if d in seen and d not in dups:
            dups.append(d)
        seen.add(d)
    return dups


def _find_bounded_gaps(seq: list[int], max_step: int = 10) -> list[tuple[int, int]]:
    if len(seq) < 2 or (seq[0] // 100) != 1:
        return []
    gaps: list[tuple[int, int]] = []
    for i in range(len(seq) - 1):
        a, b = seq[i], seq[i + 1]
        na, nb = a // 100, b // 100
        prev_n = (seq[i - 1] // 100) if i > 0 else 0
        next_n = (seq[i + 2] // 100) if i + 2 < len(seq) else 0
        if (prev_n and na < prev_n) or (next_n and next_n < nb):
            continue
        if na >= 1 and nb > na + 1 and (nb - na) <= max_step:
            gaps.append((a, b))
    return gaps


def _scope_label(art_desig: int, par_desig: int = 0, inc_desig: int = 0) -> str:
    parts = [decode_artigo(art_desig)]
    if par_desig:
        parts.append(decode_paragrafo(par_desig))
    if inc_desig:
        parts.append(f"inciso {decode_inciso(inc_desig)}")
    return ", ".join(parts)


def _resolve_as_of_date(catalog: list[NormaMeta], as_of_date: int | str | None) -> int:
    """Resolve a deterministic fixed cutoff date (YYYYMMDD), never using the system clock."""
    if isinstance(as_of_date, int) and not isinstance(as_of_date, bool):
        y, rem = divmod(as_of_date, 10000)
        m, d = divmod(rem, 100)
        if not (1800 <= y <= 9999 and is_valid_ymd(y, m, d)):
            raise ValueError(f"Invalid as_of_date integer: {as_of_date}")
        return as_of_date
    if isinstance(as_of_date, str):
        parsed = _valid_iso_date_int(as_of_date)
        if parsed is None:
            raise ValueError(f"Invalid as_of_date ISO string: {as_of_date!r}")
        return parsed
    dates: list[int] = []
    for meta in catalog:
        d1 = _valid_iso_date_int(meta.data)
        if d1 is not None:
            dates.append(d1)
        d2 = _valid_iso_date_int(meta.data_publicacao)
        if d2 is not None:
            dates.append(d2)
    return max(dates) if dates else 99991231


def _catalog_meta_verifiable(meta: NormaMeta) -> bool:
    return (
        meta.source_id > 0
        and bool(meta.urn)
        and meta.tipo_sigla.upper() in SUPPORTED_TIPO_SIGLA
        and _parse_positive_norm_num(meta.numero) is not None
        and 1800 <= meta.ano <= 2999
        and _valid_iso_date_int(meta.data) is not None
    )


def _decoded_key_matches_meta(decoded: dict, meta: NormaMeta) -> bool:
    num = _parse_positive_norm_num(meta.numero)
    if num is None:
        return False
    if (
        decoded["tipo"] != meta.tipo_sigla.upper()
        or decoded["numero"] != num
        or decoded["ano"] != meta.ano
    ):
        return False
    data_escrita = decoded.get("data_escrita")
    if data_escrita is not None:
        meta_date = _valid_iso_date_int(meta.data)
        if meta_date is None or data_escrita != meta_date:
            return False
    return True


def _analyze_despesa_pessoal_periodo_eleitoral_lrf(
    catalog: list[NormaMeta],
    parsed_by_urn: dict[str, ParsedNorma],
) -> list[Achado]:
    """Detect electoral-period / post-mandate personnel-expense increases violating LRF art. 21, II–IV."""
    from scripts.analyzers.lrf import analyze_despesa_pessoal_periodo_eleitoral_lrf

    return analyze_despesa_pessoal_periodo_eleitoral_lrf(catalog, parsed_by_urn)


_DELEG_DETALHE = {
    "fixacaoMultaSemFaixa": (
        "Delega a Decreto a fixação do valor de multa sem faixa legal (piso/teto) na norma "
        "(CF/88 art. 5º, II; CTN art. 97, V)"
    ),
    "reducaoTributaria": (
        "Autoriza o Executivo a conceder ou estabelecer redução tributária por Decreto "
        "(CF/88 art. 150, I e § 6º; CTN art. 97, VI)"
    ),
    "atualizacaoTabelaIptuSemIndice": (
        "Delega a Decreto a atualização da Tabela de Valores do IPTU sem vínculo a índice "
        "oficial de correção monetária (CTN art. 97, II; Súmula 160/STJ)"
    ),
}


def analyze_corpus(
    catalog: list[NormaMeta],
    parsed_by_urn: dict[str, ParsedNorma],
    quorum_config: QuorumConfig | dict | None = None,
    votacoes: list[dict] | dict | None = None,
    incomplete_materia_ids: list[int] | set[int] | None = None,
    quorum_config_source: str | None = None,
    votacoes_source: str | None = None,
    usable_text_source_ids: Collection[int] | None = None,
    as_of_date: int | str | None = None,
    *,
    city: CityConfig | None = None,
) -> tuple[list[Achado], dict]:
    """Analyze parsed norms and return (findings, summary)."""
    from scripts.analyzers.colisoes import analyze_repeals_and_collisions
    from scripts.analyzers.context import build_corpus_context
    from scripts.analyzers.estrutura import (
        analyze_norma_estrutura,
        analyze_paragrafo_unico_com_numerado,
    )
    from scripts.analyzers.lrf import (
        analyze_beneficio_fiscal_lrf_art14,
        analyze_beneficio_pj_longo_prazo_lrf_art14a,
        analyze_despesa_pessoal_periodo_eleitoral_lrf,
        analyze_receita_alienacao_despesa_corrente_lrf,
        analyze_subvencao_lrf_art26,
    )
    from scripts.analyzers.norma_checks import (
        analyze_norma_budget_and_numerals,
        analyze_norma_dates_and_words,
        analyze_norma_substantive,
    )
    from scripts.analyzers.quorum_e_multas import analyze_fine_ranges, analyze_quorum
    from scripts.analyzers.remissoes import (
        analyze_norma_remissoes,
        analyze_remissao_dispositivo_duplicado,
    )

    ctx = build_corpus_context(catalog, parsed_by_urn, as_of_date=as_of_date)
    data_corte = ctx.data_corte
    revogada_norma = ctx.revogada_norma
    by_urn = ctx.by_urn
    achados: list[Achado] = []

    analyze_repeals_and_collisions(ctx, achados)

    for meta in catalog:
        parsed = parsed_by_urn.get(meta.urn)
        if not parsed:
            continue
        label_origem = f"{meta.tipo_sigla} {meta.numero}/{meta.ano}"
        data_sancao_int = _iso_to_int(meta.data)
        data_pub_int = _iso_to_int(meta.data_publicacao)

        analyze_norma_substantive(
            ctx, meta, parsed, label_origem, data_sancao_int, data_pub_int, achados
        )
        analyze_paragrafo_unico_com_numerado(meta, parsed, label_origem, achados)
        analyze_norma_budget_and_numerals(
            meta, parsed, label_origem, data_sancao_int, achados
        )

        citing_repealed = meta.urn in revogada_norma
        analyze_norma_estrutura(
            ctx, meta, parsed, label_origem, data_sancao_int, achados
        )
        analyze_norma_dates_and_words(meta, parsed, label_origem, achados)
        analyze_norma_remissoes(
            ctx, meta, parsed, label_origem, data_sancao_int, citing_repealed, achados
        )

    analyze_remissao_dispositivo_duplicado(ctx, achados)
    quorum_summary = analyze_quorum(
        ctx,
        quorum_config=quorum_config,
        votacoes=votacoes,
        incomplete_materia_ids=incomplete_materia_ids,
        votacoes_source=votacoes_source,
        quorum_config_source=quorum_config_source,
        achados=achados,
    )
    fine_audit = analyze_fine_ranges(ctx, achados)
    achados.extend(
        analyze_despesa_pessoal_periodo_eleitoral_lrf(catalog, parsed_by_urn)
    )
    achados.extend(
        analyze_receita_alienacao_despesa_corrente_lrf(catalog, parsed_by_urn)
    )
    achados.extend(analyze_beneficio_fiscal_lrf_art14(catalog, parsed_by_urn))
    achados.extend(analyze_beneficio_pj_longo_prazo_lrf_art14a(catalog, parsed_by_urn))
    achados.extend(analyze_subvencao_lrf_art26(catalog, parsed_by_urn))

    by_cat: dict[str, int] = {}
    by_extracao: dict[str, int] = {}
    occurrences: dict[str, int] = {}
    for a in achados:
        occurrence = occurrences.get(a.id, 0) + 1
        occurrences[a.id] = occurrence
        if occurrence > 1:
            a.id = f"{a.id}_{occurrence}"
            a.teorema = f"{a.teorema}_{occurrence}"
        by_cat[a.categoria] = by_cat.get(a.categoria, 0) + 1
        by_extracao[a.extracao] = by_extracao.get(a.extracao, 0) + 1

    revogadas_map: dict[str, str] = {}
    for target_urn, revokers in revogada_norma.items():
        target_meta = by_urn.get(target_urn)
        if not target_meta:
            continue
        labels: list[str] = []
        for rv in revokers:
            if rv == "cabecalho_oficial":
                labels.append("Cabeçalho oficial")
            elif rv in by_urn:
                rm = by_urn[rv]
                labels.append(f"{rm.tipo_sigla} {rm.numero}/{rm.ano}")
        revogadas_map[str(target_meta.source_id)] = (
            ", ".join(dict.fromkeys(labels)) or "Revogada"
        )

    effective_usable_sids = (
        usable_text_source_ids
        if usable_text_source_ids is not None
        else {meta.source_id for meta in catalog if meta.urn in parsed_by_urn}
    )
    achados_por_legislatura = compute_legislature_aggregates(
        catalog,
        achados,
        city=city if city is not None else load_city(),
        usable_text_source_ids=effective_usable_sids,
    )

    summary = {
        "normas_no_catalogo": len(catalog),
        "normas_com_texto": len(effective_usable_sids),
        "normas_analisadas_texto": len(parsed_by_urn),
        "normas_revogadas_detectadas": len(revogada_norma),
        "total_achados": len(achados),
        "por_categoria": by_cat,
        "por_extracao": by_extracao,
        "data_corte": data_corte,
        "revogadas": revogadas_map,
        "faixas_multa": fine_audit,
        "achados_por_legislatura": achados_por_legislatura,
    }
    if quorum_summary is not None:
        summary["quorum"] = quorum_summary
    return achados, summary


def write_results(
    achados: list[Achado],
    summary: dict,
    out_dir: Path,
    quorum_report: dict | None = None,
    relationships_report: dict | None = None,
) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "achados.json").write_text(
        json.dumps([asdict(a) for a in achados], ensure_ascii=False, indent=2),
        encoding="utf-8",
    )
    summary_compact = dict(summary)
    fine_audit = summary.get("faixas_multa")
    if isinstance(fine_audit, dict):
        (out_dir / "faixas_multa.json").write_text(
            json.dumps(fine_audit, ensure_ascii=False, indent=2),
            encoding="utf-8",
        )
        summary_compact["faixas_multa"] = {
            k: v for k, v in fine_audit.items() if k not in ("ranges", "pairs")
        }
    (out_dir / "resumo.json").write_text(
        json.dumps(summary_compact, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )
    if quorum_report is not None:
        write_quorum_report(quorum_report, out_dir)
    if relationships_report is not None:
        from scripts.relationships import write_relationships

        write_relationships(relationships_report, out_dir)
    csv_fields = [
        "id",
        "categoria",
        "grau",
        "norma_origem",
        "url_origem",
        "norma_alvo",
        "url_alvo",
        "artigo",
        "paragrafo",
        "detalhe",
        "trecho",
        "teorema",
        "evidencia",
    ]
    with (out_dir / "achados.csv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=csv_fields)
        writer.writeheader()
        for a in achados:
            row = asdict(a)
            writer.writerow({k: row[k] for k in csv_fields})
