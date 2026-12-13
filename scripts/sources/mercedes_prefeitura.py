"""Composite source adapter for Mercedes (PR): Prefeitura HTML/PDF catalog + Câmara SAPL API."""

from __future__ import annotations

import hashlib
import html as html_lib
import json
import re
import time
import urllib.parse
import urllib.request
from collections import defaultdict
from collections.abc import Callable, Iterable, Mapping
from dataclasses import dataclass, replace
from pathlib import Path
from typing import Any

from scripts.extract_text import extract_pdf_text
from scripts.sources.sapl import (
    USER_AGENT,
    NormaMeta,
    SaplConfig,
    download_pdf,
    iter_normas,
)
from scripts.text_utils import is_valid_ymd, normalize_ascii
from scripts.urn import build_urn

PREFEITURA_SOURCE_ID_BASE = 10_000_000_000
PREFEITURA_TIPO_LO = 101
PREFEITURA_TIPO_LC = 102
PREFEITURA_TIPO_LOM = 103

SAPL_SIGLA_NORMALIZATION: Mapping[str, tuple[str, str]] = {
    "LEO": ("LOM", "Lei Orgânica"),
    "REG": ("RI", "Regimento Interno"),
}

_MONTHS_PT: Mapping[str, int] = {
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

_RE_SELECT_CATEGORY = re.compile(
    r'<select\b[^>]*data-categoria="([^"]+)"[^>]*>(.*?)</select>',
    re.IGNORECASE | re.DOTALL,
)
_RE_OPTION = re.compile(
    r'<option\b[^>]*value="(\d+)"[^>]*>(.*?)</option>',
    re.IGNORECASE | re.DOTALL,
)
_RE_ANEXO_ITEM = re.compile(
    r'<li\b[^>]*class="[^"]*\banexo-item\b[^"]*"[^>]*>.*?'
    r'<a\b[^>]*href="([^"]+)"[^>]*>.*?'
    r'<div\b[^>]*class="[^"]*\banexo-nome\b[^"]*"[^>]*>(.*?)</div>',
    re.IGNORECASE | re.DOTALL,
)
_RE_EMENTARIO_HREF = re.compile(
    r'href="([^"]*ementario[^"]*\.pdf)"',
    re.IGNORECASE,
)
_RE_YEAR_ONLY = re.compile(r"^(19|20)\d{2}$")
_RE_PATH_YEAR = re.compile(r"/(19\d{2}|20\d{2})/\d{2}/")
_RE_LO_HEAD = re.compile(
    r"^\s*(?:lei\s*(?:ordin[aá]ria\s*|municipal\s*)?(?:n[º°o\.]*\s*)?)?"
    r"0*(\d{1,5})(?:\s*[/\-]\s*((?:19|20)\d{2}))?\b",
    re.IGNORECASE,
)
_RE_LC_HEAD = re.compile(
    r"^\s*(?:lei\s+complementar\s*(?:n[º°o\.]*\s*)?)?"
    r"0*(\d{1,4})(?:(?:\s*[/\-]\s*)?((?:19|20)\d{2}))?\b",
    re.IGNORECASE,
)
_RE_LC_GLUED = re.compile(
    r"^\s*lei\s+complementar\s*(?:n[º°o\.]*\s*)?0*(\d{1,3})((?:19|20)\d{2})\b",
    re.IGNORECASE,
)
_RE_SECONDARY_ATTACHMENT = re.compile(
    r"(?:\berrata\b|\bretifica[cç][aã]o\b|\(\s*anexo\s*\)|\banexos?\s*$"
    r"|\bparte\s+(?:ii|iii|iv|v|vi|vii|viii|ix|x|[2-9]|1\d)\b)",
    re.IGNORECASE,
)
_RE_PART_ONE = re.compile(r"\bparte\s+(?:i|1)\b", re.IGNORECASE)
_RE_PDF_LC_HEADER = re.compile(
    r"^\s*lei\s+complementar\s+(?:municipal\s+)?(?:n[º°o\.]*\s*)?0*(\d{1,4})\b",
    re.IGNORECASE | re.MULTILINE,
)
_RE_HEADER_WRITTEN_DATE = re.compile(
    r"(?:lei(?:\s+(?:ordin[aá]ria|complementar|municipal))?\s*"
    r"(?:n\.?\s*[º°o]?\.?\s*)?\d{1,5}(?:\s*[/\-]\s*\d{2,4})?\s*,?\s*de|"
    r"data\s*:)\s*(\d{1,2})\s*[º°o]?\s+de\s+([A-Za-zÀ-ÖØ-öø-ÿ]+)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)
_RE_HEADER_NUMERIC_DATE = re.compile(
    r"data\s*:\s*(\d{2})/(\d{2})/(\d{4})\b",
    re.IGNORECASE,
)
_RE_CLOSING_WRITTEN_DATE = re.compile(
    r"(?:munic[ií]pio\s+de\s+)?mercedes(?:\s*[-–—,/]\s*(?:pr|estado\s+do\s+paran[aá]))?"
    r"\s*,?\s*(?:em\s+)?(\d{1,2})\s*[º°o]?\s+de\s+([A-Za-zÀ-ÖØ-öø-ÿ]+)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)
_RE_PUB_WRITTEN_DATE = re.compile(
    r"publicado(?:\s+no\s+[^\n:]{1,80})?\s+(?:em|dia)\s*:?\s*"
    r"(\d{1,2})\s*[º°o]?\s+de\s+([A-Za-zÀ-ÖØ-öø-ÿ]+)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)
_RE_PUB_NUMERIC_DATE = re.compile(
    r"publicado(?:\s+no\s+[^\n:]{1,80})?\s+(?:em|dia)\s*:?\s*"
    r"(\d{2})/(\d{2})/(\d{4})\b",
    re.IGNORECASE,
)
_RE_EMENTARIO_ROW = re.compile(
    r"^\s*0*(\d{1,5})/(\d{2}|\d{4})\s+(\d{2})/(\d{2})/(\d{4})\b",
    re.MULTILINE,
)


@dataclass(frozen=True)
class PrefeituraConfig:
    base_url: str
    catalog_path: str = "/legislacao.php"
    category: str = "Leis"
    lc_subcategory_id: int = 44
    lom_subcategory_id: int | None = 30
    delay_seconds: float = 0.1


def _strip_tags(raw: str) -> str:
    return re.sub(r"\s+", " ", html_lib.unescape(re.sub(r"<[^>]+>", " ", raw))).strip()


def _origin(url: str) -> tuple[str, str, int | None]:
    parts = urllib.parse.urlsplit(url)
    scheme = parts.scheme.lower()
    host = (parts.hostname or "").lower()
    port = parts.port
    if (scheme == "http" and port == 80) or (scheme == "https" and port == 443):
        port = None
    return scheme, host, port


def canonicalize_prefeitura_url(href: str, base_url: str) -> tuple[str, str] | None:
    """Resolve and validate a Prefeitura href against base_url's origin.

    Returns ``(canonical_rel_path, encoded_absolute_url)`` or ``None`` if off-origin/invalid.
    """
    raw = html_lib.unescape(href).strip()
    if not raw or raw.startswith(("#", "javascript:", "mailto:")):
        return None
    joined = urllib.parse.urljoin(base_url.rstrip("/") + "/", raw)
    if _origin(joined) != _origin(base_url):
        return None
    parts = urllib.parse.urlsplit(joined)
    unquoted_path = urllib.parse.unquote(parts.path)
    rel_path = unquoted_path.lstrip("/")
    if not rel_path:
        return None
    encoded_path = urllib.parse.quote(unquoted_path, safe="/-._~()")
    abs_url = urllib.parse.urlunsplit(
        (parts.scheme, parts.netloc, encoded_path, parts.query, "")
    )
    return rel_path, abs_url


def derive_prefeitura_source_id(canonical_rel_path: str) -> int:
    """Derive a deterministic, order-independent integer ID above SAPL's ID space."""
    digest = hashlib.sha256(canonical_rel_path.encode("utf-8")).hexdigest()
    return PREFEITURA_SOURCE_ID_BASE + int(digest[:10], 16)


def parse_leis_subcategories(
    page_html: str, *, category: str = "Leis"
) -> list[tuple[int, str]]:
    """Parse ``<option value="id">label</option>`` for the target category select."""
    target = normalize_ascii(category)
    for cat_name, inner in _RE_SELECT_CATEGORY.findall(page_html):
        if normalize_ascii(cat_name) == target:
            out: list[tuple[int, str]] = []
            for raw_id, raw_label in _RE_OPTION.findall(inner):
                out.append((int(raw_id), _strip_tags(raw_label)))
            return out
    return []


def parse_ementario_href(page_html: str) -> str | None:
    """Discover the Prefeitura Ementário PDF link from legislacao.php HTML, if present."""
    match = _RE_EMENTARIO_HREF.search(page_html)
    return html_lib.unescape(match.group(1)).strip() if match else None


def parse_anexo_items(page_html: str) -> list[tuple[str, str]]:
    """Extract ``(href, title)`` tuples from ``<li class="anexo-item">`` blocks."""
    items: list[tuple[str, str]] = []
    for href, raw_title in _RE_ANEXO_ITEM.findall(page_html):
        title = _strip_tags(raw_title)
        if href.strip() and title:
            items.append((href.strip(), title))
    return items


def _clean_ementa(title: str, *, is_lc: bool) -> str:
    """Strip the leading law number prefix from a Prefeitura label to form an ementa."""
    if is_lc:
        stripped = _RE_LC_GLUED.sub("", title, count=1)
        if stripped == title:
            stripped = _RE_LC_HEAD.sub("", title, count=1)
    else:
        stripped = _RE_LO_HEAD.sub("", title, count=1)
    stripped = re.sub(r"^[\s\-–—:/.,]+", "", stripped).strip()
    return stripped or title.strip()


def _is_secondary_attachment(title: str) -> bool:
    if _RE_PART_ONE.search(title):
        return False
    return bool(_RE_SECONDARY_ATTACHMENT.search(title))


def _parse_lc_number_year(title: str, rel_path: str) -> tuple[str, int] | None:
    m_glued = _RE_LC_GLUED.match(title)
    if m_glued:
        return str(int(m_glued.group(1))), int(m_glued.group(2))
    m = _RE_LC_HEAD.match(title)
    if not m:
        return None
    numero = str(int(m.group(1)))
    if m.group(2):
        return numero, int(m.group(2))
    m_path = _RE_PATH_YEAR.search("/" + rel_path)
    if m_path:
        return numero, int(m_path.group(1))
    return None


def _parse_lo_number(title: str) -> str | None:
    m = _RE_LO_HEAD.match(title)
    if not m:
        return None
    num = int(m.group(1))
    return str(num) if num > 0 else None


def _title_explicitly_lc(title: str) -> bool:
    """Return True when a yearly-page heading explicitly identifies a Lei Complementar."""
    head = normalize_ascii(title[:64])
    return bool(
        re.search(r"(?:^|\b)(?:projeto\s+(?:de\s+)?)?lei\s+complementar\b", head)
        and not re.search(r"\baltera\s+(?:a\s+)?lei\s+complementar\b", head)
    )


def _format_iso_date(day: int, month: int, year: int) -> str | None:
    if not is_valid_ymd(year, month, day):
        return None
    return f"{year:04d}-{month:02d}-{day:02d}"


def _parse_pt_month(raw: str) -> int | None:
    return _MONTHS_PT.get(normalize_ascii(raw))


def extract_dates_from_text(
    text: str,
    expected_year: int,
) -> tuple[str | None, str | None, str | None, str | None, str | None]:
    """Extract ``(data_iso, data_source, data_quote, pub_iso, pub_quote)`` from PDF text.

    Sanction date and publication date are validated independently so that
    genuine ``data_publicacao < data`` anomalies are never suppressed.
    """
    lines = text.splitlines()
    head_text = "\n".join(lines[:45])
    tail_text = "\n".join(lines[-45:])

    data_iso: str | None = None
    data_source: str | None = None
    data_quote: str | None = None

    for m in _RE_HEADER_WRITTEN_DATE.finditer(head_text):
        day, month_raw, year = int(m.group(1)), m.group(2), int(m.group(3))
        month = _parse_pt_month(month_raw)
        if month is not None and year == expected_year:
            iso = _format_iso_date(day, month, year)
            if iso:
                data_iso = iso
                data_source = "pdf_header"
                data_quote = m.group(0).strip()
                break

    if data_iso is None:
        for m in _RE_HEADER_NUMERIC_DATE.finditer(head_text):
            day, month, year = int(m.group(1)), int(m.group(2)), int(m.group(3))
            if year == expected_year:
                iso = _format_iso_date(day, month, year)
                if iso:
                    data_iso = iso
                    data_source = "pdf_header"
                    data_quote = m.group(0).strip()
                    break

    if data_iso is None:
        for m in _RE_CLOSING_WRITTEN_DATE.finditer(tail_text):
            day, month_raw, year = int(m.group(1)), m.group(2), int(m.group(3))
            month = _parse_pt_month(month_raw)
            if month is not None and year == expected_year:
                iso = _format_iso_date(day, month, year)
                if iso:
                    data_iso = iso
                    data_source = "pdf_signature"
                    data_quote = m.group(0).strip()
                    break

    pub_iso: str | None = None
    pub_quote: str | None = None
    pub_regions = ("\n".join(lines[:25]), tail_text)
    for region in pub_regions:
        if pub_iso is not None:
            break
        for m in _RE_PUB_WRITTEN_DATE.finditer(region):
            day, month_raw, year = int(m.group(1)), m.group(2), int(m.group(3))
            month = _parse_pt_month(month_raw)
            if (
                month is not None
                and 1993 <= year <= 2030
                and abs(year - expected_year) <= 1
            ):
                iso = _format_iso_date(day, month, year)
                if iso:
                    pub_iso = iso
                    pub_quote = m.group(0).strip()
                    break
        if pub_iso is None:
            for m in _RE_PUB_NUMERIC_DATE.finditer(region):
                day, month, year = int(m.group(1)), int(m.group(2)), int(m.group(3))
                if 1993 <= year <= 2030 and abs(year - expected_year) <= 1:
                    iso = _format_iso_date(day, month, year)
                    if iso:
                        pub_iso = iso
                        pub_quote = m.group(0).strip()
                        break

    return data_iso, data_source, data_quote, pub_iso, pub_quote


def detect_lc_from_text(text: str, expected_num: str) -> bool:
    """Return True when the first 45 lines carry an explicit ``LEI COMPLEMENTAR Nº <num>`` header."""
    if not expected_num.isdigit():
        return False
    want = int(expected_num)
    head_text = "\n".join(text.splitlines()[:45])
    for m in _RE_PDF_LC_HEADER.finditer(head_text):
        if int(m.group(1)) == want:
            return True
    return False


def parse_ementario_dates(text: str) -> dict[tuple[str, int], str]:
    """Parse unambiguous ``(numero, ano) -> YYYY-MM-DD`` dates from the official Ementário PDF.

    Entries whose date year disagrees with the law's year, or with conflicting
    dates for the same ``(numero, ano)``, are discarded rather than guessed.
    """
    candidates: dict[tuple[str, int], set[str]] = defaultdict(set)
    for m in _RE_EMENTARIO_ROW.finditer(text):
        numero = str(int(m.group(1)))
        raw_yr = m.group(2)
        if len(raw_yr) == 2:
            yy = int(raw_yr)
            law_year = 1900 + yy if yy >= 90 else 2000 + yy
        else:
            law_year = int(raw_yr)
        day, month, date_year = int(m.group(3)), int(m.group(4)), int(m.group(5))
        if date_year != law_year:
            continue
        iso = _format_iso_date(day, month, date_year)
        if iso:
            candidates[(numero, law_year)].add(iso)
    return {key: next(iter(vals)) for key, vals in candidates.items() if len(vals) == 1}


def _http_get_text(
    url: str,
    timeout: int = 30,
    *,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> str:
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": USER_AGENT,
            "Accept": "text/html,application/xhtml+xml;q=0.9,*/*;q=0.8",
        },
    )
    with urlopen(req, timeout=timeout) as resp:
        raw: bytes = resp.read()
        charset = "utf-8"
        headers = getattr(resp, "headers", None)
        if headers is not None and hasattr(headers, "get_content_charset"):
            charset = headers.get_content_charset() or "utf-8"
    return raw.decode(charset, errors="replace")


def normalize_sapl_norma(norma: NormaMeta, sapl_cfg: SaplConfig) -> NormaMeta:
    """Normalize Mercedes SAPL siglas (LEO -> LOM, REG -> RI) and rebuild URN."""
    sigla_upper = norma.tipo_sigla.upper()
    if sigla_upper not in SAPL_SIGLA_NORMALIZATION:
        return norma
    new_sigla, new_desc = SAPL_SIGLA_NORMALIZATION[sigla_upper]
    new_urn = build_urn(
        esfera=sapl_cfg.esfera,
        tipo_sigla=new_sigla,
        data_iso=norma.data,
        numero=norma.numero,
        estado=sapl_cfg.estado,
        municipio=sapl_cfg.municipio,
    )
    return replace(
        norma,
        tipo_sigla=new_sigla,
        tipo_descricao=new_desc,
        urn=new_urn,
    )


def build_prefeitura_catalog_from_pages(
    pref_cfg: PrefeituraConfig,
    sapl_cfg: SaplConfig,
    yearly_pages: Mapping[int, str],
    lc_page_html: str | None = None,
    *,
    source_id_fn: Callable[[str], int] = derive_prefeitura_source_id,
) -> list[NormaMeta]:
    """Parse Prefeitura HTML pages into collision-checked ``NormaMeta`` entries.

    Deduplicates identical relative paths, preserves ``.odt``/``.doc`` laws as
    catalog-only entries (``url_pdf=None``), filters secondary attachments
    (``ERRATA``, ``RETIFICAÇÃO``, ``(ANEXO)``, ``PARTE II..VI``) only when a
    primary entry exists for ``(tipo_sigla, numero, ano)``, and raises
    ``ValueError`` on any ``source_id`` collision across distinct paths.
    """
    seen_paths: set[str] = set()
    seen_ids: dict[int, str] = {}
    raw_entries: list[tuple[NormaMeta, bool]] = []

    def _register(
        *,
        href: str,
        title: str,
        tipo_id: int,
        tipo_sigla: str,
        tipo_descricao: str,
        numero: str,
        ano: int,
        is_lc: bool,
    ) -> None:
        resolved = canonicalize_prefeitura_url(href, pref_cfg.base_url)
        if resolved is None:
            return
        rel_path, abs_url = resolved
        if rel_path in seen_paths:
            return
        seen_paths.add(rel_path)

        sid = source_id_fn(rel_path)
        if sid <= 0:
            raise ValueError(f"Derived non-positive source_id {sid} for {rel_path!r}")
        if sid in seen_ids and seen_ids[sid] != rel_path:
            raise ValueError(
                f"Prefeitura source_id collision ({sid}): {seen_ids[sid]!r} vs {rel_path!r}"
            )
        seen_ids[sid] = rel_path

        is_pdf = rel_path.lower().endswith(".pdf")
        urn = build_urn(
            esfera=sapl_cfg.esfera,
            tipo_sigla=tipo_sigla,
            data_iso="",
            numero=numero,
            estado=sapl_cfg.estado,
            municipio=sapl_cfg.municipio,
        )
        meta = NormaMeta(
            urn=urn,
            source_id=sid,
            tipo_id=tipo_id,
            tipo_sigla=tipo_sigla,
            tipo_descricao=tipo_descricao,
            numero=numero,
            ano=ano,
            data="",
            data_publicacao=None,
            ementa=_clean_ementa(title, is_lc=is_lc),
            url_norma=abs_url,
            url_pdf=abs_url if is_pdf else None,
            materia_id=None,
        )
        raw_entries.append((meta, _is_secondary_attachment(title)))

    if lc_page_html:
        for href, title in parse_anexo_items(lc_page_html):
            resolved = canonicalize_prefeitura_url(href, pref_cfg.base_url)
            if resolved is None:
                continue
            rel_path, _ = resolved
            parsed = _parse_lc_number_year(title, rel_path)
            if parsed is None:
                continue
            numero, ano = parsed
            _register(
                href=href,
                title=title,
                tipo_id=PREFEITURA_TIPO_LC,
                tipo_sigla="LC",
                tipo_descricao="Lei Complementar",
                numero=numero,
                ano=ano,
                is_lc=True,
            )

    for year in sorted(yearly_pages.keys()):
        page_html = yearly_pages[year]
        for href, title in parse_anexo_items(page_html):
            if _title_explicitly_lc(title):
                numero = _parse_lo_number(title)
                if numero is None:
                    continue
                _register(
                    href=href,
                    title=title,
                    tipo_id=PREFEITURA_TIPO_LC,
                    tipo_sigla="LC",
                    tipo_descricao="Lei Complementar",
                    numero=numero,
                    ano=year,
                    is_lc=True,
                )
            else:
                numero = _parse_lo_number(title)
                if numero is None:
                    continue
                _register(
                    href=href,
                    title=title,
                    tipo_id=PREFEITURA_TIPO_LO,
                    tipo_sigla="LO",
                    tipo_descricao="Lei Ordinária",
                    numero=numero,
                    ano=year,
                    is_lc=False,
                )

    # Filter secondary attachments when a primary entry exists for the same key.
    has_primary: set[tuple[str, str, int]] = {
        (m.tipo_sigla, m.numero, m.ano)
        for m, is_secondary in raw_entries
        if not is_secondary
    }
    filtered: list[NormaMeta] = []
    seen_lc_keys: set[tuple[str, int]] = set()
    for meta, is_secondary in raw_entries:
        key = (meta.tipo_sigla, meta.numero, meta.ano)
        if is_secondary and key in has_primary:
            continue
        if meta.tipo_sigla == "LC":
            lc_key = (meta.numero, meta.ano)
            if lc_key in seen_lc_keys:
                continue
            seen_lc_keys.add(lc_key)
        filtered.append(meta)

    filtered.sort(
        key=lambda m: (
            m.tipo_sigla,
            m.ano,
            int(m.numero) if m.numero.isdigit() else 0,
            m.source_id,
        )
    )
    return filtered


def fetch_mercedes_catalog(
    pref_cfg: PrefeituraConfig,
    sapl_cfg: SaplConfig,
    *,
    sapl_tipo_ids: Iterable[int],
    limit: int | None = None,
    cache_ementario_path: Path | None = None,
    fetch_html: Callable[[str], str] = _http_get_text,
    fetch_sapl: Callable[
        [SaplConfig, Iterable[int], int | None], list[NormaMeta]
    ] = iter_normas,
    download_ementario: Callable[[str, Path], bool] | None = None,
) -> list[NormaMeta]:
    """Fetch and merge the Mercedes Prefeitura HTML catalog and Câmara SAPL norms."""
    catalog_url = urllib.parse.urljoin(
        pref_cfg.base_url.rstrip("/") + "/", pref_cfg.catalog_path.lstrip("/")
    )
    root_html = fetch_html(catalog_url)

    if cache_ementario_path is not None:
        ementario_href = parse_ementario_href(root_html)
        if ementario_href:
            resolved = canonicalize_prefeitura_url(ementario_href, pref_cfg.base_url)
            if resolved is not None:
                _, ementario_url = resolved
                dl = download_ementario or (
                    lambda url, dest: download_pdf(
                        url, dest, delay_seconds=pref_cfg.delay_seconds
                    )
                )
                dl(ementario_url, cache_ementario_path)

    subcategories = parse_leis_subcategories(root_html, category=pref_cfg.category)
    yearly_pages: dict[int, str] = {}
    lc_html: str | None = None

    for sub_id, label in subcategories:
        if sub_id == pref_cfg.lc_subcategory_id:
            sub_url = f"{catalog_url}?cat={urllib.parse.quote(pref_cfg.category)}&sub={sub_id}"
            lc_html = fetch_html(sub_url)
            if pref_cfg.delay_seconds > 0:
                time.sleep(pref_cfg.delay_seconds)
        elif _RE_YEAR_ONLY.fullmatch(label):
            sub_url = f"{catalog_url}?cat={urllib.parse.quote(pref_cfg.category)}&sub={sub_id}"
            yearly_pages[int(label)] = fetch_html(sub_url)
            if pref_cfg.delay_seconds > 0:
                time.sleep(pref_cfg.delay_seconds)

    prefeitura_normas = build_prefeitura_catalog_from_pages(
        pref_cfg,
        sapl_cfg,
        yearly_pages,
        lc_html,
    )

    sapl_ids = list(sapl_tipo_ids)
    sapl_raw = fetch_sapl(sapl_cfg, sapl_ids, None) if sapl_ids else []
    sapl_normas = [normalize_sapl_norma(n, sapl_cfg) for n in sapl_raw]

    merged = sapl_normas + prefeitura_normas
    seen_sids: set[int] = set()
    for item in merged:
        if item.source_id in seen_sids:
            raise ValueError(
                f"Duplicate source_id across merged catalog: {item.source_id}"
            )
        seen_sids.add(item.source_id)

    if limit is not None:
        return merged[:limit]
    return merged


def load_cached_ementario_dates(
    ementario_pdf: Path | None,
) -> dict[tuple[str, int], str]:
    """Extract unambiguous LO sanction dates from a cached Prefeitura Ementário PDF."""
    if ementario_pdf is None or not ementario_pdf.exists():
        return {}
    txt, _ = extract_pdf_text(ementario_pdf, ocr=False)
    if not txt:
        return {}
    return parse_ementario_dates(txt)


def finalize_mercedes_catalog(
    catalog: list[NormaMeta],
    txt_dir: Path,
    sapl_cfg: SaplConfig,
    *,
    ementario_dates: Mapping[tuple[str, int], str] | None = None,
) -> tuple[list[NormaMeta], dict[str, dict[str, Any]]]:
    """Finalize Prefeitura LC classification, dates, and URNs before parsing/analysis.

    SAPL records (``source_id < PREFEITURA_SOURCE_ID_BASE``) are preserved verbatim
    aside from sigla normalization. Returns ``(updated_catalog, provenance_by_sid)``.
    """
    em_dates = ementario_dates or {}
    provenance: dict[str, dict[str, Any]] = {}
    finalized: list[NormaMeta] = []

    for meta in catalog:
        if meta.source_id < PREFEITURA_SOURCE_ID_BASE:
            norm = normalize_sapl_norma(meta, sapl_cfg)
            finalized.append(norm)
            provenance[str(norm.source_id)] = {
                "origin": "sapl",
                "data_source": "sapl" if norm.data else None,
                "data_publicacao_source": "sapl" if norm.data_publicacao else None,
            }
            continue

        txt_path = txt_dir / f"{meta.source_id}.txt"
        text = txt_path.read_text(encoding="utf-8") if txt_path.exists() else ""

        tipo_id = meta.tipo_id
        tipo_sigla = meta.tipo_sigla
        tipo_desc = meta.tipo_descricao
        promoted_to_lc = False
        if tipo_sigla == "LO" and text and detect_lc_from_text(text, meta.numero):
            tipo_id = PREFEITURA_TIPO_LC
            tipo_sigla = "LC"
            tipo_desc = "Lei Complementar"
            promoted_to_lc = True

        data_iso = meta.data
        data_source: str | None = "catalog" if data_iso else None
        data_quote: str | None = None
        pub_iso = meta.data_publicacao
        pub_source: str | None = "catalog" if pub_iso else None
        pub_quote: str | None = None

        if text:
            ext_data, ext_src, ext_quote, ext_pub, ext_pub_quote = (
                extract_dates_from_text(text, meta.ano)
            )
            if not data_iso and ext_data:
                data_iso = ext_data
                data_source = ext_src
                data_quote = ext_quote
            if not pub_iso and ext_pub:
                pub_iso = ext_pub
                pub_source = "pdf_header"
                pub_quote = ext_pub_quote

        if not data_iso and tipo_sigla == "LO":
            em_iso = em_dates.get((meta.numero, meta.ano))
            if em_iso:
                data_iso = em_iso
                data_source = "ementario"
                data_quote = f"{meta.numero}/{meta.ano} {em_iso}"

        new_urn = build_urn(
            esfera=sapl_cfg.esfera,
            tipo_sigla=tipo_sigla,
            data_iso=data_iso,
            numero=meta.numero,
            estado=sapl_cfg.estado,
            municipio=sapl_cfg.municipio,
        )
        updated = replace(
            meta,
            urn=new_urn,
            tipo_id=tipo_id,
            tipo_sigla=tipo_sigla,
            tipo_descricao=tipo_desc,
            data=data_iso,
            data_publicacao=pub_iso,
        )
        finalized.append(updated)
        provenance[str(updated.source_id)] = {
            "origin": "prefeitura",
            "promoted_to_lc": promoted_to_lc,
            "data_source": data_source,
            "data_quote": data_quote,
            "data_publicacao_source": pub_source,
            "data_publicacao_quote": pub_quote,
        }

    return finalized, provenance


def save_date_provenance(provenance: Mapping[str, dict[str, Any]], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(
        json.dumps(provenance, ensure_ascii=False, indent=2, sort_keys=True),
        encoding="utf-8",
    )
