"""Official municipal Prefeitura HTML/PDF table catalog source adapter.

Parses public HTML DataTables legislation catalogs (such as Nova Santa Rosa's
novasantarosa.pr.gov.br/legislacao/ pages) into normalized NormaMeta entries
with deterministic URL-based source IDs.
"""

from __future__ import annotations

import datetime
import hashlib
import http.client
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from collections.abc import Callable, Iterable
from dataclasses import dataclass
from html.parser import HTMLParser
from typing import Any

from scripts.sources.sapl import NormaMeta, normalize_https
from scripts.urn import build_urn

DEFAULT_USER_AGENT = "mcr-law-lean/0.1"
_MAX_SOURCE_ID = 2_147_483_646
_RETRYABLE_HTTP_CODES = frozenset({429, 500, 502, 503, 504})
_RE_TRAILING_NUMBER = re.compile(r"([0-9][0-9A-Za-z./-]*)$")
_RE_DATE_DMY = re.compile(r"^(\d{2})/(\d{2})/(\d{4})$")
_RE_C1_CTRL = re.compile(r"[\x80-\x9f]")


@dataclass(frozen=True)
class PrefeituraHtmlSection:
    path: str
    tipo_id: int
    tipo_sigla: str
    tipo_descricao: str
    include_numbers: tuple[str, ...] = ()
    exclude_numbers: tuple[str, ...] = ()


@dataclass(frozen=True)
class PrefeituraHtmlConfig:
    base_url: str
    estado: str
    municipio: str
    sections: tuple[PrefeituraHtmlSection, ...]
    esfera: str = "M"
    delay_seconds: float = 0.2
    user_agent: str = DEFAULT_USER_AGENT


def _decode_c1_cp1252(text: str) -> str:
    """Repair C1 control characters produced by Windows-1252 numeric HTML entities."""
    if not _RE_C1_CTRL.search(text):
        return text
    return _RE_C1_CTRL.sub(
        lambda m: bytes([ord(m.group(0))]).decode("cp1252", errors="replace"),
        text,
    )


def normalize_norm_number(raw: str) -> str:
    """Extract and normalize a norm number such as 'Lei Ordinária 0001' -> '1'."""
    cleaned = " ".join(raw.split())
    match = _RE_TRAILING_NUMBER.search(cleaned)
    token = match.group(1) if match else cleaned
    if token.isdigit():
        return token.lstrip("0") or "0"
    return token


def _parse_dmy_date(raw: str) -> str | None:
    cleaned = raw.strip()
    if not cleaned:
        return None
    match = _RE_DATE_DMY.fullmatch(cleaned)
    if not match:
        return None
    day, month, year = int(match.group(1)), int(match.group(2)), int(match.group(3))
    try:
        return datetime.date(year, month, day).isoformat()
    except ValueError:
        return None


def canonical_url_key(url: str) -> str:
    """Build a scheme-independent canonical key for deterministic IDs and deduplication."""
    parts = urllib.parse.urlsplit(url.strip())
    host = (parts.hostname or "").lower()
    if parts.port is not None:
        host = f"{host}:{parts.port}"
    path = urllib.parse.unquote(parts.path or "/")
    return f"{host}{path}"


def stable_source_id_from_url(url: str) -> int:
    """Derive a deterministic positive 31-bit integer source_id from a canonical URL."""
    key = canonical_url_key(url)
    digest = hashlib.sha256(key.encode("utf-8")).digest()
    return 1 + (int.from_bytes(digest[:4], "big") % _MAX_SOURCE_ID)


class _LegislationTableParser(HTMLParser):
    """Extract rows from `<table id="tabela"><tbody>...</tbody></table>` (or first tbody)."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self._table_depth = 0
        self._in_target_table = False
        self._saw_target_table = False
        self._in_tbody = False
        self._in_tr = False
        self._in_td = False
        self._cur_cells: list[str] = []
        self._cur_text: list[str] = []
        self._cur_hrefs: list[str] = []
        self.target_rows: list[tuple[list[str], list[str]]] = []
        self.fallback_rows: list[tuple[list[str], list[str]]] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        attr_map = dict(attrs)
        if tag == "table":
            self._table_depth += 1
            if attr_map.get("id") == "tabela":
                self._in_target_table = True
                self._saw_target_table = True
        elif tag == "tbody" and self._table_depth > 0:
            self._in_tbody = True
        elif tag == "tr" and self._in_tbody:
            self._in_tr = True
            self._cur_cells = []
            self._cur_hrefs = []
        elif tag == "td" and self._in_tr:
            self._in_td = True
            self._cur_text = []
        elif tag == "a" and self._in_td:
            href = (attr_map.get("href") or "").strip()
            if href:
                self._cur_hrefs.append(href)

    def handle_endtag(self, tag: str) -> None:
        if tag == "td" and self._in_td:
            self._in_td = False
            cell = " ".join(_decode_c1_cp1252("".join(self._cur_text)).split())
            self._cur_cells.append(cell)
        elif tag == "tr" and self._in_tr:
            self._in_tr = False
            row = (self._cur_cells, self._cur_hrefs)
            if self._in_target_table:
                self.target_rows.append(row)
            else:
                self.fallback_rows.append(row)
        elif tag == "tbody" and self._in_tbody:
            self._in_tbody = False
        elif tag == "table" and self._table_depth > 0:
            self._table_depth -= 1
            if self._table_depth == 0:
                self._in_target_table = False

    def handle_data(self, data: str) -> None:
        if self._in_td:
            self._cur_text.append(data)

    @property
    def rows(self) -> list[tuple[list[str], list[str]]]:
        return self.target_rows if self._saw_target_table else self.fallback_rows


def fetch_html(
    url: str,
    *,
    user_agent: str = DEFAULT_USER_AGENT,
    timeout: int = 30,
    max_retries: int = 3,
    backoff_seconds: float = 0.5,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
    sleep: Callable[[float], None] = time.sleep,
) -> str:
    """Fetch an HTML catalog page with polite retries on transient HTTP/network failures."""
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": user_agent,
            "Accept": "text/html,application/xhtml+xml;q=0.9,*/*;q=0.8",
        },
    )
    last_exc: Exception | None = None
    for attempt in range(max_retries + 1):
        try:
            with urlopen(req, timeout=timeout) as resp:
                raw = resp.read()
                charset = "utf-8"
                headers = getattr(resp, "headers", None)
                if headers is not None and hasattr(headers, "get_content_charset"):
                    charset = headers.get_content_charset() or "utf-8"
                return raw.decode(charset, errors="replace")
        except urllib.error.HTTPError as exc:
            last_exc = exc
            if exc.code not in _RETRYABLE_HTTP_CODES or attempt >= max_retries:
                raise
            retry_after = exc.headers.get("Retry-After") if exc.headers else None
            delay = backoff_seconds * (2**attempt)
            if retry_after and retry_after.strip().isdigit():
                delay = max(delay, float(retry_after.strip()))
            sleep(delay)
        except (
            urllib.error.URLError,
            http.client.HTTPException,
            TimeoutError,
            OSError,
        ) as exc:
            last_exc = exc
            if attempt >= max_retries:
                raise
            sleep(backoff_seconds * (2**attempt))
    assert last_exc is not None
    raise last_exc


def parse_legislation_table(
    html_text: str,
    *,
    cfg: PrefeituraHtmlConfig,
    section: PrefeituraHtmlSection,
    page_url: str,
) -> list[NormaMeta]:
    """Parse one HTML legislation table into normalized NormaMeta entries."""
    parser = _LegislationTableParser()
    parser.feed(html_text)
    parser.close()

    include_set = frozenset(section.include_numbers)
    exclude_set = frozenset(section.exclude_numbers)
    out: list[NormaMeta] = []

    for cells, hrefs in parser.rows:
        if len(cells) < 5:
            continue
        numero = normalize_norm_number(cells[0])
        if not numero:
            continue
        if include_set and numero not in include_set:
            continue
        if exclude_set and numero in exclude_set:
            continue

        ano_raw = cells[1].strip()
        ano = int(ano_raw) if ano_raw.isdigit() else 0
        ementa = cells[2].strip()
        data_iso = _parse_dmy_date(cells[3]) or ""
        data_pub = _parse_dmy_date(cells[4])
        if not ano and len(data_iso) >= 4 and data_iso[:4].isdigit():
            ano = int(data_iso[:4])

        raw_href = hrefs[0] if hrefs else ""
        if not raw_href:
            continue
        resolved = urllib.parse.urljoin(page_url, raw_href)
        url_pdf = normalize_https(resolved, cfg.base_url)
        if not url_pdf:
            continue

        source_id = stable_source_id_from_url(url_pdf)
        urn = build_urn(
            esfera=cfg.esfera,
            tipo_sigla=section.tipo_sigla,
            data_iso=data_iso,
            numero=numero,
            estado=cfg.estado,
            municipio=cfg.municipio,
        )
        out.append(
            NormaMeta(
                urn=urn,
                source_id=source_id,
                tipo_id=section.tipo_id,
                tipo_sigla=section.tipo_sigla,
                tipo_descricao=section.tipo_descricao,
                numero=numero,
                ano=ano,
                data=data_iso,
                data_publicacao=data_pub,
                ementa=ementa,
                url_norma=url_pdf,
                url_pdf=url_pdf,
                materia_id=None,
            )
        )
    return out


def iter_normas(
    cfg: PrefeituraHtmlConfig,
    tipo_ids: Iterable[int],
    limit: int | None = None,
    *,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
    sleep: Callable[[float], None] = time.sleep,
) -> list[NormaMeta]:
    """Fetch and parse all configured HTML sections matching tipo_ids."""
    requested = set(tipo_ids)
    html_cache: dict[str, str] = {}
    seen_urls: dict[str, int] = {}
    seen_source_ids: dict[int, str] = {}
    out: list[NormaMeta] = []

    for section in cfg.sections:
        if section.tipo_id not in requested:
            continue
        page_url = urllib.parse.urljoin(
            cfg.base_url.rstrip("/") + "/", section.path.lstrip("/")
        )
        if page_url not in html_cache:
            if html_cache and cfg.delay_seconds > 0:
                sleep(cfg.delay_seconds)
            html_cache[page_url] = fetch_html(
                page_url,
                user_agent=cfg.user_agent,
                urlopen=urlopen,
                sleep=sleep,
            )

        rows = parse_legislation_table(
            html_cache[page_url],
            cfg=cfg,
            section=section,
            page_url=page_url,
        )
        for meta in rows:
            url_key = canonical_url_key(meta.url_pdf or meta.url_norma)
            if url_key in seen_urls:
                continue
            prev_key = seen_source_ids.get(meta.source_id)
            if prev_key is not None and prev_key != url_key:
                raise ValueError(
                    f"source_id collision ({meta.source_id}) between {prev_key!r} and {url_key!r}"
                )
            seen_urls[url_key] = meta.source_id
            seen_source_ids[meta.source_id] = url_key
            out.append(meta)
            if limit is not None and len(out) >= limit:
                return out

    return out
