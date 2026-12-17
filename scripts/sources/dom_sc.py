"""Official DOM/SC (CIGA) + optional Câmara Resoluções source adapter.

Supports Santa Catarina municipalities published on the Diário Oficial dos
Municípios de Santa Catarina (`edicao.dom.sc.gov.br` / `diariomunicipal.sc.gov.br`)
and optional supplemental Câmara Municipal CloudSoft/CIGA resolution archives.

Pure Python stdlib for HTML parsing and multi-format attachment extraction
(DOCX, ODT, OLE2 MS-DOC, RTF, HTML, plain text), delegating PDF attachments
to `scripts.extract_text.extract_pdf_text_with_provenance`.
"""

from __future__ import annotations

import concurrent.futures
import datetime
import hashlib
import html as html_lib
import http.client
import io
import json
import math
import os
import re
import shutil
import struct
import subprocess
import tempfile
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
import zipfile
from collections.abc import Callable, Iterable
from dataclasses import dataclass
from html.parser import HTMLParser
from pathlib import Path
from typing import Any

from scripts.extract_text import (
    DEFAULT_OCR_PSM,
    ExtractionProvenance,
    extract_pdf_text_with_provenance,
    write_provenance,
    write_text_atomic,
)
from scripts.sources.sapl import DEFAULT_MAX_PDF_BYTES, NormaMeta
from scripts.text_utils import normalize_ascii
from scripts.urn import build_urn

DEFAULT_USER_AGENT = "lean-brlaw/0.1"
MAX_XML_UNCOMPRESSED_BYTES = 25 * 1024 * 1024
_RETRYABLE_HTTP_CODES = frozenset({429, 500, 502, 503, 504})

_OLE2_MAGIC = b"\xd0\xcf\x11\xe0\xa1\xb1\x1a\xe1"
_ZIP_MAGIC = b"PK\x03\x04"

_FREESECT = 0xFFFFFFFF
_ENDOFCHAIN = 0xFFFFFFFE
_FATSECT = 0xFFFFFFFD
_DIFSECT = 0xFFFFFFFC

_RE_DATE_DMY = re.compile(r"\b(\d{2})/(\d{2})/(\d{4})\b")
_RE_ATO_LINK = re.compile(
    r'<a\s+[^>]*href="[^"]*/atos/(\d+)"[^>]*>(.*?)</a>',
    re.IGNORECASE | re.DOTALL,
)
_RE_ARQUIVOSBD_LINK = re.compile(
    r'<a\s+[^>]*href="(https?://[^"]*diariomunicipal\.sc\.gov\.br/arquivosbd/atos/[^"]+)"([^>]*)>',
    re.IGNORECASE,
)
_RE_SIGNED_EDITION_LINK = re.compile(
    r'href="(https?://edicao\.dom\.sc\.gov\.br/[^"]+\.pdf(?:#page=\d+)?)"',
    re.IGNORECASE,
)
_RE_MEDIA_HEADING = re.compile(
    r'<h4\s+class="media-heading"[^>]*>(.*?)</h4>',
    re.IGNORECASE | re.DOTALL,
)
_RE_FIELD_PAIR = re.compile(
    r'<div\s+class="field-label"[^>]*>(.*?)</div>\s*<div\s+class="field-value"[^>]*>(.*?)</div>',
    re.IGNORECASE | re.DOTALL,
)
_RE_PAGER_PAGE = re.compile(r"AtoNormativoASolrDocument_page=(\d+)")
_RE_CAMARA_TOTAL = re.compile(
    r'class="pbw_paginacao"[^>]*>.*?de\s*<strong>\s*(\d+)\s*</strong>',
    re.IGNORECASE | re.DOTALL,
)
_RE_CAMARA_LINK = re.compile(
    r'<a\s+[^>]*href="([^"]*/(\d+))"[^>]*>(.*?)</a>',
    re.IGNORECASE | re.DOTALL,
)
_RE_CAMARA_ANEXO = re.compile(
    r'<a\s+[^>]*href="(https?://[^"]+)"[^>]*>(.*?)</a>',
    re.IGNORECASE | re.DOTALL,
)
_RE_RES_NUM_ANO = re.compile(
    r"(?:RESOLU[ÇC][ÃA]O(?:\s+LEGISLATIVA)?|DECRETO\s+LEGISLATIVO)\s*"
    r"(?:N[º°o\.]*\s*)?0*(\d+(?:\.\d+)?)\s*/\s*(\d{4})",
    re.IGNORECASE,
)
_RE_NORM_NUM = re.compile(
    r"\b(?:LEI(?:\s+COMPLEMENTAR|\s+ORDIN[ÁA]RIA|\s+MUNICIPAL)?|"
    r"DECRETO(?:\s+(?:LEGISLATIVO|MUNICIPAL))?|EMENDA\s+[ÀA]\s+LEI\s+ORG[ÂA]NICA)\s*"
    r"(?:N[º°o\.]*\s*)?0*(\d+(?:\.\d+)?)(?:\s*/\s*(\d{4}))?",
    re.IGNORECASE,
)
_RE_TEXT_DATE_PT = re.compile(
    r"\b(\d{1,2})\s*(?:º|°)?\s+de\s+"
    r"(janeiro|fevereiro|mar[çc]o|abril|maio|junho|julho|agosto|"
    r"setembro|outubro|novembro|dezembro)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)
_MONTHS_PT = {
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
_RE_TAG = re.compile(r"<[^>]+>")
_RE_WS = re.compile(r"\s+")
_RE_C1_CTRL = re.compile(r"[\x80-\x9f]")


@dataclass(frozen=True)
class CamaraResolucoesConfig:
    base_url: str
    section_path: str
    years: tuple[int, ...]
    tipo_id: int
    tipo_sigla: str
    tipo_descricao: str
    source_id_offset: int = 1_000_000_000
    attachment_origins: tuple[str, ...] = ("https://www.cloudsoftcam.com.br",)


@dataclass(frozen=True)
class DomScConfig:
    base_url: str
    detail_base_url: str
    municipality_id: int
    estado: str
    municipio: str
    years: tuple[int, ...]
    esfera: str = "M"
    delay_seconds: float = 0.05
    user_agent: str = DEFAULT_USER_AGENT
    extra_act_ids: tuple[int, ...] = ()
    exclude_act_ids: tuple[int, ...] = ()
    camara_resolucoes: CamaraResolucoesConfig | None = None


@dataclass(frozen=True)
class DomScGridRow:
    dom_id: int
    titulo: str
    publicado_em: str
    ano: int | None
    numero: str
    publicador: str
    subcategoria: str
    status: str
    data_sancao: str
    data_vigencia: str
    epigrafe: str
    ementa: str


@dataclass(frozen=True)
class DomScDetail:
    dom_id: int
    titulo: str
    categoria: str
    subcategoria: str
    numero: str
    ano: int | None
    publicado_em: str
    data_sancao: str
    data_vigencia: str
    status: str
    epigrafe: str
    ementa: str
    url_anexo: str | None
    url_edicao: str | None


@dataclass(frozen=True)
class CamaraListItem:
    camara_id: int
    year: int
    titulo: str
    url_norma: str
    data_publicacao: str
    ementa: str


@dataclass(frozen=True)
class CamaraDetail:
    camara_id: int
    html_text: str
    attachments: tuple[tuple[str, str], ...]
    primary_attachment_url: str | None
    use_html_text: bool


def _clean_html_inline(fragment: str) -> str:
    text = _RE_TAG.sub(" ", fragment)
    text = html_lib.unescape(text)
    if _RE_C1_CTRL.search(text):
        text = _RE_C1_CTRL.sub(
            lambda m: bytes([ord(m.group(0))]).decode("cp1252", errors="replace"),
            text,
        )
    text = text.replace("\xa0", " ")
    return _RE_WS.sub(" ", text).strip()


def _dmy_to_iso(value: str) -> str:
    m = _RE_DATE_DMY.search(value)
    if not m:
        return ""
    day, month, year = int(m.group(1)), int(m.group(2)), int(m.group(3))
    try:
        return datetime.date(year, month, day).isoformat()
    except ValueError:
        return ""


def _normalize_number(raw: str) -> str:
    cleaned = re.sub(r"\s+", "", raw or "").replace(".", "")
    cleaned = cleaned.strip("/-")
    if cleaned.isdigit():
        return str(int(cleaned))
    return cleaned


_RE_FIRST_ARTICLE = re.compile(r"(?im)^\s*art(?:\.|igo)?\s*1\b")
_RE_EPIGRAFE_START = re.compile(
    r"^\s*(?:(?:lei|decreto|resolu[çc][ãa]o|emenda|ato|portaria)\b"
    r"|(?:de\s+)?\d{1,2}\s*(?:º|°)?\s+de\s+)",
    re.IGNORECASE,
)
_RE_EMENTA_REF_VERB = re.compile(
    r"\b(?:altera|revoga|regulamenta|disp[õo]e|institui|acrescenta|"
    r"modifica|d[aá]\s+nova\s+reda[çc][ãa]o|lei|decreto|resolu[çc][ãa]o)\b",
    re.IGNORECASE,
)
_RE_CLOSING_DATE_PT = re.compile(
    r"(?:promulgad[oa]\s+em|"
    r"(?:ipor[aã]\s+do\s+oeste|gabinete\s+do\s+prefeito|pa[çc]o\s+municipal|"
    r"sala\s+das\s+sess[õo]es|"
    r"c[âa]mara(?:\s+municipal)?\s+de\s+vereadores)[^\n]{0,60}?)"
    r"\b(\d{1,2})\s*(?:º|°)?\s+de\s+"
    r"(janeiro|fevereiro|mar[çc]o|abril|maio|junho|julho|agosto|"
    r"setembro|outubro|novembro|dezembro)\s+de\s+(\d{4})\b",
    re.IGNORECASE,
)


def _match_pt_date(m: re.Match[str]) -> str:
    day = int(m.group(1))
    month = _MONTHS_PT.get(normalize_ascii(m.group(2)).lower())
    year = int(m.group(3))
    if month is None:
        return ""
    try:
        return datetime.date(year, month, day).isoformat()
    except ValueError:
        return ""


def _extract_pt_date_from_text(text: str, *, max_chars: int = 1200) -> str:
    """Extract enactment/promulgation date from norm epígrafe or closing dateline.

    Never reads dates inside article bodies (e.g. leave periods in Art. 1º) or
    cited older norms inside ementas (e.g. "Altera a Resolução nº 005, de ...").
    """
    head = text[:max_chars]
    art_m = _RE_FIRST_ARTICLE.search(head)
    preamble = head[: art_m.start()] if art_m else head

    # 1. Epígrafe lines (first 4 non-empty lines before the ementa/articles).
    non_empty = [ln.strip() for ln in preamble.splitlines() if ln.strip()]
    for line in non_empty[:4]:
        if _RE_EPIGRAFE_START.match(line):
            m = _RE_TEXT_DATE_PT.search(line)
            if m:
                prefix = line[: m.start()].lower()
                if not re.search(
                    r"\b(?:altera|revoga|regulamenta|disp[õo]e|institui|"
                    r"acrescenta|modifica)\b",
                    prefix,
                ):
                    iso = _match_pt_date(m)
                    if iso:
                        return iso

    # 2. Closing dateline ("Iporã do Oeste - SC, DD de <mês> de YYYY",
    #    "Sala das Sessões, em DD de <mês> de YYYY", or
    #    "Promulgada em DD de <mês> de YYYY"), preferring the last occurrence.
    closing_matches = list(_RE_CLOSING_DATE_PT.finditer(text))
    for m in reversed(closing_matches):
        iso = _match_pt_date(m)
        if iso:
            return iso

    # 3. Fallback: date in preamble before Art. 1º when not citing another norm.
    if preamble:
        m = _RE_TEXT_DATE_PT.search(preamble)
        if m:
            before = preamble[max(0, m.start() - 60) : m.start()]
            if not _RE_EMENTA_REF_VERB.search(before):
                return _match_pt_date(m)
    return ""


def allowed_dom_sc_hosts(cfg: DomScConfig) -> frozenset[str]:
    """Return the normalized HTTPS hostnames authorized for a DomScConfig."""
    origins: list[str] = [cfg.base_url, cfg.detail_base_url]
    if cfg.camara_resolucoes is not None:
        origins.append(cfg.camara_resolucoes.base_url)
        origins.extend(cfg.camara_resolucoes.attachment_origins)
    hosts: set[str] = set()
    for origin in origins:
        parsed = urllib.parse.urlsplit(origin)
        if parsed.hostname:
            hosts.add(parsed.hostname.lower())
    return frozenset(hosts)


def _validate_url_origin(url: str, allowed_hosts: frozenset[str] | None) -> str:
    if allowed_hosts is None:
        return url
    parsed = urllib.parse.urlsplit(url)
    host = (parsed.hostname or "").lower()
    if (
        parsed.scheme != "https"
        or not host
        or parsed.username is not None
        or parsed.password is not None
        or host not in allowed_hosts
    ):
        raise ValueError(f"Blocked URL outside allowed HTTPS origins: {url}")
    return url


class _AllowedOriginRedirectHandler(urllib.request.HTTPRedirectHandler):
    """Enforce allowed HTTPS origins on every redirect hop."""

    def __init__(self, allowed_hosts: frozenset[str]) -> None:
        super().__init__()
        self._allowed_hosts = allowed_hosts

    def redirect_request(self, req, fp, code, msg, headers, newurl):
        resolved = urllib.parse.urljoin(req.full_url, newurl)
        _validate_url_origin(resolved, self._allowed_hosts)
        return super().redirect_request(req, fp, code, msg, headers, resolved)


def _http_get_bytes(
    url: str,
    *,
    user_agent: str = DEFAULT_USER_AGENT,
    timeout: int = 30,
    max_bytes: int = DEFAULT_MAX_PDF_BYTES,
    retries: int = 3,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
    allowed_hosts: frozenset[str] | None = None,
) -> bytes:
    _validate_url_origin(url, allowed_hosts)
    open_fn = urlopen
    if allowed_hosts is not None and urlopen is urllib.request.urlopen:
        opener = urllib.request.build_opener(
            _AllowedOriginRedirectHandler(allowed_hosts)
        )
        open_fn = opener.open
    last_exc: Exception | None = None
    for attempt in range(retries):
        req = urllib.request.Request(
            url,
            headers={
                "User-Agent": user_agent,
                "Accept": "*/*",
                "Accept-Encoding": "identity",
            },
        )
        try:
            with open_fn(req, timeout=timeout) as resp:
                if allowed_hosts is not None and hasattr(resp, "geturl"):
                    _validate_url_origin(resp.geturl(), allowed_hosts)
                chunks: list[bytes] = []
                total = 0
                while True:
                    chunk = resp.read(65536)
                    if not chunk:
                        break
                    total += len(chunk)
                    if total > max_bytes:
                        raise ValueError(f"Response exceeded {max_bytes} bytes: {url}")
                    chunks.append(chunk)
                return b"".join(chunks)
        except urllib.error.HTTPError as exc:
            last_exc = exc
            if exc.code not in _RETRYABLE_HTTP_CODES or attempt + 1 >= retries:
                raise
        except (
            urllib.error.URLError,
            TimeoutError,
            http.client.HTTPException,
            OSError,
        ) as exc:
            last_exc = exc
            if attempt + 1 >= retries:
                raise
        time.sleep(0.5 * (2**attempt))
    assert last_exc is not None
    raise last_exc


def _decode_html_bytes(raw: bytes) -> str:
    if raw.startswith(b"\xff\xfe") or raw.startswith(b"\xfe\xff"):
        return raw.decode("utf-16", errors="replace")
    if raw.startswith(b"\xef\xbb\xbf"):
        return raw.decode("utf-8-sig", errors="replace")
    try:
        return raw.decode("utf-8")
    except UnicodeDecodeError:
        return raw.decode("cp1252", errors="replace")


def _is_bot_challenge_html(html: str) -> bool:
    head = html[:4096].lower()
    return "<title>bot verification</title>" in head or "lsrecaptcha-form" in head


def _curl_get_bytes(
    url: str,
    *,
    timeout: int = 30,
    max_bytes: int = DEFAULT_MAX_PDF_BYTES,
    allowed_hosts: frozenset[str] | None = None,
) -> bytes | None:
    _validate_url_origin(url, allowed_hosts)
    curl_bin = shutil.which("curl")
    if not curl_bin:
        return None
    proc: subprocess.Popen[bytes] | None = None
    try:
        proc = subprocess.Popen(
            [
                curl_bin,
                "-fsS",
                "--proto",
                "=https",
                "--max-redirs",
                "0",
                "--max-time",
                str(timeout),
                url,
            ],
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
        )
        assert proc.stdout is not None
        chunks: list[bytes] = []
        total = 0
        while True:
            chunk = proc.stdout.read(65536)
            if not chunk:
                break
            total += len(chunk)
            if total > max_bytes:
                proc.kill()
                proc.wait(timeout=5)
                raise ValueError(f"curl response exceeded {max_bytes} bytes: {url}")
            chunks.append(chunk)
        rc = proc.wait(timeout=timeout + 5)
        if rc != 0:
            return None
        return b"".join(chunks)
    except ValueError:
        raise
    except (OSError, subprocess.SubprocessError):
        if proc is not None and proc.poll() is None:
            proc.kill()
            proc.wait(timeout=5)
        return None
    finally:
        if proc is not None and proc.stdout is not None:
            proc.stdout.close()


def _http_get_html(
    url: str,
    *,
    user_agent: str = DEFAULT_USER_AGENT,
    timeout: int = 30,
    retries: int = 3,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
    allowed_hosts: frozenset[str] | None = None,
) -> str:
    raw = _http_get_bytes(
        url,
        user_agent=user_agent,
        timeout=timeout,
        retries=retries,
        urlopen=urlopen,
        allowed_hosts=allowed_hosts,
    )
    html = _decode_html_bytes(raw)
    if urlopen is urllib.request.urlopen and _is_bot_challenge_html(html):
        fallback = _curl_get_bytes(
            url,
            timeout=timeout,
            allowed_hosts=allowed_hosts,
        )
        if fallback:
            candidate = _decode_html_bytes(fallback)
            if not _is_bot_challenge_html(candidate):
                return candidate
    return html


# ---------------------------------------------------------------------------
# Pure-Python stdlib multi-format attachment sniffing & text extraction
# ---------------------------------------------------------------------------


def sniff_attachment_format(data: bytes) -> str:
    """Detect real document format from magic bytes without trusting file extensions."""
    if not data:
        return "empty"
    head = data[:1024]
    if b"%PDF-" in head:
        return "pdf"
    if data.startswith(_OLE2_MAGIC):
        return "ole2_doc"
    if data.startswith(_ZIP_MAGIC):
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as zf:
                names = set(zf.namelist())
        except zipfile.BadZipFile:
            return "zip_corrupt"
        if "word/document.xml" in names:
            return "docx"
        if "content.xml" in names:
            return "odt"
        return "zip_unknown"
    stripped = data.lstrip()
    if stripped.startswith(b"{\\rtf"):
        return "rtf"
    if data.startswith((b"\xff\xfe", b"\xfe\xff")):
        sample = data[:4096].decode("utf-16", errors="ignore").lstrip().lower()
        if any(
            tok in sample[:512]
            for tok in ("<html", "<!doctype", "<body", "<head", "<p", "<div", "<meta")
        ):
            return "html"
        return "text"
    sample_ascii = head.lstrip().lower()
    if sample_ascii.startswith((b"<!doctype", b"<html", b"<head", b"<body", b"<meta")):
        return "html"
    if b"<html" in sample_ascii or b"<body" in sample_ascii:
        return "html"
    if b"\x00" not in data[:4096]:
        return "text"
    return "unknown"


class _HtmlToTextParser(HTMLParser):
    _BLOCK_TAGS = frozenset(
        {
            "p",
            "div",
            "br",
            "li",
            "tr",
            "h1",
            "h2",
            "h3",
            "h4",
            "h5",
            "h6",
            "blockquote",
            "hr",
            "table",
            "section",
            "article",
        }
    )
    _SKIP_TAGS = frozenset({"script", "style", "head", "title", "noscript", "svg"})

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self._chunks: list[str] = []
        self._skip_depth = 0

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        t = tag.lower()
        if t in self._SKIP_TAGS:
            self._skip_depth += 1
            return
        if self._skip_depth:
            return
        if t in self._BLOCK_TAGS:
            self._chunks.append("\n")
        elif t in {"td", "th"}:
            self._chunks.append(" ")

    def handle_endtag(self, tag: str) -> None:
        t = tag.lower()
        if t in self._SKIP_TAGS:
            if self._skip_depth > 0:
                self._skip_depth -= 1
            return
        if self._skip_depth:
            return
        if t in self._BLOCK_TAGS:
            self._chunks.append("\n")

    def handle_data(self, data: str) -> None:
        if not self._skip_depth:
            self._chunks.append(data)

    def get_text(self) -> str:
        raw = "".join(self._chunks).replace("\xa0", " ").replace("\r\n", "\n")
        raw = raw.replace("\r", "\n")
        lines = [_RE_WS.sub(" ", line).strip() for line in raw.split("\n")]
        out: list[str] = []
        blank = False
        for line in lines:
            if not line:
                if out and not blank:
                    out.append("")
                blank = True
            else:
                out.append(line)
                blank = False
        return "\n".join(out).strip()


def extract_html_text(data: bytes | str) -> str:
    text = _decode_html_bytes(data) if isinstance(data, bytes) else data
    parser = _HtmlToTextParser()
    parser.feed(text)
    parser.close()
    return parser.get_text()


def _read_zip_member_bounded(
    zf: zipfile.ZipFile,
    member: str,
    *,
    max_bytes: int = MAX_XML_UNCOMPRESSED_BYTES,
) -> bytes:
    """Read a ZIP member with a hard cap on decompressed bytes."""
    info = zf.getinfo(member)
    if info.file_size > max_bytes:
        raise ValueError(
            f"ZIP member {member!r} declared size {info.file_size} exceeds {max_bytes} bytes"
        )
    chunks: list[bytes] = []
    total = 0
    with zf.open(info, "r") as fh:
        while True:
            chunk = fh.read(65536)
            if not chunk:
                break
            total += len(chunk)
            if total > max_bytes:
                raise ValueError(
                    f"ZIP member {member!r} decompressed size exceeds {max_bytes} bytes"
                )
            chunks.append(chunk)
    return b"".join(chunks)


def extract_docx_text(
    data: bytes, *, max_xml_bytes: int = MAX_XML_UNCOMPRESSED_BYTES
) -> str:
    """Extract readable text from a DOCX zip archive using stdlib zipfile + ElementTree."""
    with zipfile.ZipFile(io.BytesIO(data)) as zf:
        xml_bytes = _read_zip_member_bounded(
            zf, "word/document.xml", max_bytes=max_xml_bytes
        )
    root = ET.fromstring(xml_bytes)
    lines: list[str] = []
    for elem in root.iter():
        tag = elem.tag.rsplit("}", 1)[-1]
        if tag != "p":
            continue
        parts: list[str] = []
        for child in elem.iter():
            ctag = child.tag.rsplit("}", 1)[-1]
            if ctag == "t" and child.text:
                parts.append(child.text)
            elif ctag == "tab":
                parts.append("\t")
            elif ctag in {"br", "cr"}:
                parts.append("\n")
        para = "".join(parts).replace("\xa0", " ")
        for sub in para.split("\n"):
            cleaned = _RE_WS.sub(" ", sub).strip()
            if cleaned:
                lines.append(cleaned)
    return "\n".join(lines).strip()


def extract_odt_text(
    data: bytes, *, max_xml_bytes: int = MAX_XML_UNCOMPRESSED_BYTES
) -> str:
    """Extract readable text from an ODT archive using stdlib zipfile + ElementTree."""
    with zipfile.ZipFile(io.BytesIO(data)) as zf:
        xml_bytes = _read_zip_member_bounded(zf, "content.xml", max_bytes=max_xml_bytes)
    root = ET.fromstring(xml_bytes)
    lines: list[str] = []
    for elem in root.iter():
        tag = elem.tag.rsplit("}", 1)[-1]
        if tag not in {"p", "h"}:
            continue
        text = "".join(elem.itertext()).replace("\xa0", " ")
        cleaned = _RE_WS.sub(" ", text).strip()
        if cleaned:
            lines.append(cleaned)
    return "\n".join(lines).strip()


def _read_ole2_streams(data: bytes) -> dict[str, bytes]:
    """Read named streams from an MS-CFBF (OLE2 Compound File Binary) buffer."""
    if len(data) < 512 or not data.startswith(_OLE2_MAGIC):
        raise ValueError("Not an OLE2 compound file")
    sector_shift = struct.unpack_from("<H", data, 0x1E)[0]
    mini_sector_shift = struct.unpack_from("<H", data, 0x20)[0]
    sector_size = 1 << sector_shift
    mini_sector_size = 1 << mini_sector_shift
    if sector_size not in (512, 4096) or mini_sector_size not in (64,):
        raise ValueError(
            f"Unsupported OLE2 sector sizes: {sector_size}/{mini_sector_size}"
        )

    first_dir_sect = struct.unpack_from("<I", data, 0x30)[0]
    mini_cutoff = struct.unpack_from("<I", data, 0x38)[0]
    first_minifat_sect = struct.unpack_from("<I", data, 0x3C)[0]
    num_minifat_sects = struct.unpack_from("<I", data, 0x40)[0]
    first_difat_sect = struct.unpack_from("<I", data, 0x44)[0]
    num_difat_sects = struct.unpack_from("<I", data, 0x48)[0]

    def _sector_bytes(sid: int) -> bytes:
        offset = (sid + 1) * sector_size
        if offset < 0 or offset >= len(data):
            return b""
        return data[offset : offset + sector_size]

    # Collect FAT sector IDs from header DIFAT + chained DIFAT sectors.
    fat_sect_ids: list[int] = [
        sid
        for sid in struct.unpack_from("<109I", data, 0x4C)
        if sid not in (_FREESECT, _ENDOFCHAIN, _FATSECT, _DIFSECT)
    ]
    difat_sid = first_difat_sect
    difat_seen: set[int] = set()
    entries_per_sect = sector_size // 4
    for _ in range(num_difat_sects):
        if difat_sid in (_FREESECT, _ENDOFCHAIN) or difat_sid in difat_seen:
            break
        difat_seen.add(difat_sid)
        buf = _sector_bytes(difat_sid)
        if len(buf) < sector_size:
            break
        vals = struct.unpack_from(f"<{entries_per_sect}I", buf, 0)
        for sid in vals[:-1]:
            if sid not in (_FREESECT, _ENDOFCHAIN, _FATSECT, _DIFSECT):
                fat_sect_ids.append(sid)
        difat_sid = vals[-1]

    fat: list[int] = []
    for fsid in fat_sect_ids:
        buf = _sector_bytes(fsid)
        if len(buf) == sector_size:
            fat.extend(struct.unpack_from(f"<{entries_per_sect}I", buf, 0))

    def _read_fat_chain(start_sid: int, max_len: int | None = None) -> bytes:
        chunks: list[bytes] = []
        sid = start_sid
        seen: set[int] = set()
        total = 0
        while sid not in (_FREESECT, _ENDOFCHAIN, _FATSECT, _DIFSECT):
            if sid in seen or sid >= len(fat):
                break
            seen.add(sid)
            chunk = _sector_bytes(sid)
            if not chunk:
                break
            chunks.append(chunk)
            total += len(chunk)
            if max_len is not None and total >= max_len:
                break
            sid = fat[sid]
        joined = b"".join(chunks)
        return joined[:max_len] if max_len is not None else joined

    dir_bytes = _read_fat_chain(first_dir_sect)
    entries: list[tuple[str, int, int, int]] = []
    for off in range(0, len(dir_bytes) - 127, 128):
        name_len = struct.unpack_from("<H", dir_bytes, off + 64)[0]
        obj_type = dir_bytes[off + 66]
        start_sid = struct.unpack_from("<I", dir_bytes, off + 116)[0]
        size_lo = struct.unpack_from("<I", dir_bytes, off + 120)[0]
        size_hi = struct.unpack_from("<I", dir_bytes, off + 124)[0]
        stream_size = size_lo if sector_size == 512 else (size_lo | (size_hi << 32))
        if obj_type == 0 or name_len < 2 or name_len > 64:
            continue
        name = dir_bytes[off : off + name_len - 2].decode("utf-16-le", errors="ignore")
        entries.append((name, obj_type, start_sid, stream_size))

    mini_stream = b""
    minifat: list[int] = []
    for _name, obj_type, start_sid, stream_size in entries:
        if obj_type == 5:  # Root Entry
            mini_stream = _read_fat_chain(start_sid, stream_size)
            break
    if num_minifat_sects > 0 and first_minifat_sect not in (_FREESECT, _ENDOFCHAIN):
        mf_bytes = _read_fat_chain(first_minifat_sect, num_minifat_sects * sector_size)
        n_vals = len(mf_bytes) // 4
        minifat = list(struct.unpack_from(f"<{n_vals}I", mf_bytes, 0))

    def _read_mini_chain(start_sid: int, size: int) -> bytes:
        chunks: list[bytes] = []
        sid = start_sid
        seen: set[int] = set()
        total = 0
        while sid not in (_FREESECT, _ENDOFCHAIN, _FATSECT, _DIFSECT):
            if sid in seen or sid >= len(minifat):
                break
            seen.add(sid)
            off = sid * mini_sector_size
            if off >= len(mini_stream):
                break
            chunks.append(mini_stream[off : off + mini_sector_size])
            total += mini_sector_size
            if total >= size:
                break
            sid = minifat[sid]
        return b"".join(chunks)[:size]

    streams: dict[str, bytes] = {}
    for name, obj_type, start_sid, stream_size in entries:
        if obj_type != 2:  # Stream object
            continue
        if stream_size < mini_cutoff and mini_stream and minifat:
            streams[name] = _read_mini_chain(start_sid, stream_size)
        else:
            streams[name] = _read_fat_chain(start_sid, stream_size)
    return streams


def _clean_word_text(raw: str) -> str:
    """Strip Word binary field codes (\x13..\x14..\x15) and normalize line/table breaks."""
    out: list[str] = []
    field_stack: list[bool] = []  # True once \x14 (display result) has been seen
    for ch in raw:
        code = ord(ch)
        if code == 0x13:  # Field begin
            field_stack.append(False)
            continue
        if code == 0x14:  # Field separator -> display text starts
            if field_stack:
                field_stack[-1] = True
            continue
        if code == 0x15:  # Field end
            if field_stack:
                field_stack.pop()
            continue
        if field_stack and not field_stack[-1]:
            continue
        if ch in ("\r", "\x0b", "\x0c"):
            out.append("\n")
        elif ch == "\x07":
            out.append("\t")
        elif ch == "\xa0":
            out.append(" ")
        elif ch == "\t" or code >= 0x20:
            out.append(ch)
    cleaned = "".join(out)
    lines: list[str] = []
    for line in cleaned.split("\n"):
        # Replace runs of tabs inside Word tables with single spaces/separators.
        norm = _RE_WS.sub(" ", line.replace("\t", " ")).strip()
        if norm:
            lines.append(norm)
    return "\n".join(lines).strip()


def extract_ole2_doc_text(data: bytes) -> str:
    """Extract main document text from an MS-DOC (Word 97-2003 / Word 6) OLE2 file."""
    streams = _read_ole2_streams(data)
    word_doc = streams.get("WordDocument")
    if not word_doc or len(word_doc) < 0x1AA:
        raise ValueError("OLE2 container has no WordDocument stream")

    w_ident = struct.unpack_from("<H", word_doc, 0x00)[0]
    flags = struct.unpack_from("<H", word_doc, 0x0A)[0]
    if flags & 0x0100:
        raise ValueError("Encrypted MS-DOC file is not supported")

    # Word 6.0 / 95 (0xA5DC) fallback: plain CP1252 text between fcMin and fcMac.
    if w_ident == 0xA5DC:
        fc_min = struct.unpack_from("<I", word_doc, 0x18)[0]
        fc_mac = struct.unpack_from("<I", word_doc, 0x1C)[0]
        if fc_min < fc_mac <= len(word_doc):
            return _clean_word_text(
                word_doc[fc_min:fc_mac].decode("cp1252", errors="replace")
            )
        raise ValueError("Invalid Word 6/95 text bounds")

    table_name = "1Table" if (flags & 0x0200) else "0Table"
    table_stream = streams.get(table_name)
    if not table_stream:
        raise ValueError(f"Missing {table_name} stream in MS-DOC")

    ccp_text = struct.unpack_from("<I", word_doc, 0x004C)[0]
    fc_clx = struct.unpack_from("<I", word_doc, 0x01A2)[0]
    lcb_clx = struct.unpack_from("<I", word_doc, 0x01A6)[0]
    if fc_clx + lcb_clx > len(table_stream) or lcb_clx == 0:
        raise ValueError("Invalid MS-DOC Clx table bounds")

    clx = table_stream[fc_clx : fc_clx + lcb_clx]
    pos = 0
    while pos < len(clx) and clx[pos] == 0x01:
        if pos + 3 > len(clx):
            raise ValueError("Truncated Prc in MS-DOC Clx")
        cb_grpprl = struct.unpack_from("<H", clx, pos + 1)[0]
        pos += 3 + cb_grpprl

    if pos + 5 > len(clx) or clx[pos] != 0x02:
        raise ValueError("Missing Pcdt marker in MS-DOC Clx")
    lcb_pcdt = struct.unpack_from("<I", clx, pos + 1)[0]
    plcpcd = clx[pos + 5 : pos + 5 + lcb_pcdt]
    if len(plcpcd) < 16 or (len(plcpcd) - 4) % 12 != 0:
        raise ValueError("Malformed PlcPcd piece table in MS-DOC")

    n_pieces = (len(plcpcd) - 4) // 12
    cps = struct.unpack_from(f"<{n_pieces + 1}I", plcpcd, 0)
    pcd_base = 4 * (n_pieces + 1)

    pieces: list[str] = []
    for i in range(n_pieces):
        cp_start, cp_end = cps[i], cps[i + 1]
        if ccp_text > 0 and cp_start >= ccp_text:
            break
        if ccp_text > 0 and cp_end > ccp_text:
            cp_end = ccp_text
        char_count = cp_end - cp_start
        if char_count <= 0:
            continue
        fc_raw = struct.unpack_from("<I", plcpcd, pcd_base + i * 8 + 2)[0]
        if fc_raw & 0x40000000:
            byte_off = (fc_raw & ~0x40000000) >> 1
            raw_bytes = word_doc[byte_off : byte_off + char_count]
            pieces.append(raw_bytes.decode("cp1252", errors="replace"))
        else:
            byte_off = fc_raw
            raw_bytes = word_doc[byte_off : byte_off + char_count * 2]
            pieces.append(raw_bytes.decode("utf-16-le", errors="replace"))

    return _clean_word_text("".join(pieces))


_RTF_SKIP_DESTS = frozenset(
    {
        "fonttbl",
        "colortbl",
        "stylesheet",
        "info",
        "pict",
        "object",
        "header",
        "footer",
        "headerl",
        "headerr",
        "headerf",
        "footerl",
        "footerr",
        "footerf",
        "listtable",
        "listoverridetable",
        "revtbl",
        "rsidtbl",
        "generator",
        "themedata",
        "colorschememapping",
        "latentstyles",
        "datastore",
    }
)


def extract_rtf_text(data: bytes) -> str:
    """Extract readable text from an RTF document using stdlib parsing."""
    src = data.decode("latin-1", errors="ignore")
    out: list[str] = []
    stack: list[tuple[int, bool]] = []
    uc_skip = 1
    skip_group = False
    i = 0
    n = len(src)
    while i < n:
        ch = src[i]
        if ch == "{":
            stack.append((uc_skip, skip_group))
            i += 1
            continue
        if ch == "}":
            if stack:
                uc_skip, skip_group = stack.pop()
            i += 1
            continue
        if ch == "\\":
            i += 1
            if i >= n:
                break
            nxt = src[i]
            if nxt in ("\\", "{", "}"):
                if not skip_group:
                    out.append(nxt)
                i += 1
            elif nxt == "~":
                if not skip_group:
                    out.append(" ")
                i += 1
            elif nxt == "*":
                skip_group = True
                i += 1
            elif nxt == "'":
                hex_part = src[i + 1 : i + 3]
                if len(hex_part) == 2 and all(
                    c in "0123456789abcdefABCDEF" for c in hex_part
                ):
                    if not skip_group:
                        out.append(
                            bytes([int(hex_part, 16)]).decode(
                                "cp1252", errors="replace"
                            )
                        )
                    i += 3
                else:
                    i += 1
            elif nxt in ("\r", "\n"):
                if not skip_group:
                    out.append("\n")
                i += 1
            elif nxt.isalpha():
                j = i
                while j < n and src[j].isalpha():
                    j += 1
                word = src[i:j]
                k = j
                if k < n and src[k] == "-":
                    k += 1
                while k < n and src[k].isdigit():
                    k += 1
                param = src[j:k]
                if k < n and src[k] == " ":
                    k += 1
                i = k
                if word in _RTF_SKIP_DESTS:
                    skip_group = True
                elif word == "uc" and param:
                    uc_skip = max(0, int(param))
                elif word == "u" and param:
                    code = int(param)
                    if code < 0:
                        code += 65536
                    if not skip_group:
                        out.append(chr(code))
                    # Skip replacement characters following \uN
                    skipped = 0
                    while skipped < uc_skip and i < n:
                        if src[i] == "\\" and i + 1 < n and src[i + 1] == "'":
                            i += 4
                        else:
                            i += 1
                        skipped += 1
                elif not skip_group:
                    if word in ("par", "line", "row"):
                        out.append("\n")
                    elif word in ("tab", "cell"):
                        out.append(" ")
            else:
                i += 1
            continue
        if not skip_group and ch not in ("\r", "\n"):
            out.append(ch)
        i += 1
    lines = [_RE_WS.sub(" ", line).strip() for line in "".join(out).split("\n")]
    return "\n".join(line for line in lines if line).strip()


_RE_WIDE_LAYOUT_SPACES = re.compile(r"[ \t]{80,}")
_RE_EXCESS_HORIZONTAL_SPACES = re.compile(r"[ \t]{8,}")
_RE_EXCESS_BLANK_LINES = re.compile(r"\n{4,}")


def compact_layout_whitespace(text: str) -> tuple[str, bool]:
    """Collapse pathological pdftotext -layout padding from wide CAD/GIS map pages."""
    if not _RE_WIDE_LAYOUT_SPACES.search(text):
        return text, False
    compacted = "\n".join(line.rstrip(" \t") for line in text.splitlines())
    compacted = _RE_EXCESS_HORIZONTAL_SPACES.sub("   ", compacted)
    compacted = _RE_EXCESS_BLANK_LINES.sub("\n\n\n", compacted)
    return compacted, compacted != text


def extract_attachment_text(
    path: Path,
    *,
    ocr: bool = True,
    ocr_max_pages: int = 30,
    ocr_dpi: int = 220,
    ocr_psm: int = DEFAULT_OCR_PSM,
    ocr_engine: str = "auto",
    ocr_grayscale: bool = False,
    allow_eng_fallback: bool = False,
) -> tuple[str | None, str, ExtractionProvenance]:
    """Sniff magic bytes of a downloaded attachment and extract text without mutating it."""
    raw = path.read_bytes()
    fmt = sniff_attachment_format(raw)
    sha256 = hashlib.sha256(raw).hexdigest()

    if fmt == "pdf":
        res = extract_pdf_text_with_provenance(
            path,
            ocr=ocr,
            ocr_max_pages=ocr_max_pages,
            ocr_dpi=ocr_dpi,
            ocr_psm=ocr_psm,
            ocr_engine=ocr_engine,
            ocr_grayscale=ocr_grayscale,
            allow_eng_fallback=allow_eng_fallback,
        )
        pdf_text = res.text
        prov = res.provenance
        if pdf_text:
            compacted, changed = compact_layout_whitespace(pdf_text)
            if changed:
                pdf_text = compacted
                prov.text_sha256 = hashlib.sha256(pdf_text.encode("utf-8")).hexdigest()
                if "layout_whitespace_compacted" not in prov.warnings:
                    prov.warnings.append("layout_whitespace_compacted")
        return pdf_text, res.method, prov

    text: str | None = None
    if fmt == "docx":
        text = extract_docx_text(raw)
    elif fmt == "odt":
        text = extract_odt_text(raw)
    elif fmt == "ole2_doc":
        text = extract_ole2_doc_text(raw)
    elif fmt == "rtf":
        text = extract_rtf_text(raw)
    elif fmt == "html":
        text = extract_html_text(raw)
    elif fmt == "text":
        text = _decode_html_bytes(raw).strip()
    else:
        raise ValueError(f"Unsupported attachment format: {fmt} ({path.name})")

    method = f"dom_sc_{fmt}"
    prov = ExtractionProvenance(
        source_pdf_sha256=sha256,
        method=method,
        engine=f"stdlib_{fmt}",
        engine_version=None,
        settings={
            "sniffed_format": fmt,
            "original_ext": path.suffix.lower(),
        },
        text_sha256=(
            hashlib.sha256(text.encode("utf-8")).hexdigest() if text else None
        ),
    )
    return (text if text else None), method, prov


# ---------------------------------------------------------------------------
# DOM/SC grid and act detail parsers
# ---------------------------------------------------------------------------


def _extract_dom_grid_field(cell_html: str, label: str) -> str:
    pattern = re.compile(
        rf"<b>(?:\s|&nbsp;)*{re.escape(label)}:?\s*</b>\s*(.*?)(?:<br\s*/?>|</td>|$)",
        re.IGNORECASE | re.DOTALL,
    )
    m = pattern.search(cell_html)
    if not m:
        return ""
    val = _clean_html_inline(m.group(1))
    if normalize_ascii(val).lower() in {"nao informada", "nao informado", "-"}:
        return ""
    return val


def parse_dom_sc_grid_page(html: str) -> tuple[list[DomScGridRow], int]:
    """Parse one page of DOM/SC `munView` grid HTML -> (rows, total_pages)."""
    if "Nenhum resultado encontrado" in html:
        return [], 0

    page_nums = [int(m.group(1)) for m in _RE_PAGER_PAGE.finditer(html)]
    total_pages = max(page_nums) if page_nums else 1

    grid_start = html.find('id="leis-municipio"')
    if grid_start == -1:
        return [], 0
    tbody_start = html.find("<tbody>", grid_start)
    tbody_end = html.find("</tbody>", tbody_start) if tbody_start != -1 else -1
    if tbody_start == -1 or tbody_end == -1:
        return [], 0

    tbody = html[tbody_start:tbody_end]
    rows: list[DomScGridRow] = []
    for tr_m in re.finditer(r"<tr\b[^>]*>(.*?)</tr>", tbody, re.IGNORECASE | re.DOTALL):
        tds = re.findall(
            r"<td\b[^>]*>(.*?)</td>", tr_m.group(1), re.IGNORECASE | re.DOTALL
        )
        if len(tds) < 4:
            continue
        link_m = _RE_ATO_LINK.search(tds[3])
        if not link_m:
            continue
        dom_id = int(link_m.group(1))
        titulo = _clean_html_inline(link_m.group(2))
        publicado_em = _dmy_to_iso(tds[0])
        ano_text = _clean_html_inline(tds[1])
        ano = int(ano_text) if ano_text.isdigit() else None
        numero = _normalize_number(_clean_html_inline(tds[2]))
        rows.append(
            DomScGridRow(
                dom_id=dom_id,
                titulo=titulo,
                publicado_em=publicado_em,
                ano=ano,
                numero=numero,
                publicador=_extract_dom_grid_field(tds[3], "Publicador"),
                subcategoria=_extract_dom_grid_field(tds[3], "Subcategoria"),
                status=_extract_dom_grid_field(tds[3], "Status"),
                data_sancao=_dmy_to_iso(
                    _extract_dom_grid_field(tds[3], "Data da Sanção")
                ),
                data_vigencia=_dmy_to_iso(
                    _extract_dom_grid_field(tds[3], "Data do Início da Vigência")
                ),
                epigrafe=_extract_dom_grid_field(tds[3], "Epígrafe"),
                ementa=_extract_dom_grid_field(tds[3], "Ementa"),
            )
        )
    return rows, total_pages


def parse_dom_sc_act_detail(html: str, dom_id: int) -> DomScDetail:
    """Parse one DOM/SC `/atos/{id}` detail page."""
    heading_m = _RE_MEDIA_HEADING.search(html)
    titulo = _clean_html_inline(heading_m.group(1)) if heading_m else ""

    fields: dict[str, str] = {}
    for fm in _RE_FIELD_PAIR.finditer(html):
        key = normalize_ascii(_clean_html_inline(fm.group(1))).lower()
        val = _clean_html_inline(fm.group(2))
        if normalize_ascii(val).lower() in {"nao informada", "nao informado", "—", "-"}:
            val = ""
        if key and key not in fields:
            fields[key] = val

    # Prefer original attachment button (`new-ato-btn-outline`), avoiding `_extrato.pdf`.
    outline_urls: list[str] = []
    other_urls: list[str] = []
    extrato_urls: list[str] = []
    for lm in _RE_ARQUIVOSBD_LINK.finditer(html):
        url = html_lib.unescape(lm.group(1)).strip()
        attrs = lm.group(2)
        if "_extrato.pdf" in url.lower():
            extrato_urls.append(url)
        elif "new-ato-btn-outline" in attrs:
            outline_urls.append(url)
        else:
            other_urls.append(url)
    url_anexo = (
        outline_urls[0]
        if outline_urls
        else (
            other_urls[0] if other_urls else (extrato_urls[0] if extrato_urls else None)
        )
    )

    ed_m = _RE_SIGNED_EDITION_LINK.search(html)
    url_edicao = html_lib.unescape(ed_m.group(1)).strip() if ed_m else None

    ano_raw = fields.get("ano", "")
    ano = int(ano_raw) if ano_raw.isdigit() else None
    numero = _normalize_number(fields.get("numero", ""))
    data_sancao = _dmy_to_iso(
        fields.get("data de sancao") or fields.get("data da sancao") or ""
    )
    data_vigencia = _dmy_to_iso(fields.get("data do inicio da vigencia") or "")
    publicado_em = _dmy_to_iso(fields.get("publicado em") or "")

    return DomScDetail(
        dom_id=dom_id,
        titulo=titulo,
        categoria=fields.get("categoria", ""),
        subcategoria=fields.get("subcategoria", ""),
        numero=numero,
        ano=ano,
        publicado_em=publicado_em,
        data_sancao=data_sancao,
        data_vigencia=data_vigencia,
        status=fields.get("status", ""),
        epigrafe=fields.get("epigrafe", ""),
        ementa=fields.get("ementa", ""),
        url_anexo=url_anexo,
        url_edicao=url_edicao,
    )


def classify_dom_sc_act(
    *,
    categoria: str,
    subcategoria: str,
    titulo: str,
    epigrafe: str,
) -> tuple[int, str, str] | None:
    """Classify a DOM/SC act into (tipo_id, tipo_sigla, tipo_descricao)."""
    sub = normalize_ascii(subcategoria).lower()
    cat = normalize_ascii(categoria).lower()
    head = normalize_ascii(f"{titulo} {epigrafe}").lower().strip()

    if "emenda" in sub and "organica" in sub:
        return (5, "ELO", "Emenda à Lei Orgânica")
    if "lei organica" in sub:
        return (4, "LOM", "Lei Orgânica")
    if "lei complementar" in sub:
        return (2, "LC", "Lei Complementar")
    if "lei ordinaria" in sub:
        return (1, "LO", "Lei Ordinária")
    if "decreto legislativo" in sub:
        return (7, "DL", "Decreto Legislativo")

    # Fallback on title/epígrafe (covers Decretos where Subcategoria is blank and
    # occasional misfiled rows such as a Lei filed under Subcategoria='Anexos').
    if head.startswith("emenda") and "lei organica" in head:
        return (5, "ELO", "Emenda à Lei Orgânica")
    if head.startswith("lei organica"):
        return (4, "LOM", "Lei Orgânica")
    if head.startswith("lei complementar"):
        return (2, "LC", "Lei Complementar")
    if re.match(r"^lei(?:\s+municipal|\s+ordinaria)?\s+n", head):
        return (1, "LO", "Lei Ordinária")
    if head.startswith("decreto legislativo"):
        return (7, "DL", "Decreto Legislativo")
    if head.startswith("decreto"):
        return (3, "DEC", "Decreto")
    if cat == "decretos" and not head.startswith("anexo"):
        return (3, "DEC", "Decreto")
    if cat == "leis" and not head.startswith("anexo"):
        return (1, "LO", "Lei Ordinária")
    return None


# ---------------------------------------------------------------------------
# Câmara Municipal Resoluções Legislativas (CloudSoft/CIGA) parsers
# ---------------------------------------------------------------------------


def _iter_divs_by_class(html: str, class_name: str) -> list[tuple[int, str]]:
    """Return ``(end_index, inner_html)`` for every balanced ``<div class="...class_name...">``."""
    pattern = re.compile(
        rf'<div\s+[^>]*class="[^"]*\b{re.escape(class_name)}\b[^"]*"[^>]*>',
        re.IGNORECASE,
    )
    results: list[tuple[int, str]] = []
    search_from = 0
    while True:
        marker = pattern.search(html, search_from)
        if not marker:
            break
        start = marker.end()
        depth = 1
        end_pos = start
        inner = ""
        for tag_m in re.finditer(r"<(/?)div\b[^>]*>", html[start:], re.IGNORECASE):
            if tag_m.group(1) == "/":
                depth -= 1
                if depth == 0:
                    inner = html[start : start + tag_m.start()]
                    end_pos = start + tag_m.end()
                    break
            else:
                depth += 1
            end_pos = start + tag_m.end()
        else:
            inner = html[start:end_pos]
        results.append((end_pos, inner))
        search_from = max(end_pos, marker.end())
    return results


def _extract_div_by_class(html: str, class_name: str) -> str:
    matches = _iter_divs_by_class(html, class_name)
    return matches[0][1] if matches else ""


def parse_camara_resolucoes_list(
    html: str, *, year: int, base_url: str
) -> tuple[list[CamaraListItem], int]:
    """Parse one Câmara Resoluções Legislativas listing page -> (items, total_pages)."""
    total_m = _RE_CAMARA_TOTAL.search(html)
    total_count = int(total_m.group(1)) if total_m else 0
    total_pages = max(1, math.ceil(total_count / 15)) if total_count > 0 else 1

    items: list[CamaraListItem] = []
    seen_ids: set[int] = set()
    for end_pos, title_block in _iter_divs_by_class(html, "pbw_linhatitulo-3"):
        link_m = _RE_CAMARA_LINK.search(title_block)
        if not link_m:
            continue
        href = html_lib.unescape(link_m.group(1)).strip()
        camara_id = int(link_m.group(2))
        if camara_id in seen_ids:
            continue
        seen_ids.add(camara_id)
        titulo = _clean_html_inline(link_m.group(3))
        full_url = urllib.parse.urljoin(base_url.rstrip("/") + "/", href)
        data_pub = _dmy_to_iso(title_block)
        body_block = ""
        tail = html[end_pos : end_pos + 4096]
        if re.match(
            r'\s*<div\s+[^>]*class="[^"]*\bpbw_materia_conteudo\b', tail, re.IGNORECASE
        ):
            body_block = _extract_div_by_class(tail, "pbw_materia_conteudo")
        ementa = _clean_html_inline(body_block)
        if re.match(r"^Autoria\s*:", ementa, re.IGNORECASE):
            ementa = ""
        items.append(
            CamaraListItem(
                camara_id=camara_id,
                year=year,
                titulo=titulo,
                url_norma=full_url,
                data_publicacao=data_pub,
                ementa=ementa,
            )
        )
    if not items and total_count == 0:
        return [], 0
    return items, total_pages


def _is_substantive_norm_html_text(text: str) -> bool:
    if len(text) < 180:
        return False
    norm = normalize_ascii(text).lower()
    has_article = bool(re.search(r"\bart(?:\.|igo)\s*1", norm))
    has_enact = any(
        tok in norm
        for tok in (
            "resolve:",
            "decreta:",
            "fica ",
            "art. 1",
            "artigo 1",
            "camara municipal",
        )
    )
    return has_article or (has_enact and len(text) >= 350)


def parse_camara_resolution_detail(
    html: str, *, camara_id: int, base_url: str
) -> CamaraDetail:
    """Parse one Câmara Resolução detail page for inline HTML text and/or attachments."""
    body_html = _extract_div_by_class(html, "pbw_exibir_materia")
    html_text = extract_html_text(body_html) if body_html else ""

    anexo_html = _extract_div_by_class(html, "box_conteudo_aviso")
    attachments: list[tuple[str, str]] = []
    for am in _RE_CAMARA_ANEXO.finditer(anexo_html):
        href = urllib.parse.urljoin(
            base_url.rstrip("/") + "/", html_lib.unescape(am.group(1)).strip()
        )
        label = _clean_html_inline(am.group(2))
        if href and all(href != existing[0] for existing in attachments):
            attachments.append((href, label))

    primary_url: str | None = None
    if attachments:
        # Prefer the main resolution file over standalone "Anexo ..." files.
        non_anexo = [
            url
            for url, label in attachments
            if not normalize_ascii(label).lower().startswith("anexo")
            and "anexo" not in urllib.parse.unquote(url).lower().rsplit("/", 1)[-1]
        ]
        primary_url = non_anexo[0] if non_anexo else attachments[0][0]

    use_html = _is_substantive_norm_html_text(html_text)
    return CamaraDetail(
        camara_id=camara_id,
        html_text=html_text,
        attachments=tuple(attachments),
        primary_attachment_url=primary_url,
        use_html_text=use_html,
    )


# ---------------------------------------------------------------------------
# Catalog fetching + detail caching
# ---------------------------------------------------------------------------


def _load_json_dict(path: Path | None) -> dict[str, Any]:
    if path is None or not path.is_file():
        return {}
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return {}
    return data if isinstance(data, dict) else {}


def _save_json_atomic(path: Path, data: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp_name = tempfile.mkstemp(prefix=f".{path.name}.", dir=path.parent)
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as fh:
            json.dump(data, fh, ensure_ascii=False, indent=2)
        os.replace(tmp_name, path)
    except Exception:
        if os.path.exists(tmp_name):
            os.unlink(tmp_name)
        raise


def _detail_to_dict(d: DomScDetail) -> dict[str, Any]:
    return {
        "dom_id": d.dom_id,
        "titulo": d.titulo,
        "categoria": d.categoria,
        "subcategoria": d.subcategoria,
        "numero": d.numero,
        "ano": d.ano,
        "publicado_em": d.publicado_em,
        "data_sancao": d.data_sancao,
        "data_vigencia": d.data_vigencia,
        "status": d.status,
        "epigrafe": d.epigrafe,
        "ementa": d.ementa,
        "url_anexo": d.url_anexo,
        "url_edicao": d.url_edicao,
    }


def _detail_from_dict(raw: dict[str, Any]) -> DomScDetail:
    return DomScDetail(
        dom_id=int(raw["dom_id"]),
        titulo=str(raw.get("titulo") or ""),
        categoria=str(raw.get("categoria") or ""),
        subcategoria=str(raw.get("subcategoria") or ""),
        numero=str(raw.get("numero") or ""),
        ano=int(raw["ano"]) if raw.get("ano") is not None else None,
        publicado_em=str(raw.get("publicado_em") or ""),
        data_sancao=str(raw.get("data_sancao") or ""),
        data_vigencia=str(raw.get("data_vigencia") or ""),
        status=str(raw.get("status") or ""),
        epigrafe=str(raw.get("epigrafe") or ""),
        ementa=str(raw.get("ementa") or ""),
        url_anexo=raw.get("url_anexo"),
        url_edicao=raw.get("url_edicao"),
    )


def _camara_detail_to_dict(d: CamaraDetail) -> dict[str, Any]:
    return {
        "camara_id": d.camara_id,
        "html_text": d.html_text,
        "attachments": [list(a) for a in d.attachments],
        "primary_attachment_url": d.primary_attachment_url,
        "use_html_text": d.use_html_text,
    }


def _camara_detail_from_dict(raw: dict[str, Any]) -> CamaraDetail:
    return CamaraDetail(
        camara_id=int(raw["camara_id"]),
        html_text=str(raw.get("html_text") or ""),
        attachments=tuple(
            (str(a[0]), str(a[1])) for a in (raw.get("attachments") or [])
        ),
        primary_attachment_url=raw.get("primary_attachment_url"),
        use_html_text=bool(raw.get("use_html_text")),
    )


def _dom_sc_grid_url(cfg: DomScConfig, year: int, page: int) -> str:
    base = cfg.base_url.rstrip("/")
    return (
        f"{base}/?r=site/munView&id={cfg.municipality_id}"
        f"&AtoNormativoASolrDocument%5Bano%5D={year}"
        f"&AtoNormativoASolrDocument_page={page}"
    )


def _dom_sc_detail_url(cfg: DomScConfig, dom_id: int) -> str:
    return f"{cfg.detail_base_url.rstrip('/')}/atos/{dom_id}"


def _build_dom_sc_norma(
    cfg: DomScConfig,
    grid: DomScGridRow | None,
    detail: DomScDetail,
) -> NormaMeta | None:
    titulo = detail.titulo or (grid.titulo if grid else "")
    epigrafe = detail.epigrafe or (grid.epigrafe if grid else "")
    subcategoria = detail.subcategoria or (grid.subcategoria if grid else "")
    classified = classify_dom_sc_act(
        categoria=detail.categoria,
        subcategoria=subcategoria,
        titulo=titulo,
        epigrafe=epigrafe,
    )
    if classified is None:
        return None
    tipo_id, tipo_sigla, tipo_descricao = classified

    numero = detail.numero or (grid.numero if grid else "")
    ano = detail.ano or (grid.ano if grid else None)
    if not numero or ano is None:
        m = _RE_NORM_NUM.search(f"{titulo} {epigrafe}")
        if m:
            if not numero:
                numero = _normalize_number(m.group(1))
            if ano is None and m.group(2):
                ano = int(m.group(2))
    if tipo_sigla == "LOM" and not numero:
        numero = "1"
    if not numero:
        numero = str(detail.dom_id)

    data_pub = detail.publicado_em or (grid.publicado_em if grid else "") or None
    data_sancao = detail.data_sancao or (grid.data_sancao if grid else "")
    title_date = _extract_pt_date_from_text(f"{titulo} {epigrafe}")
    data_iso = data_sancao or title_date or (data_pub or "")

    if ano is None:
        if data_iso and len(data_iso) >= 4 and data_iso[:4].isdigit():
            ano = int(data_iso[:4])
        else:
            year_m = re.search(r"\b(19\d{2}|20\d{2})\b", f"{titulo} {epigrafe}")
            ano = int(year_m.group(1)) if year_m else 0

    ementa = detail.ementa or (grid.ementa if grid else "") or epigrafe or titulo
    urn = build_urn(
        esfera=cfg.esfera,
        tipo_sigla=tipo_sigla,
        data_iso=data_iso,
        numero=numero,
        estado=cfg.estado,
        municipio=cfg.municipio,
    )
    return NormaMeta(
        urn=urn,
        source_id=detail.dom_id,
        tipo_id=tipo_id,
        tipo_sigla=tipo_sigla,
        tipo_descricao=tipo_descricao,
        numero=numero,
        ano=ano,
        data=data_iso,
        data_publicacao=data_pub,
        ementa=ementa,
        url_norma=_dom_sc_detail_url(cfg, detail.dom_id),
        url_pdf=detail.url_anexo or detail.url_edicao,
    )


def _build_camara_norma(
    cfg: DomScConfig,
    cam_cfg: CamaraResolucoesConfig,
    item: CamaraListItem,
    detail: CamaraDetail,
) -> NormaMeta:
    m = _RE_RES_NUM_ANO.search(item.titulo)
    numero = _normalize_number(m.group(1)) if m else str(item.camara_id)
    ano = int(m.group(2)) if m else item.year
    text_date = _extract_pt_date_from_text(detail.html_text) if detail.html_text else ""
    if text_date and abs(int(text_date[:4]) - ano) > 1:
        text_date = ""
    data_iso = text_date or item.data_publicacao or f"{ano}-01-01"
    data_pub = item.data_publicacao or None
    ementa = item.ementa or item.titulo
    urn = build_urn(
        esfera=cfg.esfera,
        tipo_sigla=cam_cfg.tipo_sigla,
        data_iso=data_iso,
        numero=numero,
        estado=cfg.estado,
        municipio=cfg.municipio,
    )
    return NormaMeta(
        urn=urn,
        source_id=cam_cfg.source_id_offset + item.camara_id,
        tipo_id=cam_cfg.tipo_id,
        tipo_sigla=cam_cfg.tipo_sigla,
        tipo_descricao=cam_cfg.tipo_descricao,
        numero=numero,
        ano=ano,
        data=data_iso,
        data_publicacao=data_pub,
        ementa=ementa,
        url_norma=item.url_norma,
        url_pdf=detail.primary_attachment_url,
    )


def fetch_dom_sc_catalog(
    cfg: DomScConfig,
    *,
    tipo_ids: Iterable[int] | None = None,
    limit: int | None = None,
    cache_dir: Path | None = None,
    workers: int = 8,
    fetch_html: Callable[[str], str] | None = None,
) -> list[NormaMeta]:
    """Fetch DOM/SC acts (2017..2026 + extra_act_ids) and optional Câmara Resoluções."""
    allowed_tipos = set(tipo_ids) if tipo_ids is not None else None
    excluded = set(cfg.exclude_act_ids)
    allowed_hosts = allowed_dom_sc_hosts(cfg)
    fetch_errors: list[str] = []

    def _get(url: str) -> str:
        _validate_url_origin(url, allowed_hosts)
        if fetch_html is not None:
            return fetch_html(url)
        return _http_get_html(
            url,
            user_agent=cfg.user_agent,
            allowed_hosts=allowed_hosts,
        )

    dom_cache_path = cache_dir / "dom_sc_details.json" if cache_dir else None
    cam_cache_path = cache_dir / "camara_details.json" if cache_dir else None
    dom_cache = _load_json_dict(dom_cache_path)
    cam_cache = _load_json_dict(cam_cache_path)

    want_dom = allowed_tipos is None or bool(
        allowed_tipos
        - ({cfg.camara_resolucoes.tipo_id} if cfg.camara_resolucoes else set())
    )
    want_camara = cfg.camara_resolucoes is not None and (
        allowed_tipos is None or cfg.camara_resolucoes.tipo_id in allowed_tipos
    )

    normas: list[NormaMeta] = []

    if want_dom:
        grid_by_id: dict[int, DomScGridRow] = {}
        matching_candidates = 0
        for year in cfg.years:
            page = 1
            total_pages = 1
            while page <= total_pages:
                url = _dom_sc_grid_url(cfg, year, page)
                rows: list[DomScGridRow] = []
                discovered_pages = 0
                is_explicit_empty = False
                attempts = 4 if fetch_html is None else 1
                for attempt in range(attempts):
                    html = _get(url)
                    rows, discovered_pages = parse_dom_sc_grid_page(html)
                    if rows:
                        break
                    is_explicit_empty = (
                        page == 1 and "nenhum resultado encontrado" in html.lower()
                    )
                    if is_explicit_empty:
                        break
                    if attempt + 1 < attempts:
                        backoff = 2.0 * (2**attempt)
                        print(
                            f"      [retry] DOM/SC grid year={year} page={page}/{total_pages} "
                            f"returned 0 rows (empty_marker={is_explicit_empty}); "
                            f"retrying in {backoff:.0f}s...",
                            flush=True,
                        )
                        time.sleep(backoff)
                    else:
                        msg = (
                            f"DOM/SC grid year={year} page={page}/{total_pages} "
                            f"returned 0 rows after {attempts} attempts"
                        )
                        fetch_errors.append(msg)
                        print(f"      [error] {msg}", flush=True)
                if page == 1:
                    total_pages = discovered_pages
                for row in rows:
                    if row.dom_id not in excluded and row.dom_id not in grid_by_id:
                        grid_by_id[row.dom_id] = row
                        classified = classify_dom_sc_act(
                            categoria="",
                            subcategoria=row.subcategoria,
                            titulo=row.titulo,
                            epigrafe=row.epigrafe,
                        )
                        if classified is not None and (
                            allowed_tipos is None or classified[0] in allowed_tipos
                        ):
                            matching_candidates += 1
                if not rows:
                    if page < total_pages:
                        page += 1
                        continue
                    break
                page += 1
                if cfg.delay_seconds > 0 and fetch_html is None:
                    time.sleep(cfg.delay_seconds)
                if limit is not None and matching_candidates >= limit:
                    break
            if limit is not None and matching_candidates >= limit:
                break

        ordered_ids: list[int] = list(grid_by_id.keys())
        for extra_id in cfg.extra_act_ids:
            if extra_id not in excluded and extra_id not in grid_by_id:
                ordered_ids.append(extra_id)

        missing_ids = [did for did in ordered_ids if str(did) not in dom_cache]
        if missing_ids:
            lock = threading.Lock()
            fetched_count = 0

            def _fetch_one_dom(did: int) -> tuple[int, DomScDetail | None, str | None]:
                try:
                    detail_html = _get(_dom_sc_detail_url(cfg, did))
                    return did, parse_dom_sc_act_detail(detail_html, did), None
                except Exception as exc:
                    return did, None, f"{type(exc).__name__}: {exc}"

            max_w = max(1, min(workers, len(missing_ids)))
            with concurrent.futures.ThreadPoolExecutor(max_workers=max_w) as pool:
                for did, detail, err in pool.map(_fetch_one_dom, missing_ids):
                    with lock:
                        if detail is not None:
                            dom_cache[str(did)] = _detail_to_dict(detail)
                            fetched_count += 1
                            if dom_cache_path and fetched_count % 200 == 0:
                                _save_json_atomic(dom_cache_path, dom_cache)
                        elif err:
                            msg = f"DOM/SC detail fetch failed for {did}: {err}"
                            fetch_errors.append(msg)
                            print(f"      [error] {msg}", flush=True)
            if dom_cache_path:
                _save_json_atomic(dom_cache_path, dom_cache)

        for did in ordered_ids:
            raw_detail = dom_cache.get(str(did))
            if not raw_detail:
                continue
            detail = _detail_from_dict(raw_detail)
            meta = _build_dom_sc_norma(cfg, grid_by_id.get(did), detail)
            if meta is None:
                continue
            if allowed_tipos is not None and meta.tipo_id not in allowed_tipos:
                continue
            normas.append(meta)
            if limit is not None and len(normas) >= limit:
                break

    if (
        want_camara
        and cfg.camara_resolucoes is not None
        and (limit is None or len(normas) < limit)
    ):
        cam_cfg = cfg.camara_resolucoes
        cam_items: list[CamaraListItem] = []
        seen_cam: set[int] = set()
        for year in cam_cfg.years:
            page = 1
            total_pages = 1
            while page <= total_pages:
                list_url = (
                    f"{cam_cfg.base_url.rstrip('/')}"
                    f"{cam_cfg.section_path.rstrip('/')}/{year}/{page}/0"
                )
                html = _get(list_url)
                if _is_bot_challenge_html(html):
                    msg = f"Câmara listing returned bot challenge for {list_url}"
                    fetch_errors.append(msg)
                    print(f"      [error] {msg}", flush=True)
                    break
                rows, discovered_pages = parse_camara_resolucoes_list(
                    html, year=year, base_url=cam_cfg.base_url
                )
                if page == 1:
                    total_pages = discovered_pages
                for item in rows:
                    _validate_url_origin(item.url_norma, allowed_hosts)
                    if item.camara_id not in seen_cam:
                        seen_cam.add(item.camara_id)
                        cam_items.append(item)
                if not rows:
                    break
                page += 1
                if cfg.delay_seconds > 0 and fetch_html is None:
                    time.sleep(cfg.delay_seconds)
            if limit is not None and len(normas) + len(cam_items) >= limit:
                break

        missing_cam = [
            item for item in cam_items if str(item.camara_id) not in cam_cache
        ]
        if missing_cam:

            def _fetch_one_cam(
                item: CamaraListItem,
            ) -> tuple[int, CamaraDetail | None, str | None]:
                try:
                    detail_html = _get(item.url_norma)
                    if _is_bot_challenge_html(detail_html):
                        return item.camara_id, None, "bot challenge page returned"
                    return (
                        item.camara_id,
                        parse_camara_resolution_detail(
                            detail_html,
                            camara_id=item.camara_id,
                            base_url=cam_cfg.base_url,
                        ),
                        None,
                    )
                except Exception as exc:
                    return item.camara_id, None, f"{type(exc).__name__}: {exc}"

            max_w = max(1, min(2, workers, len(missing_cam)))
            with concurrent.futures.ThreadPoolExecutor(max_workers=max_w) as pool:
                for cid, detail, err in pool.map(_fetch_one_cam, missing_cam):
                    if detail is not None:
                        cam_cache[str(cid)] = _camara_detail_to_dict(detail)
                    elif err:
                        msg = f"Câmara detail fetch failed for {cid}: {err}"
                        fetch_errors.append(msg)
                        print(f"      [error] {msg}", flush=True)
            if cam_cache_path:
                _save_json_atomic(cam_cache_path, cam_cache)

        for item in cam_items:
            raw_detail = cam_cache.get(str(item.camara_id))
            if not raw_detail:
                continue
            detail = _camara_detail_from_dict(raw_detail)
            normas.append(_build_camara_norma(cfg, cam_cfg, item, detail))

    if fetch_errors:
        sample = "; ".join(fetch_errors[:5])
        raise RuntimeError(
            f"Incomplete DOM/SC catalog fetch ({len(fetch_errors)} failures): {sample}"
        )

    if limit is not None:
        normas = normas[:limit]

    # Deterministic sort by (tipo_id, ano, numero_int, source_id).
    def _sort_key(n: NormaMeta) -> tuple[int, int, int, str, int]:
        num_int = int(n.numero) if n.numero.isdigit() else 0
        return (n.tipo_id, n.ano, num_int, n.numero, n.source_id)

    normas.sort(key=_sort_key)
    return normas


# ---------------------------------------------------------------------------
# Multi-format attachment download + extraction for run_mcr pipeline
# ---------------------------------------------------------------------------


def _original_extension(url: str) -> str:
    path = urllib.parse.urlsplit(url).path
    ext = Path(path).suffix.lower()
    if ext and re.fullmatch(r"\.[a-z0-9]{1,8}", ext):
        return ext
    return ".bin"


def process_dom_sc_document(
    meta: NormaMeta,
    *,
    pdf_dir: Path,
    originals_dir: Path,
    txt_dir: Path,
    camara_details: dict[str, Any],
    camara_offset: int,
    skip_download: bool,
    ocr: bool,
    ocr_max_pages: int = 30,
    ocr_dpi: int = 220,
    ocr_psm: int = DEFAULT_OCR_PSM,
    ocr_engine: str = "auto",
    ocr_grayscale: bool = False,
    allow_eng_fallback: bool = False,
    user_agent: str = DEFAULT_USER_AGENT,
    allowed_hosts: frozenset[str] | None = None,
    dry_run: bool = False,
    quarantine_out: list[dict[str, Any]] | None = None,
    quarantine_lock: threading.Lock | None = None,
) -> tuple[str, str | None, str]:
    """Download/extract a single DOM/SC or Câmara document without mutating source extensions."""
    txt_path = txt_dir / f"{meta.source_id}.txt"
    no_text_path = txt_dir / f"{meta.source_id}.notext"

    def _quarantine(stage: str, error: str, *, fmt: str = "") -> None:
        if quarantine_out is None:
            return
        entry = {
            "source_id": meta.source_id,
            "urn": meta.urn,
            "url_norma": meta.url_norma,
            "url_pdf": meta.url_pdf,
            "stage": stage,
            "detected_format": fmt,
            "error": error,
        }
        if quarantine_lock is not None:
            with quarantine_lock:
                quarantine_out.append(entry)
        else:
            quarantine_out.append(entry)

    # 1. Check Câmara HTML-only resolution first when substantive body HTML was captured.
    if meta.source_id >= camara_offset:
        cid_key = str(meta.source_id - camara_offset)
        raw_cam = camara_details.get(cid_key)
        if raw_cam and raw_cam.get("use_html_text") and raw_cam.get("html_text"):
            text = str(raw_cam["html_text"]).strip()
            if text:
                if not dry_run:
                    write_text_atomic(txt_path, text)
                    prov = ExtractionProvenance(
                        source_pdf_sha256=None,
                        method="camara_html",
                        engine="camara_exibir_materia_html",
                        engine_version=None,
                        settings={"url": meta.url_norma},
                        text_sha256=hashlib.sha256(text.encode("utf-8")).hexdigest(),
                    )
                    write_provenance(txt_path, prov)
                    if no_text_path.exists():
                        no_text_path.unlink()
                return meta.urn, text, "camara_html"

    # 2. Attachment path: preserve original extension without mutation.
    if not meta.url_pdf:
        _quarantine(
            "no_attachment", "No attachment URL or substantive inline HTML body"
        )
        if not dry_run:
            if txt_path.exists():
                txt_path.unlink()
            meta_path = txt_path.with_suffix(".meta.json")
            if meta_path.exists():
                meta_path.unlink()
        return meta.urn, None, "no_pdf"

    orig_ext = _original_extension(meta.url_pdf)
    dest_dir = pdf_dir if orig_ext == ".pdf" else originals_dir
    att_path = dest_dir / f"{meta.source_id}{orig_ext}"

    if not att_path.exists() and not skip_download and not dry_run:
        try:
            raw_bytes = _http_get_bytes(
                meta.url_pdf,
                user_agent=user_agent,
                allowed_hosts=allowed_hosts,
            )
            dest_dir.mkdir(parents=True, exist_ok=True)
            fd, tmp_name = tempfile.mkstemp(prefix=f".{att_path.name}.", dir=dest_dir)
            try:
                with os.fdopen(fd, "wb") as fh:
                    fh.write(raw_bytes)
                os.replace(tmp_name, att_path)
            except Exception:
                if os.path.exists(tmp_name):
                    os.unlink(tmp_name)
                raise
        except Exception as exc:
            _quarantine("download", f"{type(exc).__name__}: {exc}")
            return meta.urn, None, "quarantined"

    if not att_path.exists():
        return meta.urn, None, "no_pdf"

    if no_text_path.exists() and not ocr:
        return meta.urn, None, "cached_none"

    try:
        text, method, prov = extract_attachment_text(
            att_path,
            ocr=ocr,
            ocr_max_pages=ocr_max_pages,
            ocr_dpi=ocr_dpi,
            ocr_psm=ocr_psm,
            ocr_engine=ocr_engine,
            ocr_grayscale=ocr_grayscale,
            allow_eng_fallback=allow_eng_fallback,
        )
    except Exception as exc:
        fmt = ""
        try:
            fmt = sniff_attachment_format(att_path.read_bytes())
        except OSError:
            pass
        _quarantine("extract", f"{type(exc).__name__}: {exc}", fmt=fmt)
        if not dry_run:
            no_text_path.parent.mkdir(parents=True, exist_ok=True)
            no_text_path.write_text("", encoding="utf-8")
        return meta.urn, None, "quarantined"

    if text:
        if not dry_run:
            write_text_atomic(txt_path, text)
            write_provenance(txt_path, prov)
            if no_text_path.exists():
                no_text_path.unlink()
        return meta.urn, text, method

    _quarantine("extract", "Extracted text was empty", fmt=method)
    if not dry_run:
        no_text_path.parent.mkdir(parents=True, exist_ok=True)
        no_text_path.write_text("", encoding="utf-8")
    return meta.urn, None, "quarantined"


def finalize_dom_sc_catalog(
    catalog: list[NormaMeta],
    txt_dir: Path,
    cfg: DomScConfig,
    *,
    dom_details: dict[str, Any] | None = None,
) -> tuple[list[NormaMeta], dict[str, Any]]:
    """Refine missing sanction dates from extracted norm headers and record provenance."""
    updated: list[NormaMeta] = []
    entries: list[dict[str, Any]] = []
    details_map = dom_details or {}

    for meta in catalog:
        detail = details_map.get(str(meta.source_id)) or {}
        has_dom_sancao = bool(detail.get("data_sancao"))
        data_iso = meta.data
        ano = meta.ano
        numero = meta.numero
        tipo_id = meta.tipo_id
        tipo_sigla = meta.tipo_sigla
        tipo_descricao = meta.tipo_descricao
        source_used = "dom_sc_sancao" if has_dom_sancao else "catalog"

        txt_path = txt_dir / f"{meta.source_id}.txt"
        full_text = ""
        if txt_path.is_file() and (
            not has_dom_sancao
            or meta.tipo_sigla == "LOM"
            or numero == str(meta.source_id)
        ):
            full_text = txt_path.read_text(encoding="utf-8", errors="ignore")

        if full_text and (not has_dom_sancao or meta.tipo_sigla == "LOM"):
            extracted_date = _extract_pt_date_from_text(full_text, max_chars=2000)
            if extracted_date:
                ext_year = int(extracted_date[:4])
                # For LOM (republished in DOM/SC years later), prefer promulgation date.
                # For other acts without Data da Sanção, accept extracted date if within
                # [ano - 1, ano + 1] or when ano was derived from publication year.
                if meta.tipo_sigla == "LOM" or (
                    not has_dom_sancao and (ano == 0 or abs(ext_year - ano) <= 1)
                ):
                    data_iso = extracted_date
                    if meta.tipo_sigla == "LOM" or ano == 0:
                        ano = ext_year
                    source_used = "extracted_text_header"

        # Recover norm number (and Decreto Legislativo classification) from the
        # epígrafe when DOM/SC left the Número field blank.
        if full_text and numero == str(meta.source_id):
            head_slice = full_text[:500]
            art_m = _RE_FIRST_ARTICLE.search(head_slice)
            epigrafe = head_slice[: art_m.start()] if art_m else head_slice
            num_m = _RE_NORM_NUM.search(epigrafe) or _RE_RES_NUM_ANO.search(epigrafe)
            if num_m:
                recovered = _normalize_number(num_m.group(1))
                if recovered:
                    numero = recovered
            if tipo_sigla == "DEC" and re.match(
                r"^\s*decreto\s+legislativo\b",
                normalize_ascii(epigrafe).lower(),
            ):
                tipo_id = 7
                tipo_sigla = "DL"
                tipo_descricao = "Decreto Legislativo"

        urn = build_urn(
            esfera=cfg.esfera,
            tipo_sigla=tipo_sigla,
            data_iso=data_iso,
            numero=numero,
            estado=cfg.estado,
            municipio=cfg.municipio,
        )
        new_meta = NormaMeta(
            urn=urn,
            source_id=meta.source_id,
            tipo_id=tipo_id,
            tipo_sigla=tipo_sigla,
            tipo_descricao=tipo_descricao,
            numero=numero,
            ano=ano,
            data=data_iso,
            data_publicacao=meta.data_publicacao,
            ementa=meta.ementa,
            url_norma=meta.url_norma,
            url_pdf=meta.url_pdf,
            materia_id=meta.materia_id,
        )
        updated.append(new_meta)
        entries.append(
            {
                "source_id": meta.source_id,
                "urn": urn,
                "data": data_iso,
                "data_publicacao": meta.data_publicacao,
                "date_source": source_used,
            }
        )

    provenance = {
        "origin": "dom_sc",
        "municipality_id": cfg.municipality_id,
        "count": len(entries),
        "entries": entries,
    }
    return updated, provenance


def save_dom_sc_provenance(provenance: dict[str, Any], path: Path) -> None:
    _save_json_atomic(path, provenance)
