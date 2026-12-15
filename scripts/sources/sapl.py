"""Official SAPL REST API source adapter.

Works for Marechal Candido Rondon and any Brazilian camara municipal running Interlegis SAPL.
"""

from __future__ import annotations

import http.client
import json
import os
import re
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request
from collections.abc import Callable, Iterable, Mapping
from dataclasses import asdict, dataclass, field
from datetime import UTC, datetime
from html.parser import HTMLParser
from pathlib import Path
from types import MappingProxyType
from typing import Any

from scripts.urn import build_urn

USER_AGENT = "lean-brlaw/0.1 (+https://github.com/caarlos0/lean-brlaw)"
DEFAULT_MAX_PDF_BYTES = 50 * 1024 * 1024  # 50 MB


@dataclass(frozen=True)
class SaplConfig:
    base_url: str
    estado: str
    municipio: str
    esfera: str = "M"
    delay_seconds: float = 0.2
    tipo_sigla_aliases: Mapping[str, str] = field(
        default_factory=lambda: MappingProxyType({})
    )
    tipo_id_sigla_aliases: Mapping[int, str] = field(
        default_factory=lambda: MappingProxyType({})
    )


@dataclass
class NormaMeta:
    urn: str
    source_id: int
    tipo_id: int
    tipo_sigla: str
    tipo_descricao: str
    numero: str
    ano: int
    data: str
    data_publicacao: str | None
    ementa: str
    url_norma: str
    url_pdf: str | None
    materia_id: int | None = None


def http_get_json(
    url: str,
    timeout: int = 30,
    *,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> dict[str, Any]:
    req = urllib.request.Request(
        url, headers={"User-Agent": USER_AGENT, "Accept": "application/json"}
    )
    with urlopen(req, timeout=timeout) as resp:
        data = json.loads(resp.read().decode("utf-8"))
    if not isinstance(data, dict):
        raise ValueError(f"Expected JSON object from {url}")
    return data


_get_json = http_get_json


def normalize_https(url: str | None, base_url: str) -> str | None:
    if not url:
        return None
    if url.startswith("http://") and base_url.startswith("https://"):
        return "https://" + url[len("http://") :]
    if url.startswith("/"):
        return base_url.rstrip("/") + url
    return url


_normalize_https = normalize_https


def fetch_tipos(cfg: SaplConfig) -> dict[int, tuple[str, str]]:
    """Return mapping of tipo_id -> (sigla, descricao)."""
    tipos: dict[int, tuple[str, str]] = {}
    url: str | None = (
        f"{cfg.base_url.rstrip('/')}/api/norma/tiponormajuridica/?format=json&page_size=100"
    )
    while url:
        data = _get_json(url)
        for item in data.get("results", []):
            tipos[int(item["id"])] = (item.get("sigla", ""), item.get("descricao", ""))
        next_url = data.get("pagination", {}).get("links", {}).get("next")
        url = _normalize_https(next_url, cfg.base_url)
        if url:
            time.sleep(cfg.delay_seconds)
    return tipos


def _parse_optional_int_id(raw: object) -> int | None:
    if isinstance(raw, bool) or raw is None:
        return None
    if isinstance(raw, int):
        return raw if raw > 0 else None
    if isinstance(raw, str) and raw.strip().isdigit():
        val = int(raw.strip())
        return val if val > 0 else None
    return None


def iter_normas(
    cfg: SaplConfig,
    tipo_ids: Iterable[int],
    limit: int | None = None,
) -> list[NormaMeta]:
    """Fetch metadata for all norms matching tipo_ids."""
    tipos = fetch_tipos(cfg)
    out: list[NormaMeta] = []
    for tipo_id in tipo_ids:
        raw_sigla, desc = tipos.get(tipo_id, (f"T{tipo_id}", f"Tipo {tipo_id}"))
        sigla = cfg.tipo_id_sigla_aliases.get(
            tipo_id, cfg.tipo_sigla_aliases.get(raw_sigla.strip(), raw_sigla)
        )
        params = urllib.parse.urlencode(
            {"format": "json", "tipo": tipo_id, "page_size": 100}
        )
        url: str | None = (
            f"{cfg.base_url.rstrip('/')}/api/norma/normajuridica/?{params}"
        )
        while url:
            data = _get_json(url)
            for item in data.get("results", []):
                numero = str(item.get("numero", "")).strip()
                ano = int(item.get("ano") or 0)
                data_str = str(item.get("data") or "")
                urn = build_urn(
                    esfera=cfg.esfera,
                    tipo_sigla=sigla,
                    data_iso=data_str,
                    numero=numero,
                    estado=cfg.estado,
                    municipio=cfg.municipio,
                )
                link_backend = item.get("link_detail_backend") or f"/norma/{item['id']}"
                out.append(
                    NormaMeta(
                        urn=urn,
                        source_id=int(item["id"]),
                        tipo_id=tipo_id,
                        tipo_sigla=sigla,
                        tipo_descricao=desc,
                        numero=numero,
                        ano=ano,
                        data=data_str,
                        data_publicacao=item.get("data_publicacao"),
                        ementa=(item.get("ementa") or "").strip(),
                        url_norma=_normalize_https(link_backend, cfg.base_url) or "",
                        url_pdf=_normalize_https(
                            item.get("texto_integral"), cfg.base_url
                        ),
                        materia_id=_parse_optional_int_id(item.get("materia")),
                    )
                )
                if limit is not None and len(out) >= limit:
                    return out
            next_url = data.get("pagination", {}).get("links", {}).get("next")
            url = _normalize_https(next_url, cfg.base_url)
            if url:
                time.sleep(cfg.delay_seconds)
    return out


def _is_valid_cached_pdf(dest: Path, max_bytes: int) -> bool:
    if not dest.exists():
        return False
    size = dest.stat().st_size
    if not (0 < size <= max_bytes):
        return False
    with dest.open("rb") as fh:
        return fh.read(5) == b"%PDF-"


def download_pdf_capped(
    url: str,
    dest: Path,
    *,
    max_bytes: int = DEFAULT_MAX_PDF_BYTES,
    timeout: int = 30,
    user_agent: str = USER_AGENT,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> tuple[bool, str | None]:
    """Download a PDF atomically, enforcing a strict byte cap and ``%PDF-`` magic check."""
    if _is_valid_cached_pdf(dest, max_bytes):
        return True, None

    req = urllib.request.Request(url, headers={"User-Agent": user_agent})
    try:
        with urlopen(req, timeout=timeout) as resp:
            content_length = None
            headers = getattr(resp, "headers", None)
            if headers is not None:
                raw_cl = headers.get("Content-Length")
                if raw_cl and str(raw_cl).strip().isdigit():
                    content_length = int(str(raw_cl).strip())
            if content_length is not None and content_length > max_bytes:
                return False, f"pdf_too_large:{content_length}"

            chunks: list[bytes] = []
            total = 0
            while True:
                chunk = resp.read(65536)
                if not chunk:
                    break
                total += len(chunk)
                if total > max_bytes:
                    return False, f"pdf_too_large:>{max_bytes}"
                chunks.append(chunk)
    except (
        urllib.error.URLError,
        http.client.HTTPException,
        TimeoutError,
        OSError,
    ) as exc:
        return False, f"download_error:{exc}"

    if content_length is not None and total != content_length:
        return False, f"incomplete_download:{total}/{content_length}"

    data = b"".join(chunks)
    if not data.startswith(b"%PDF-"):
        return False, "invalid_pdf_header"

    dest.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp_name = tempfile.mkstemp(
        prefix=f".{dest.name}.", suffix=".tmp", dir=str(dest.parent)
    )
    try:
        with os.fdopen(fd, "wb") as fh:
            fh.write(data)
        os.replace(tmp_name, dest)
    except Exception:
        try:
            os.unlink(tmp_name)
        except OSError:
            pass
        raise
    return True, None


def download_pdf(
    url: str,
    dest: Path,
    delay_seconds: float = 0.2,
    timeout: int = 30,
    *,
    max_bytes: int = DEFAULT_MAX_PDF_BYTES,
    user_agent: str = USER_AGENT,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> bool:
    """Download a PDF if not already cached. Returns True if a valid PDF exists after call."""
    if _is_valid_cached_pdf(dest, max_bytes):
        return True
    try:
        ok, _ = download_pdf_capped(
            url,
            dest,
            max_bytes=max_bytes,
            timeout=timeout,
            user_agent=user_agent,
            urlopen=urlopen,
        )
    except OSError:
        return False
    if ok:
        if delay_seconds > 0:
            time.sleep(delay_seconds)
        return True
    return False


def save_catalog(normas: list[NormaMeta], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(
        json.dumps([asdict(n) for n in normas], ensure_ascii=False, indent=2),
        encoding="utf-8",
    )


def load_catalog(path: Path) -> list[NormaMeta]:
    raw = json.loads(path.read_text(encoding="utf-8"))
    return [NormaMeta(**item) for item in raw]


def fetch_tipos_resultado_votacao(
    cfg: SaplConfig, timeout: int = 30
) -> dict[int, dict[str, str]]:
    """Return mapping of tipo_resultado_votacao id -> {nome, natureza}."""
    tipos: dict[int, dict[str, str]] = {}
    url: str | None = (
        f"{cfg.base_url.rstrip('/')}/api/sessao/tiporesultadovotacao/?format=json&page_size=100"
    )
    while url:
        try:
            data = _get_json(url, timeout=timeout)
        except (urllib.error.URLError, TimeoutError, OSError, ValueError):
            break
        for item in data.get("results", []):
            tid = _parse_optional_int_id(item.get("id"))
            if tid is None:
                continue
            tipos[tid] = {
                "nome": str(item.get("nome") or item.get("__str__") or "").strip(),
                "natureza": str(item.get("natureza") or "").strip(),
            }
        next_url = data.get("pagination", {}).get("links", {}).get("next")
        url = _normalize_https(next_url, cfg.base_url)
        if url:
            time.sleep(cfg.delay_seconds)
    return tipos


def fetch_votacoes_materias(
    cfg: SaplConfig,
    materia_ids: Iterable[int],
    *,
    timeout: int = 30,
    include_tipos_resultado: bool = True,
) -> dict:
    """Opt-in fetch of SAPL `sessao/registrovotacao/` records for explicitly selected matters.

    Paginates each matter query, deduplicates vote records by `id`, and collects per-matter
    fetch errors without raising so callers can treat unavailable records as unknown.
    """
    selected: list[int] = []
    seen_materias: set[int] = set()
    for raw_id in materia_ids:
        mid = _parse_optional_int_id(raw_id)
        if mid is not None and mid not in seen_materias:
            seen_materias.add(mid)
            selected.append(mid)

    tipos_resultado = (
        fetch_tipos_resultado_votacao(cfg, timeout=timeout)
        if (include_tipos_resultado and selected)
        else {}
    )

    records_by_id: dict[int, dict] = {}
    ordered_records: list[dict] = []
    errors: list[dict] = []

    for mid in selected:
        params = urllib.parse.urlencode(
            {"format": "json", "materia": mid, "page_size": 100}
        )
        url: str | None = (
            f"{cfg.base_url.rstrip('/')}/api/sessao/registrovotacao/?{params}"
        )
        seen_urls: set[str] = set()
        while url and url not in seen_urls:
            seen_urls.add(url)
            try:
                data = _get_json(url, timeout=timeout)
            except (urllib.error.URLError, TimeoutError, OSError, ValueError) as exc:
                errors.append({"materia_id": mid, "url": url, "error": str(exc)})
                break
            for item in data.get("results", []):
                if not isinstance(item, dict):
                    continue
                vid = _parse_optional_int_id(item.get("id"))
                if vid is None or vid in records_by_id:
                    continue
                rec = dict(item)
                tid = _parse_optional_int_id(rec.get("tipo_resultado_votacao"))
                if tid is not None and tid in tipos_resultado:
                    rec.setdefault("resultado_nome", tipos_resultado[tid]["nome"])
                    rec.setdefault(
                        "resultado_natureza", tipos_resultado[tid]["natureza"]
                    )
                records_by_id[vid] = rec
                ordered_records.append(rec)
            next_url = data.get("pagination", {}).get("links", {}).get("next")
            url = _normalize_https(next_url, cfg.base_url)
            if url:
                time.sleep(cfg.delay_seconds)

    incomplete_materia_ids = sorted(
        {
            mid
            for err in errors
            if (mid := _parse_optional_int_id(err.get("materia_id"))) is not None
        }
    )

    return {
        "fetched_materia_ids": selected,
        "incomplete_materia_ids": incomplete_materia_ids,
        "records": ordered_records,
        "errors": errors,
    }


def _collect_incomplete_materia_ids(cache_data: dict) -> list[int]:
    ids: set[int] = set()
    for raw_id in cache_data.get("incomplete_materia_ids") or []:
        mid = _parse_optional_int_id(raw_id)
        if mid is not None:
            ids.add(mid)
    for err in cache_data.get("errors") or []:
        if isinstance(err, dict):
            mid = _parse_optional_int_id(err.get("materia_id"))
            if mid is not None:
                ids.add(mid)
    return sorted(ids)


def save_votacoes_cache(cache_data: dict | list[dict], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if isinstance(cache_data, list):
        payload = {
            "fetched_materia_ids": [],
            "incomplete_materia_ids": [],
            "records": cache_data,
            "errors": [],
        }
    else:
        payload = {
            "fetched_materia_ids": list(cache_data.get("fetched_materia_ids") or []),
            "incomplete_materia_ids": _collect_incomplete_materia_ids(cache_data),
            "records": list(cache_data.get("records") or []),
            "errors": list(cache_data.get("errors") or []),
        }
    path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")


_HTML_VOID_TAGS = frozenset(
    {
        "area",
        "base",
        "br",
        "col",
        "embed",
        "hr",
        "img",
        "input",
        "link",
        "meta",
        "param",
        "source",
        "track",
        "wbr",
    }
)
_TA_SKIP_CLASSES = frozenset(
    {
        "cp-linha-vigencias",
        "vigencia-active",
        "tipo-vigencias",
        "dn",
        "desativado",
    }
)
_TA_BLOCO_PROVISION_CLASSES = frozenset(
    {
        "caput",
        "paragrafo",
        "inciso",
        "alinea",
        "item",
        "omissis",
        "titulo",
        "capitulo",
        "secao",
        "subsecao",
        "parte",
        "livro",
        "anexo",
        "ementa",
        "texto_n_estruturado",
    }
)
_TA_LINE_BREAK_TAGS = frozenset({"p", "li", "tr", "h1", "h2", "h3", "h4", "h5", "h6"})
_RE_HORIZONTAL_SPACE = re.compile(r"[ \t]+")


class _SaplTextoArticuladoParser(HTMLParser):
    """Extract active plain text from SAPL's rendered `/norma/<id>/ta` `<div class="cp">`."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.lines: list[str] = []
        self._depth = 0
        self._cp_depth: int | None = None
        self._skip_depth: int | None = None
        self._bloco_depth: int | None = None
        self._anexo_depth: int | None = None
        self._block_depth: int | None = None
        self._block_in_bloco = False
        self._block_in_anexo = False
        self._block_parts: list[str] = []
        self._seen_para_in_block = False

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        is_void = tag in _HTML_VOID_TAGS
        if not is_void:
            self._depth += 1

        attr_map = dict(attrs)
        classes = frozenset((attr_map.get("class") or "").split())

        if self._cp_depth is None:
            if not is_void and tag == "div" and "cp" in classes:
                self._cp_depth = self._depth
            return

        if self._skip_depth is not None:
            return

        if not is_void and (tag in {"script", "style"} or (classes & _TA_SKIP_CLASSES)):
            self._skip_depth = self._depth
            return

        if (
            not is_void
            and self._bloco_depth is None
            and tag == "div"
            and "bloco_alteracao" in classes
        ):
            self._bloco_depth = self._depth
            return

        if (
            not is_void
            and self._anexo_depth is None
            and self._bloco_depth is None
            and tag == "div"
            and "anexo" in classes
        ):
            self._anexo_depth = self._depth
            return

        if not is_void and self._block_depth is None and tag == "div":
            if self._bloco_depth is None and "dptt" in classes:
                self._block_depth = self._depth
                self._block_in_bloco = False
                self._block_in_anexo = self._anexo_depth is not None
                self._block_parts = []
                self._seen_para_in_block = False
                return
            if self._bloco_depth is not None and (
                classes & _TA_BLOCO_PROVISION_CLASSES
            ):
                self._block_depth = self._depth
                self._block_in_bloco = True
                self._block_in_anexo = False
                self._block_parts = []
                self._seen_para_in_block = False
                return

        if self._block_depth is None:
            return

        if tag == "br":
            self._block_parts.append("\n")
        elif tag in _TA_LINE_BREAK_TAGS:
            if self._seen_para_in_block:
                self._block_parts.append("\n")
            self._seen_para_in_block = True
        elif tag in {"td", "th"}:
            if self._block_parts and not self._block_parts[-1].endswith(("\n", " ")):
                self._block_parts.append(" ")
        elif tag == "a" and "nota-alteracao" in classes:
            if self._block_parts and not self._block_parts[-1].endswith(("\n", " ")):
                self._block_parts.append(" ")

    def handle_endtag(self, tag: str) -> None:
        if tag in _HTML_VOID_TAGS:
            return
        self._depth = max(0, self._depth - 1)
        if self._skip_depth is not None and self._depth < self._skip_depth:
            self._skip_depth = None
        if self._block_depth is not None and self._depth < self._block_depth:
            self._flush_block()
            self._block_depth = None
        if self._bloco_depth is not None and self._depth < self._bloco_depth:
            self._bloco_depth = None
        if self._anexo_depth is not None and self._depth < self._anexo_depth:
            self._anexo_depth = None
        if self._cp_depth is not None and self._depth < self._cp_depth:
            self._cp_depth = None

    def handle_data(self, data: str) -> None:
        if self._block_depth is None or self._skip_depth is not None:
            return
        cleaned = data.replace("\xa0", " ").replace("\r", " ").replace("\n", " ")
        self._block_parts.append(cleaned)

    def _flush_block(self) -> None:
        raw = "".join(self._block_parts)
        cleaned_lines = [
            _RE_HORIZONTAL_SPACE.sub(" ", line).strip() for line in raw.split("\n")
        ]
        non_empty = [line for line in cleaned_lines if line]
        if not non_empty:
            return
        if self._block_in_bloco:
            quoted = [
                line if line.startswith(('"', "“")) else f'"{line}'
                for line in non_empty
            ]
            if not quoted[-1].endswith(('"', "”")):
                quoted[-1] = f'{quoted[-1]}"'
            self.lines.extend(quoted)
        else:
            if self._block_in_anexo and non_empty[0].lower().startswith("anexo"):
                non_empty[0] = non_empty[0].upper()
            self.lines.extend(non_empty)


def extract_texto_articulado_html(html_text: str) -> str | None:
    """Extract clean plain text from a SAPL `/norma/<id>/ta` HTML page."""
    parser = _SaplTextoArticuladoParser()
    parser.feed(html_text)
    parser.close()
    text = "\n".join(parser.lines).strip()
    return text or None


def fetch_texto_articulado_norma_ids(
    cfg: SaplConfig,
    *,
    timeout: int = 30,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> set[int]:
    """Return `source_id`s of public Norma Jurídica records that expose a SAPL TextoArticulado."""
    base = cfg.base_url.rstrip("/")
    nj_tipo_id: int | None = None
    tipos_url: str | None = (
        f"{base}/api/compilacao/tipotextoarticulado/?format=json&page_size=100"
    )
    while tipos_url:
        try:
            data = http_get_json(tipos_url, timeout=timeout, urlopen=urlopen)
        except (urllib.error.URLError, TimeoutError, OSError, ValueError):
            return set()
        for item in data.get("results", []):
            if str(item.get("sigla") or "").strip().upper() == "NJ":
                nj_tipo_id = _parse_optional_int_id(item.get("id"))
                break
        if nj_tipo_id is not None:
            break
        next_url = data.get("pagination", {}).get("links", {}).get("next")
        tipos_url = _normalize_https(next_url, cfg.base_url)

    if nj_tipo_id is None:
        return set()

    norma_ids: set[int] = set()
    params = urllib.parse.urlencode(
        {"format": "json", "tipo_ta": nj_tipo_id, "page_size": 100}
    )
    url: str | None = f"{base}/api/compilacao/textoarticulado/?{params}"
    seen_urls: set[str] = set()
    while url and url not in seen_urls:
        seen_urls.add(url)
        try:
            data = http_get_json(url, timeout=timeout, urlopen=urlopen)
        except (urllib.error.URLError, TimeoutError, OSError, ValueError):
            break
        for item in data.get("results", []):
            if item.get("privacidade") not in (0, None):
                continue
            oid = _parse_optional_int_id(item.get("object_id"))
            if oid is not None:
                norma_ids.add(oid)
        next_url = data.get("pagination", {}).get("links", {}).get("next")
        url = _normalize_https(next_url, cfg.base_url)
        if url and cfg.delay_seconds > 0:
            time.sleep(cfg.delay_seconds)
    return norma_ids


def fetch_texto_articulado_text(
    base_url: str,
    source_id: int,
    *,
    delay_seconds: float = 0.05,
    timeout: int = 30,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> str | None:
    """Fetch and extract plain text from a SAPL `/norma/<source_id>/ta` page."""
    url = f"{base_url.rstrip('/')}/norma/{source_id}/ta"
    req = urllib.request.Request(
        url, headers={"User-Agent": USER_AGENT, "Accept": "text/html"}
    )
    try:
        with urlopen(req, timeout=timeout) as resp:
            raw = resp.read().decode("utf-8", errors="replace")
    except (
        urllib.error.URLError,
        http.client.HTTPException,
        TimeoutError,
        OSError,
    ):
        return None
    if delay_seconds > 0:
        time.sleep(delay_seconds)
    return extract_texto_articulado_html(raw)


def load_votacoes_cache_data(path: Path) -> dict:
    """Load cached SAPL vote bundle offline, preserving incomplete matter IDs and errors."""
    empty = {
        "fetched_materia_ids": [],
        "incomplete_materia_ids": [],
        "records": [],
        "errors": [],
    }
    if not path.exists():
        return empty
    raw = json.loads(path.read_text(encoding="utf-8"))
    if isinstance(raw, list):
        return {
            **empty,
            "records": [r for r in raw if isinstance(r, dict)],
        }
    if isinstance(raw, dict):
        return {
            "fetched_materia_ids": [
                mid
                for raw_id in (raw.get("fetched_materia_ids") or [])
                if (mid := _parse_optional_int_id(raw_id)) is not None
            ],
            "incomplete_materia_ids": _collect_incomplete_materia_ids(raw),
            "records": [r for r in (raw.get("records") or []) if isinstance(r, dict)],
            "errors": [e for e in (raw.get("errors") or []) if isinstance(e, dict)],
        }
    return empty


def load_votacoes_cache(path: Path) -> list[dict]:
    """Load cached SAPL vote records offline. Returns [] if cache file is missing."""
    return load_votacoes_cache_data(path)["records"]


RELACIONADAS_SCHEMA_VERSION = 1


def _normalize_tipo_vinculo(item: dict[str, Any]) -> dict[str, object] | None:
    vid = _parse_optional_int_id(item.get("id"))
    if vid is None or vid <= 0:
        return None
    return {
        "id": vid,
        "sigla": str(item.get("sigla") or "").strip(),
        "descricao_ativa": str(item.get("descricao_ativa") or "").strip(),
        "descricao_passiva": str(item.get("descricao_passiva") or "").strip(),
        "revoga_integralmente": item.get("revoga_integralmente") is True,
        "devolve_vigencia": item.get("devolve_vigencia") is True,
    }


def _normalize_norma_relacionada(item: dict[str, Any]) -> dict[str, object] | None:
    rid = _parse_optional_int_id(item.get("id"))
    principal = _parse_optional_int_id(item.get("norma_principal"))
    relacionada = _parse_optional_int_id(item.get("norma_relacionada"))
    tipo_vinculo = _parse_optional_int_id(item.get("tipo_vinculo"))
    if (
        rid is None
        or rid <= 0
        or principal is None
        or principal <= 0
        or relacionada is None
        or relacionada <= 0
        or tipo_vinculo is None
        or tipo_vinculo <= 0
    ):
        return None
    return {
        "id": rid,
        "norma_principal": principal,
        "norma_relacionada": relacionada,
        "tipo_vinculo": tipo_vinculo,
        "resumo": str(item.get("resumo") or "").strip(),
    }


def fetch_tipos_vinculo(
    cfg: SaplConfig,
    *,
    timeout: int = 30,
    errors_out: list[dict[str, str]] | None = None,
) -> list[dict[str, object]]:
    """Fetch all SAPL TipoVinculoNormaJuridica records, paginated."""
    url: str | None = (
        f"{cfg.base_url.rstrip('/')}/api/norma/tipovinculonormajuridica/"
        "?format=json&page_size=100"
    )
    by_id: dict[int, dict[str, object]] = {}
    seen_urls: set[str] = set()
    while url and url not in seen_urls:
        seen_urls.add(url)
        try:
            data = _get_json(url, timeout=timeout)
        except (urllib.error.URLError, TimeoutError, OSError, ValueError) as exc:
            if errors_out is not None:
                errors_out.append(
                    {
                        "endpoint": "tipovinculonormajuridica",
                        "url": url,
                        "error": str(exc),
                    }
                )
            break
        for item in data.get("results", []):
            if not isinstance(item, dict):
                continue
            normalized = _normalize_tipo_vinculo(item)
            if normalized is not None:
                by_id[int(normalized["id"])] = normalized
        next_url = data.get("pagination", {}).get("links", {}).get("next")
        url = _normalize_https(next_url, cfg.base_url)
        if url:
            time.sleep(cfg.delay_seconds)
    return [by_id[k] for k in sorted(by_id)]


def fetch_normas_relacionadas(
    cfg: SaplConfig,
    *,
    timeout: int = 30,
) -> dict[str, object]:
    """Fetch SAPL tipovinculonormajuridica + normarelacionada snapshot bundle.

    In Interlegis SAPL, ``norma_principal`` is the acting/source norm
    (``descricao_ativa``) and ``norma_relacionada`` is the affected/target norm
    (``descricao_passiva``).
    """
    errors: list[dict[str, str]] = []
    tipos_vinculo = fetch_tipos_vinculo(cfg, timeout=timeout, errors_out=errors)

    url: str | None = (
        f"{cfg.base_url.rstrip('/')}/api/norma/normarelacionada/"
        "?format=json&page_size=100"
    )
    by_id: dict[int, dict[str, object]] = {}
    seen_urls: set[str] = set()
    while url and url not in seen_urls:
        seen_urls.add(url)
        try:
            data = _get_json(url, timeout=timeout)
        except (urllib.error.URLError, TimeoutError, OSError, ValueError) as exc:
            errors.append(
                {
                    "endpoint": "normarelacionada",
                    "url": url,
                    "error": str(exc),
                }
            )
            break
        for item in data.get("results", []):
            if not isinstance(item, dict):
                continue
            normalized = _normalize_norma_relacionada(item)
            if normalized is not None:
                by_id[int(normalized["id"])] = normalized
        next_url = data.get("pagination", {}).get("links", {}).get("next")
        url = _normalize_https(next_url, cfg.base_url)
        if url:
            time.sleep(cfg.delay_seconds)

    ordered_records = [by_id[k] for k in sorted(by_id)]
    return {
        "schema_version": RELACIONADAS_SCHEMA_VERSION,
        "fonte": "sapl_normarelacionada",
        "base_url": cfg.base_url.rstrip("/"),
        "capturado_em": datetime.now(UTC).isoformat(timespec="seconds"),
        "completo": len(errors) == 0,
        "tipos_vinculo": tipos_vinculo,
        "normas_relacionadas": ordered_records,
        "errors": errors,
    }


def save_relacionadas_cache(cache_data: dict[str, object], path: Path) -> None:
    """Persist a SAPL relationship snapshot bundle atomically."""
    path.parent.mkdir(parents=True, exist_ok=True)
    raw_tipos = cache_data.get("tipos_vinculo")
    raw_recs = cache_data.get("normas_relacionadas")
    raw_errors = cache_data.get("errors")
    tipos = [
        norm
        for item in (raw_tipos if isinstance(raw_tipos, list) else [])
        if isinstance(item, dict)
        and (norm := _normalize_tipo_vinculo(item)) is not None
    ]
    recs = [
        norm
        for item in (raw_recs if isinstance(raw_recs, list) else [])
        if isinstance(item, dict)
        and (norm := _normalize_norma_relacionada(item)) is not None
    ]
    errors = [
        dict(e)
        for e in (raw_errors if isinstance(raw_errors, list) else [])
        if isinstance(e, dict)
    ]
    tipos.sort(key=lambda t: int(t["id"]))
    recs.sort(key=lambda r: int(r["id"]))
    payload = {
        "schema_version": RELACIONADAS_SCHEMA_VERSION,
        "fonte": "sapl_normarelacionada",
        "base_url": str(cache_data.get("base_url") or "").rstrip("/"),
        "capturado_em": str(cache_data.get("capturado_em") or "").strip() or None,
        "completo": bool(cache_data.get("completo", len(errors) == 0))
        and len(errors) == 0,
        "tipos_vinculo": tipos,
        "normas_relacionadas": recs,
        "errors": errors,
    }
    tmp_fd, tmp_name = tempfile.mkstemp(dir=path.parent, suffix=".tmp")
    try:
        with os.fdopen(tmp_fd, "w", encoding="utf-8") as fh:
            fh.write(json.dumps(payload, ensure_ascii=False, indent=2) + "\n")
        os.replace(tmp_name, path)
    except Exception:
        if os.path.exists(tmp_name):
            os.unlink(tmp_name)
        raise


def load_relacionadas_cache_data(path: Path) -> dict[str, object] | None:
    """Load cached SAPL relationship snapshot offline; returns None if missing or invalid."""
    if not path.is_file():
        return None
    try:
        raw = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return None
    if not isinstance(raw, dict):
        return None
    if raw.get("schema_version") != RELACIONADAS_SCHEMA_VERSION:
        return None
    raw_tipos = raw.get("tipos_vinculo")
    raw_recs = raw.get("normas_relacionadas")
    if not isinstance(raw_tipos, list) or not isinstance(raw_recs, list):
        return None
    raw_errors = raw.get("errors")
    errors = [
        dict(e)
        for e in (raw_errors if isinstance(raw_errors, list) else [])
        if isinstance(e, dict)
    ]
    tipos = [
        norm
        for item in raw_tipos
        if isinstance(item, dict)
        and (norm := _normalize_tipo_vinculo(item)) is not None
    ]
    recs = [
        norm
        for item in raw_recs
        if isinstance(item, dict)
        and (norm := _normalize_norma_relacionada(item)) is not None
    ]
    tipos.sort(key=lambda t: int(t["id"]))
    recs.sort(key=lambda r: int(r["id"]))
    return {
        "schema_version": RELACIONADAS_SCHEMA_VERSION,
        "fonte": str(raw.get("fonte") or "sapl_normarelacionada"),
        "base_url": str(raw.get("base_url") or "").rstrip("/"),
        "capturado_em": str(raw.get("capturado_em") or "").strip() or None,
        "completo": (raw.get("completo") is True) and len(errors) == 0,
        "tipos_vinculo": tipos,
        "normas_relacionadas": recs,
        "errors": errors,
    }
