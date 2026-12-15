"""Stdlib-only Google Drive public folder source adapter.

Used for municipalities whose official portal links to public Google Drive
folders containing PDF acts (e.g., Câmara Municipal de Pato Bragado).
Listings are fetched via Google Drive's static ``embeddedfolderview`` endpoint
without API keys or CAPTCHA bypasses, and exact enactment dates are extracted
from downloaded PDF texts during catalog finalization.
"""

from __future__ import annotations

import hashlib
import html as html_lib
import json
import re
import time
import urllib.request
from collections.abc import Callable, Iterable, Mapping
from dataclasses import dataclass, replace
from html.parser import HTMLParser
from pathlib import Path
from typing import Any

from scripts.sources.mercedes_prefeitura import (
    _RE_HEADER_NUMERIC_DATE,
    _RE_PUB_NUMERIC_DATE,
    _RE_PUB_WRITTEN_DATE,
    _format_iso_date,
    _parse_pt_month,
)
from scripts.sources.sapl import USER_AGENT as DEFAULT_USER_AGENT
from scripts.sources.sapl import NormaMeta
from scripts.text_utils import normalize_ascii
from scripts.urn import build_urn

DRIVE_VIEW_ORIGIN = "https://drive.google.com"
DRIVE_EMBED_URL = "https://drive.google.com/embeddedfolderview?id={folder_id}#list"
DRIVE_VIEW_URL = "https://drive.google.com/file/d/{file_id}/view"
DRIVE_DOWNLOAD_URL = (
    "https://drive.usercontent.google.com/download?id={file_id}&export=download"
)

SOURCE_ID_BASE = 200_000_000
SOURCE_ID_SPAN = 1_800_000_000

_RE_DRIVE_ID = re.compile(r"^[A-Za-z0-9_-]{10,128}$")
_RE_FILE_HREF = re.compile(
    r"https?://drive\.google\.com/file/d/([A-Za-z0-9_-]+)/", re.IGNORECASE
)
_RE_FOLDER_HREF = re.compile(
    r"https?://drive\.google\.com/drive/folders/([A-Za-z0-9_-]+)", re.IGNORECASE
)
_RE_YEAR_ONLY = re.compile(r"^(19|20)\d{2}$")
_RE_PLACEHOLDER_TITLE = re.compile(
    r"\b(?:nao\s+emitida|ausente\s+nos\s+arquivos)\b", re.IGNORECASE
)
_RE_EMBED_MARKER = re.compile(
    r"(?:flip-entries|flip-folder|embeddedfolderview)", re.IGNORECASE
)
_RE_LOGIN_MARKER = re.compile(
    r"(?:accounts\.google\.com/ServiceLogin|ServiceLogin|Sign in - Google Accounts)",
    re.IGNORECASE,
)

# Header/closing date patterns for municipal acts (scoped to each act's own type).
_RE_YEAR_TOKEN = r"([12]\.?\d{3}|[Ll]\.9\d{2})"
_RE_MONTH_TOKEN = (
    r"([A-Za-zÀ-ÖØ-öø-ÿ]{2,}(?:-\s*\n|\n)[A-Za-zÀ-ÖØ-öø-ÿ]{2,}|[A-Za-zÀ-ÖØ-öø-ÿ]+)"
)
_RE_DATA_WRITTEN_DATE = re.compile(
    r"(?im)^\s*data\s*[:|*'\".3;\s]{0,6}\b(\d{1,2})\s*[º°o]?\s*de\s+"
    rf"{_RE_MONTH_TOKEN}\s+de\s+{_RE_YEAR_TOKEN}\b",
)
_RE_CLOSING_WRITTEN_DATE = re.compile(
    r"(?im)"
    r"(?:^\s*(?:g[aáeéb]binete\s+d[oa]\s+presi\s*d[eê](?:nte|ncia)|"
    r"sala\s+das\s+sess[oõ]es|"
    r"edif[ií]cio\s+da\s+c[aâê]mara\s+municipal|"
    r"c[aâê]mara\s+municipal\s+de\s+pato\s+bra[,\-\s]*gado)"
    r"[\s\S]{0,100}?"
    r"|^\s*pato\s+bra[,\-\s]*gado(?:\s*[-–—,/]\s*(?:pr|paran[aá]|estado\s+do\s+paran[aá]))?)"
    r"\s*[,.]?\s*(?:(?:em|aos)\s*[*'\".,:\-]?\s*)?\b(\d{1,2})\s*[º°o]?\s*de\s+"
    rf"{_RE_MONTH_TOKEN}\s+de\s+{_RE_YEAR_TOKEN}\b",
)
# Reject matches where the text between a place/office anchor and the date crosses
# operative clauses, effective-date phrases, or citations to other acts.
_RE_NON_SIGNATURE_BRIDGE = re.compile(
    r"(?i)\b(?:resolve|decreta|art\.?|contar|per[ií]odo|protocolo|"
    r"portaria|resolu[cç][aã]o|lei|decreto|revog\w*|conced\w*|nomei\w*|"
    r"exoner\w*|s[ií]mbolo|lotad[ao]|cargo|usando|atribui[cç][oõ]es)\b"
)

# Boundary lines that start appended publication-proof pages (Diário Oficial
# Eletrônico newspaper sheets, summary "Extrato de ..." slips, appended Errata
# slips, or TCE-PR eContas receipts) scanned after the signed Câmara act itself.
_RE_PUBLICATION_APPENDIX_LINE = re.compile(
    r"^\s*(?:"
    r"(?i:.{0,10}de\s+acordo\s+com\s+a\s+lei\s+muni[cç]ipal\s+n.{0,8}1\.?232\b)|"
    r".{0,12}(?:DI[AÁ]|D)?RIO\s*OFICIAL\s+ELETR[OÕÔ]NICO\s*$|"
    r"(?i:extrato\s+de\s+(?:portarias?|decretos?\s+legislativos?)\b)|"
    r"(?i:errata\s+de\s+(?:portarias?|decretos?\s+legislativos?)\s*$)|"
    r"(?i:portal\s+econtas\s+paran[aá]\b)"
    r")"
)


def strip_appended_publication_pages(text: str) -> str:
    """Drop trailing Diário Oficial / Extrato / eContas proof pages from a PDF text.

    Guards against truncating PDFs whose entire content is a Diário Oficial page
    by requiring at least 15 preceding lines and 200 non-whitespace characters of
    primary act text before any appendix boundary.
    """
    lines = text.splitlines()
    char_count = 0
    for idx, line in enumerate(lines):
        if (
            idx >= 15
            and char_count >= 200
            and _RE_PUBLICATION_APPENDIX_LINE.match(line)
        ):
            return "\n".join(lines[:idx]).rstrip()
        char_count += len(line.strip())
    return text


def _parse_ocr_year(raw: str) -> int | None:
    cleaned = raw.replace(".", "").strip()
    if cleaned and cleaned[0] in ("L", "l"):
        cleaned = "1" + cleaned[1:]
    return int(cleaned) if cleaned.isdigit() and len(cleaned) == 4 else None


def _parse_ocr_month(raw: str) -> int | None:
    cleaned = re.sub(r"[-\s]+", "", raw)
    return _parse_pt_month(cleaned)


def _act_header_date_pattern(tipo_descricao: str | None) -> re.Pattern[str]:
    """Return a line-anchored header date regex restricted to the act's own type."""
    norm = normalize_ascii(tipo_descricao or "").lower().strip()
    if norm == "decreto legislativo":
        type_pat = r"decreto(?:\s+(?:legislativo|legi[^\n]{0,12}))?"
    elif norm == "portaria":
        type_pat = r"(?:portari[aá]|portania|jrtaria)"
    elif norm:
        type_pat = r"\s+".join(re.escape(w) for w in norm.split())
    else:
        type_pat = r"(?:decreto(?:\s+legislativo)?|portaria)"
    return re.compile(
        r"(?im)^\s*(?:[^\w\n]{0,6}\s*)?"
        r"(?:(?:re)?publica[cç][aã]o\s*[-–—:]?\s*|errata\s*[-–—:]?\s*)?"
        rf"{type_pat}\s*(?:n\.?\s*[º°o9]?\.?\s*)?\d{{1,5}}(?:\s*[/\-]\s*\d{{2,4}})?"
        r"\s*[,\-–—]?\s*(?:de\s+)?"
        rf"\b(\d{{1,2}})\s*[º°o]?\s*de\s+([A-Za-zÀ-ÖØ-öø-ÿ]+)\s+de\s+{_RE_YEAR_TOKEN}\b",
    )


@dataclass(frozen=True)
class GoogleDriveFileOverride:
    numero: str | None = None
    ano: int | None = None


@dataclass(frozen=True)
class GoogleDriveSection:
    folder_id: str
    portal_url: str
    tipo_id: int
    tipo_sigla: str
    tipo_descricao: str
    filename_prefix: str
    descend_year_folders: bool = False
    exclude_file_ids: tuple[str, ...] = ()
    file_overrides: tuple[tuple[str, GoogleDriveFileOverride], ...] = ()


@dataclass(frozen=True)
class GoogleDriveConfig:
    estado: str
    municipio: str
    sections: tuple[GoogleDriveSection, ...]
    esfera: str = "M"
    delay_seconds: float = 0.2
    user_agent: str = DEFAULT_USER_AGENT


@dataclass(frozen=True)
class DriveFolderEntry:
    kind: str  # "file" or "folder"
    entry_id: str
    title: str


class _EmbeddedFolderParser(HTMLParser):
    """Parse ``flip-entry`` rows from Google Drive ``embeddedfolderview`` HTML."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.entries: list[DriveFolderEntry] = []
        self._in_entry = False
        self._entry_depth = 0
        self._current_href: str | None = None
        self._in_title = False
        self._title_depth = 0
        self._title_parts: list[str] = []

    @staticmethod
    def _has_class(attrs: list[tuple[str, str | None]], target: str) -> bool:
        for key, val in attrs:
            if key == "class" and val and target in val.split():
                return True
        return False

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if tag == "div" and not self._in_entry and self._has_class(attrs, "flip-entry"):
            self._in_entry = True
            self._entry_depth = 1
            self._current_href = None
            self._in_title = False
            self._title_depth = 0
            self._title_parts = []
            return

        if not self._in_entry:
            return

        if tag == "div":
            self._entry_depth += 1
            if not self._in_title and self._has_class(attrs, "flip-entry-title"):
                self._in_title = True
                self._title_depth = 1
                self._title_parts = []
            elif self._in_title:
                self._title_depth += 1
        elif tag == "a" and self._current_href is None:
            for key, val in attrs:
                if key == "href" and val:
                    self._current_href = val
                    break

    def handle_data(self, data: str) -> None:
        if self._in_title:
            self._title_parts.append(data)

    def handle_endtag(self, tag: str) -> None:
        if not self._in_entry or tag != "div":
            return

        if self._in_title:
            self._title_depth -= 1
            if self._title_depth == 0:
                self._in_title = False

        self._entry_depth -= 1
        if self._entry_depth == 0:
            self._in_entry = False
            href = self._current_href or ""
            title = re.sub(r"\s+", " ", "".join(self._title_parts)).strip()
            if title and href:
                file_match = _RE_FILE_HREF.search(href)
                folder_match = _RE_FOLDER_HREF.search(href)
                if file_match:
                    self.entries.append(
                        DriveFolderEntry("file", file_match.group(1), title)
                    )
                elif folder_match:
                    self.entries.append(
                        DriveFolderEntry("folder", folder_match.group(1), title)
                    )


def is_valid_drive_id(value: str) -> bool:
    return bool(_RE_DRIVE_ID.fullmatch(value))


def derive_drive_source_id(file_id: str) -> int:
    """Derive a stable positive integer source_id from a Google Drive file ID."""
    if not is_valid_drive_id(file_id):
        raise ValueError(f"Invalid Google Drive file_id: {file_id!r}")
    digest = hashlib.sha256(f"gdrive:{file_id}".encode()).digest()
    return SOURCE_ID_BASE + (int.from_bytes(digest[:8], "big") % SOURCE_ID_SPAN)


def extract_file_id_from_url(url: str) -> str | None:
    m = _RE_FILE_HREF.search(url or "")
    return m.group(1) if m else None


def parse_embedded_folder_html(html_text: str) -> list[DriveFolderEntry]:
    """Extract file and subfolder entries from a Drive ``embeddedfolderview`` page.

    Raises ``ValueError`` when the response is a login redirect or unrecognized
    HTML rather than a public Drive folder listing.
    """
    if _RE_LOGIN_MARKER.search(html_text):
        raise ValueError(
            "Google Drive folder returned a login page instead of a public listing"
        )
    parser = _EmbeddedFolderParser()
    parser.feed(html_text)
    parser.close()
    if not parser.entries and not _RE_EMBED_MARKER.search(html_text):
        raise ValueError(
            "Unrecognized HTML from Google Drive embeddedfolderview (no folder markers)"
        )
    return parser.entries


def parse_drive_filename(
    filename: str,
    *,
    filename_prefix: str,
    folder_year: int | None = None,
) -> tuple[str, int, str] | None:
    """Parse ``(numero, ano, ementa)`` from a Drive PDF filename.

    Returns ``None`` for non-PDFs, files not starting with ``filename_prefix``,
    or explicit non-act placeholders (``NÃO EMITIDA``, ``Ausente nos arquivos``).
    """
    clean_name = html_lib.unescape(filename).strip()
    if not clean_name.lower().endswith(".pdf"):
        return None
    stem = clean_name[:-4].strip()
    if not stem:
        return None

    norm_stem = normalize_ascii(stem)
    if _RE_PLACEHOLDER_TITLE.search(norm_stem):
        return None

    prefix_norm = normalize_ascii(filename_prefix).strip()
    if not prefix_norm:
        return None
    prefix_tokens = [re.escape(tok) for tok in prefix_norm.split()]
    prefix_pattern = r"^\s*" + r"\s+".join(prefix_tokens) + r"\b"
    m_prefix = re.match(prefix_pattern, norm_stem, re.IGNORECASE)
    if not m_prefix:
        return None

    rest_norm = norm_stem[m_prefix.end() :]
    m_num_yr = re.match(
        r"^\s*(?:n\.?\s*[o°º]?\.?\s*)?0*(\d{1,5})\s*(?:[-/\s]+)\s*((?:19|20)\d{2})\b",
        rest_norm,
        re.IGNORECASE,
    )
    if m_num_yr:
        numero = str(int(m_num_yr.group(1)))
        ano = int(m_num_yr.group(2))
        consumed_end = m_prefix.end() + m_num_yr.end()
    else:
        m_num_only = re.match(
            r"^\s*(?:n\.?\s*[o°º]?\.?\s*)?0*(\d{1,5})\b", rest_norm, re.IGNORECASE
        )
        if not m_num_only or folder_year is None:
            return None
        numero = str(int(m_num_only.group(1)))
        ano = folder_year
        consumed_end = m_prefix.end() + m_num_only.end()

    # Slice the original Unicode stem past the same prefix + number/year token span.
    raw_after = _slice_ementa(
        stem, filename_prefix=filename_prefix, numero=numero, ano=ano
    )
    if raw_after is None:
        raw_after = stem[consumed_end:].strip()
    ementa = re.sub(r"^[\s\-–—:.,]+", "", raw_after).strip()
    ementa = re.sub(r"\s+", " ", ementa)
    # Strip trailing pure-dash filler filenames like "Portaria 036 2016 -----"
    if ementa and set(ementa) <= {"-", "–", "—", "_"}:
        ementa = ""
    return numero, ano, ementa


def _slice_ementa(
    stem: str, *, filename_prefix: str, numero: str, ano: int
) -> str | None:
    prefix_words = filename_prefix.strip().split()
    # Allow accents on original stem while matching prefix words loosely by length/characters.
    word_pat = r"\s+".join(r"[A-Za-zÀ-ÖØ-öø-ÿ]+" for _ in prefix_words)
    pat = re.compile(
        rf"^\s*{word_pat}\s*(?:n\.?\s*[º°o]?\.?\s*)?0*{re.escape(numero)}\b"
        rf"(?:\s*[-/\s]+\s*{ano}\b)?",
        re.IGNORECASE,
    )
    m = pat.match(stem)
    return stem[m.end() :] if m else None


def _http_get_text(
    url: str,
    *,
    user_agent: str = DEFAULT_USER_AGENT,
    timeout: int = 30,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> str:
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": user_agent,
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


def _sorted_year_folders(
    entries: Iterable[DriveFolderEntry],
) -> list[tuple[int, DriveFolderEntry]]:
    folders = [
        (int(e.title.strip()), e)
        for e in entries
        if e.kind == "folder" and _RE_YEAR_ONLY.fullmatch(e.title.strip())
    ]
    folders.sort(key=lambda pair: (pair[0], pair[1].entry_id))
    return folders


def build_google_drive_catalog_from_listings(
    cfg: GoogleDriveConfig,
    folder_html_by_id: Mapping[str, str],
    *,
    tipo_ids: Iterable[int] | None = None,
    limit: int | None = None,
    source_id_fn: Callable[[str], int] = derive_drive_source_id,
) -> list[NormaMeta]:
    """Build deterministic ``NormaMeta`` entries from pre-fetched Drive folder HTML."""
    allowed_tipos = set(tipo_ids) if tipo_ids is not None else None
    seen_file_ids: set[str] = set()
    seen_sids: dict[int, str] = {}
    catalog: list[NormaMeta] = []

    for section in cfg.sections:
        if allowed_tipos is not None and section.tipo_id not in allowed_tipos:
            continue
        excluded = set(section.exclude_file_ids)
        overrides = dict(section.file_overrides)
        root_html = folder_html_by_id[section.folder_id]
        root_entries = parse_embedded_folder_html(root_html)

        file_buckets: list[tuple[int | None, list[DriveFolderEntry]]] = []
        if section.descend_year_folders:
            for folder_year, folder in _sorted_year_folders(root_entries):
                sub_html = folder_html_by_id[folder.entry_id]
                sub_entries = parse_embedded_folder_html(sub_html)
                file_buckets.append(
                    (folder_year, [e for e in sub_entries if e.kind == "file"])
                )
        else:
            file_buckets.append((None, [e for e in root_entries if e.kind == "file"]))

        for folder_year, files in file_buckets:
            files_sorted = sorted(files, key=lambda e: (e.title.casefold(), e.entry_id))
            for entry in files_sorted:
                if entry.entry_id in excluded or entry.entry_id in seen_file_ids:
                    continue
                parsed = parse_drive_filename(
                    entry.title,
                    filename_prefix=section.filename_prefix,
                    folder_year=folder_year,
                )
                if parsed is None:
                    continue
                numero, ano, ementa = parsed
                # Prefer folder year when a filename carries a clear future/mismatched year typo
                # (e.g. "Portaria 031 2026" inside folder "2023"); finalization verifies against PDF text.
                if folder_year is not None and ano != folder_year:
                    ano = folder_year
                override = overrides.get(entry.entry_id)
                if override is not None:
                    if override.numero is not None:
                        numero = override.numero
                    if override.ano is not None:
                        ano = override.ano

                sid = source_id_fn(entry.entry_id)
                if sid in seen_sids and seen_sids[sid] != entry.entry_id:
                    raise ValueError(
                        f"source_id collision ({sid}) between Drive files "
                        f"{seen_sids[sid]!r} and {entry.entry_id!r}"
                    )
                seen_sids[sid] = entry.entry_id
                seen_file_ids.add(entry.entry_id)

                urn = build_urn(
                    esfera=cfg.esfera,
                    tipo_sigla=section.tipo_sigla,
                    data_iso=f"{ano:04d}",
                    numero=numero,
                    estado=cfg.estado,
                    municipio=cfg.municipio,
                )
                catalog.append(
                    NormaMeta(
                        source_id=sid,
                        urn=urn,
                        tipo_id=section.tipo_id,
                        tipo_sigla=section.tipo_sigla,
                        tipo_descricao=section.tipo_descricao,
                        numero=numero,
                        ano=ano,
                        data="",
                        data_publicacao=None,
                        ementa=ementa,
                        url_norma=DRIVE_VIEW_URL.format(file_id=entry.entry_id),
                        url_pdf=DRIVE_DOWNLOAD_URL.format(file_id=entry.entry_id),
                    )
                )

    catalog.sort(
        key=lambda m: (
            m.tipo_id,
            m.ano,
            int(m.numero) if m.numero.isdigit() else 0,
            m.numero,
            m.source_id,
        )
    )
    if limit is not None:
        return catalog[:limit]
    return catalog


def fetch_google_drive_catalog(
    cfg: GoogleDriveConfig,
    *,
    tipo_ids: Iterable[int] | None = None,
    limit: int | None = None,
    fetch_html: Callable[[str], str] | None = None,
) -> list[NormaMeta]:
    """Fetch public Google Drive folder listings and return normalized ``NormaMeta`` rows."""
    allowed_tipos = set(tipo_ids) if tipo_ids is not None else None
    getter = fetch_html or (lambda url: _http_get_text(url, user_agent=cfg.user_agent))
    folder_html_by_id: dict[str, str] = {}

    for section in cfg.sections:
        if allowed_tipos is not None and section.tipo_id not in allowed_tipos:
            continue
        root_url = DRIVE_EMBED_URL.format(folder_id=section.folder_id)
        root_html = getter(root_url)
        folder_html_by_id[section.folder_id] = root_html
        if cfg.delay_seconds > 0:
            time.sleep(cfg.delay_seconds)

        if section.descend_year_folders:
            root_entries = parse_embedded_folder_html(root_html)
            for _, folder in _sorted_year_folders(root_entries):
                if folder.entry_id in folder_html_by_id:
                    continue
                sub_url = DRIVE_EMBED_URL.format(folder_id=folder.entry_id)
                folder_html_by_id[folder.entry_id] = getter(sub_url)
                if cfg.delay_seconds > 0:
                    time.sleep(cfg.delay_seconds)

    return build_google_drive_catalog_from_listings(
        cfg,
        folder_html_by_id,
        tipo_ids=allowed_tipos,
        limit=limit,
    )


def extract_act_dates_from_text(
    text: str,
    expected_year: int,
    *,
    tipo_descricao: str | None = None,
    min_year: int = 1993,
    max_year: int = 2030,
) -> tuple[str | None, str | None, str | None, str | None, str | None]:
    """Extract enactment date and optional publication date from an act's PDF text.

    Returns ``(data_iso, data_source, data_quote, pub_iso, pub_quote)``.
    Strips appended Diário Oficial / Extrato / eContas proof pages before matching,
    and requires ``year == expected_year`` so cited legislation or Câmara header
    typos never assign an act to a different legislature.
    """
    act_text = strip_appended_publication_pages(text)
    lines = act_text.splitlines()
    head_text = "\n".join(lines[:45])
    tail_text = "\n".join(lines[-45:])
    header_pat = _act_header_date_pattern(tipo_descricao)

    data_iso: str | None = None
    data_source: str | None = None
    data_quote: str | None = None

    def _try_written(
        pattern: re.Pattern[str],
        region: str,
        source: str,
        *,
        pick_last: bool = False,
        reject_non_signature: bool = False,
    ) -> bool:
        nonlocal data_iso, data_source, data_quote
        matches = list(pattern.finditer(region))
        if pick_last:
            matches.reverse()
        for m in matches:
            quote = m.group(0).strip()
            if reject_non_signature and _RE_NON_SIGNATURE_BRIDGE.search(quote):
                continue
            day = int(m.group(1))
            month_raw = m.group(2)
            year = _parse_ocr_year(m.group(3))
            if year is None or year != expected_year:
                continue
            month = _parse_ocr_month(month_raw)
            if month is None:
                continue
            iso = _format_iso_date(day, month, year)
            if iso:
                data_iso = iso
                data_source = source
                data_quote = quote
                return True
        return False

    if not _try_written(header_pat, head_text, "pdf_header"):
        _try_written(_RE_DATA_WRITTEN_DATE, head_text, "pdf_header")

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
        _try_written(
            _RE_CLOSING_WRITTEN_DATE,
            act_text,
            "pdf_signature",
            pick_last=True,
            reject_non_signature=True,
        )

    pub_iso: str | None = None
    pub_quote: str | None = None
    anchor_year = int(data_iso[:4]) if data_iso else expected_year
    for region in ("\n".join(lines[:25]), tail_text):
        if pub_iso is not None:
            break
        for m in _RE_PUB_WRITTEN_DATE.finditer(region):
            day, month_raw, year = int(m.group(1)), m.group(2), int(m.group(3))
            month = _parse_pt_month(month_raw)
            if (
                month is not None
                and min_year <= year <= max_year
                and abs(year - anchor_year) <= 1
            ):
                iso = _format_iso_date(day, month, year)
                if iso:
                    pub_iso = iso
                    pub_quote = m.group(0).strip()
                    break
        if pub_iso is None:
            for m in _RE_PUB_NUMERIC_DATE.finditer(region):
                day, month, year = int(m.group(1)), int(m.group(2)), int(m.group(3))
                if min_year <= year <= max_year and abs(year - anchor_year) <= 1:
                    iso = _format_iso_date(day, month, year)
                    if iso:
                        pub_iso = iso
                        pub_quote = m.group(0).strip()
                        break

    return data_iso, data_source, data_quote, pub_iso, pub_quote


def finalize_google_drive_catalog(
    catalog: list[NormaMeta],
    txt_dir: Path,
    cfg: GoogleDriveConfig,
) -> tuple[list[NormaMeta], dict[str, dict[str, Any]]]:
    """Finalize Google Drive act dates and URNs from extracted PDF texts.

    Replayable: re-running from cached ``catalog.json`` (e.g. ``--skip-fetch``)
    always re-derives dates from ``txt_dir`` and produces identical catalog and
    provenance outputs.
    """
    provenance: dict[str, dict[str, Any]] = {}
    finalized: list[NormaMeta] = []
    overrides_by_file_id: dict[str, GoogleDriveFileOverride] = {}
    for section in cfg.sections:
        for fid, override in section.file_overrides:
            overrides_by_file_id[fid] = override

    for meta in catalog:
        file_id = extract_file_id_from_url(meta.url_norma)
        override = overrides_by_file_id.get(file_id) if file_id else None
        numero = (
            override.numero
            if (override and override.numero is not None)
            else meta.numero
        )
        ano = override.ano if (override and override.ano is not None) else meta.ano

        txt_path = txt_dir / f"{meta.source_id}.txt"
        text = txt_path.read_text(encoding="utf-8") if txt_path.exists() else ""

        data_iso = ""
        data_source: str | None = None
        data_quote: str | None = None
        pub_iso: str | None = None
        pub_source: str | None = None
        pub_quote: str | None = None

        if text:
            (
                ext_data,
                ext_src,
                ext_quote,
                ext_pub,
                ext_pub_quote,
            ) = extract_act_dates_from_text(
                text, ano, tipo_descricao=meta.tipo_descricao
            )
            if ext_data:
                data_iso = ext_data
                data_source = ext_src
                data_quote = ext_quote
            if ext_pub:
                pub_iso = ext_pub
                pub_source = "pdf_header"
                pub_quote = ext_pub_quote

        urn_date = data_iso if data_iso else f"{ano:04d}"
        new_urn = build_urn(
            esfera=cfg.esfera,
            tipo_sigla=meta.tipo_sigla,
            data_iso=urn_date,
            numero=numero,
            estado=cfg.estado,
            municipio=cfg.municipio,
        )
        updated = replace(
            meta,
            numero=numero,
            ano=ano,
            urn=new_urn,
            data=data_iso,
            data_publicacao=pub_iso,
        )
        finalized.append(updated)
        provenance[str(updated.source_id)] = {
            "origin": "google_drive",
            "file_id": file_id,
            "data_source": data_source,
            "data_quote": data_quote,
            "data_publicacao_source": pub_source,
            "data_publicacao_quote": pub_quote,
        }

    return finalized, provenance


def save_google_drive_provenance(
    provenance: Mapping[str, dict[str, Any]], path: Path
) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(
        json.dumps(provenance, ensure_ascii=False, indent=2, sort_keys=True),
        encoding="utf-8",
    )
