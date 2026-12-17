"""Validated, offline configuration for the municipal audit pipeline."""

from __future__ import annotations

import argparse
import math
import re
import tomllib
from collections.abc import Mapping
from dataclasses import dataclass
from pathlib import Path
from types import MappingProxyType
from typing import Any
from urllib.parse import urlsplit

from scripts.legislaturas import (
    DateOverride,
    Legislatura,
    PrefeitoMandato,
    parse_strict_iso_date,
    validate_legislaturas,
    validate_prefeitos,
)
from scripts.sources.dom_sc import (
    DEFAULT_USER_AGENT as DOM_SC_USER_AGENT,
)
from scripts.sources.dom_sc import (
    CamaraResolucoesConfig,
    DomScConfig,
)
from scripts.sources.google_drive import (
    DEFAULT_USER_AGENT as GOOGLE_DRIVE_USER_AGENT,
)
from scripts.sources.google_drive import (
    DRIVE_VIEW_ORIGIN,
    GoogleDriveConfig,
    GoogleDriveFileOverride,
    GoogleDriveSection,
    is_valid_drive_id,
)
from scripts.sources.mercedes_prefeitura import PrefeituraConfig
from scripts.sources.prefeitura_html import (
    DEFAULT_USER_AGENT as PREFEITURA_HTML_USER_AGENT,
)
from scripts.sources.prefeitura_html import (
    PrefeituraHtmlConfig,
    PrefeituraHtmlSection,
    normalize_norm_number,
)
from scripts.sources.sapl import USER_AGENT as SAPL_USER_AGENT
from scripts.sources.sapl import SaplConfig

REGISTRY_PATH = Path(__file__).resolve().parents[1] / "config" / "cities.toml"
DEFAULT_REPO_URL = "https://github.com/caarlos0/lean-brlaw"
_SLUG = re.compile(r"[a-z][a-z0-9]*(?:-[a-z0-9]+)*")
_RESERVED_SLUGS = frozenset({"hub"})


def _validate_slug(slug: str) -> None:
    if not _SLUG.fullmatch(slug):
        raise ValueError(f"Invalid city slug: {slug!r}")
    if slug in _RESERVED_SLUGS:
        raise ValueError(f"Reserved city slug: {slug!r}")


def lean_module_prefix_for_slug(slug: str) -> str:
    if not _SLUG.fullmatch(slug):
        raise ValueError(f"Invalid city slug: {slug!r}")
    return "".join(part.capitalize() for part in slug.split("-"))


def is_city_faixas_module(stem: str, module_prefix: str) -> bool:
    """Return True when a flat BrLaw/Achados/<stem>.lean module is a fine-witness shard for module_prefix."""
    faixas = f"{module_prefix}Faixas"
    if stem == faixas:
        return True
    split_prefix = f"{faixas}_testemunhos"
    if not stem.startswith(split_prefix):
        return False
    return all(ch in "01" for ch in stem.removeprefix(split_prefix))


def is_city_lean_module(stem: str, module_prefix: str) -> bool:
    """Return True when a flat BrLaw/Achados/<stem>.lean module belongs to module_prefix."""
    return (
        stem == module_prefix
        or is_city_faixas_module(stem, module_prefix)
        or stem == f"{module_prefix}Root"
        or stem.startswith(f"{module_prefix}_")
    )


@dataclass(frozen=True)
class HistorySource:
    name: str
    url: str
    captured_at: str

    def metadata(self) -> dict[str, str]:
        return {"nome": self.name, "url": self.url, "capturado_em": self.captured_at}


@dataclass(frozen=True)
class PlannedCity:
    """A planned municipality registered for display on the hub and city switcher."""

    slug: str
    status: str
    name: str
    uf: str
    ibge: int
    source_label: str
    source_url: str

    def __post_init__(self) -> None:
        _validate_slug(self.slug)


@dataclass(frozen=True)
class CityConfig:
    """An active city. Planned entries cannot supply pipeline paths or inputs."""

    slug: str
    status: str
    name: str
    uf: str
    ibge: int
    source_label: str
    source_url: str
    sapl: SaplConfig | None
    act_type_ids: tuple[int, ...]
    default_act_type_id: int
    organic_law_source_id: int | None
    organic_law_amendment_ids: tuple[int, ...]
    hostname: str
    site_title: str
    site_description: str
    legislature_source: HistorySource
    mayor_source: HistorySource
    prefeito_sources: Mapping[str, str]
    historical_notes: tuple[str, ...]
    legislaturas: tuple[Legislatura, ...]
    prefeitos: tuple[PrefeitoMandato, ...]
    date_overrides: Mapping[int, DateOverride]
    unidentified_period_label: str
    quality_exempt_mixed_case: frozenset[str]
    quality_place_anchors: frozenset[str]
    quorum_config: Path | None
    repo_url: str = DEFAULT_REPO_URL
    adapter: str = "sapl"
    prefeitura: PrefeituraConfig | None = None
    prefeitura_html: PrefeituraHtmlConfig | None = None
    google_drive: GoogleDriveConfig | None = None
    dom_sc: DomScConfig | None = None

    def __post_init__(self) -> None:
        _validate_slug(self.slug)

    @property
    def is_sapl_only(self) -> bool:
        return self.adapter == "sapl"

    @property
    def allowed_source_urls(self) -> tuple[str, ...]:
        urls: list[str] = []
        if self.sapl is not None:
            urls.append(self.sapl.base_url)
        urls.append(self.source_url)
        if self.prefeitura is not None:
            urls.append(self.prefeitura.base_url)
        if self.prefeitura_html is not None:
            urls.append(self.prefeitura_html.base_url)
        if self.google_drive is not None:
            urls.append(DRIVE_VIEW_ORIGIN)
            for section in self.google_drive.sections:
                if section.portal_url not in urls:
                    urls.append(section.portal_url)
        if self.dom_sc is not None:
            for candidate in (self.dom_sc.base_url, self.dom_sc.detail_base_url):
                if candidate not in urls:
                    urls.append(candidate)
            if self.dom_sc.camara_resolucoes is not None:
                for candidate in (
                    self.dom_sc.camara_resolucoes.base_url,
                    *self.dom_sc.camara_resolucoes.attachment_origins,
                ):
                    if candidate not in urls:
                        urls.append(candidate)
        return tuple(urls)

    @property
    def portal_base_url(self) -> str:
        if self.sapl is not None:
            return self.sapl.base_url
        if self.prefeitura_html is not None:
            return self.prefeitura_html.base_url
        if self.dom_sc is not None:
            return self.dom_sc.detail_base_url
        return self.source_url

    @property
    def http_user_agent(self) -> str:
        if self.prefeitura_html is not None:
            return self.prefeitura_html.user_agent
        if self.google_drive is not None:
            return self.google_drive.user_agent
        if self.dom_sc is not None:
            return self.dom_sc.user_agent
        return SAPL_USER_AGENT

    @property
    def site_url(self) -> str:
        return f"https://{self.hostname}/"

    @property
    def proof_base_url(self) -> str:
        return f"{self.repo_url.rstrip('/')}/blob/main/BrLaw/Achados"

    @property
    def lean_module_prefix(self) -> str:
        return lean_module_prefix_for_slug(self.slug)

    def data_dir(self, repo_root: Path) -> Path:
        return repo_root / "data" / self.slug

    def resultados_dir(self, repo_root: Path) -> Path:
        return repo_root / "resultados" / self.slug

    def site_dir(self, repo_root: Path) -> Path:
        return repo_root / "build" / "sites" / self.slug


@dataclass(frozen=True)
class CityRegistry:
    """Validated view of active and planned municipalities from cities.toml."""

    default_city: str
    hub_url: str
    active: Mapping[str, CityConfig]
    planned: Mapping[str, PlannedCity]
    order: tuple[str, ...]

    def active_cities(self) -> tuple[CityConfig, ...]:
        return tuple(self.active.values())

    def planned_cities(self) -> tuple[PlannedCity, ...]:
        return tuple(self.planned.values())


def _fields(
    raw: object, required: dict[str, type], optional: dict[str, type] | None = None
) -> dict[str, Any]:
    if not isinstance(raw, dict):
        raise ValueError("Expected a table")
    schema = required | (optional or {})
    missing = required.keys() - raw.keys()
    extra = raw.keys() - schema.keys()
    if missing or extra:
        raise ValueError(
            f"Missing fields: {sorted(missing)}; unknown fields: {sorted(extra)}"
        )
    for key, value in raw.items():
        expected = schema[key]
        if type(value) is not expected or (
            expected is str and (not value or value.strip() != value)
        ):
            raise ValueError(f"Invalid {key}: expected {expected.__name__}")
    return raw


def _unique_values(values: list, kind: type, field: str) -> tuple:
    for value in values:
        if type(value) is not kind or (
            value <= 0 if kind is int else not value.strip() or value.strip() != value
        ):
            raise ValueError(f"Invalid {field} entry: {value!r}")
    if len(values) != len(set(values)):
        raise ValueError(f"Duplicate {field} entries")
    return tuple(values)


def _url(value: object, field: str, *, base: bool = False) -> str:
    if not isinstance(value, str) or any(ch.isspace() or ord(ch) < 32 for ch in value):
        raise ValueError(f"Invalid URL for {field}: {value!r}")
    try:
        parts = urlsplit(value)
        valid_port = parts.port is None or parts.port > 0
    except ValueError as exc:
        raise ValueError(f"Invalid URL for {field}: {value!r}") from exc
    if (
        parts.scheme not in {"http", "https"}
        or not parts.hostname
        or re.fullmatch(r"[a-zA-Z0-9.-]+", parts.hostname) is None
        or parts.username is not None
        or not valid_port
        or (base and (parts.path or "?" in value or "#" in value))
    ):
        raise ValueError(f"Invalid URL for {field}: {value!r}")
    return value


def _canonical_https_root_url(value: object, field: str) -> str:
    url = _url(value, field)
    host = urlsplit(url).hostname or ""
    if (
        re.fullmatch(
            r"[a-z0-9](?:[a-z0-9-]*[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]*[a-z0-9])?)*",
            host,
        )
        is None
        or url != f"https://{host}/"
    ):
        raise ValueError(f"Invalid canonical HTTPS root URL for {field}: {value!r}")
    return url


def _source(raw: dict) -> HistorySource:
    row = _fields(raw, {"name": str, "url": str, "captured_at": str})
    _url(row["url"], "history source")
    if parse_strict_iso_date(row["captured_at"]) is None:
        raise ValueError(f"Invalid captured_at date: {row['captured_at']!r}")
    return HistorySource(**row)


_COMMON = {
    "status": str,
    "name": str,
    "uf": str,
    "ibge": int,
    "source_label": str,
    "source_url": str,
}
_ACTIVE = {
    **_COMMON,
    "adapter": str,
    "act_type_ids": list,
    "default_act_type_id": int,
    "organic_law_amendment_ids": list,
    "hostname": str,
    "site_title": str,
    "site_description": str,
    "legislature_source": dict,
    "mayor_source": dict,
    "prefeito_sources": dict,
    "historical_notes": list,
    "legislaturas": list,
    "prefeitos": list,
    "date_overrides": list,
    "unidentified_period_label": str,
    "quality_exempt_mixed_case": list,
    "quality_place_anchors": list,
}


def _planned_city(slug: str, raw: dict) -> PlannedCity:
    row = _fields(raw, _COMMON)
    if not re.fullmatch(r"[A-Z]{2}", row["uf"]):
        raise ValueError(f"Invalid UF: {row['uf']!r}")
    _url(row["source_url"], "source_url")
    return PlannedCity(slug=slug, **row)


def _prefeitura_html_config(
    raw: object, act_types: tuple[int, ...]
) -> PrefeituraHtmlConfig:
    cfg = _fields(
        raw,
        {
            "base_url": str,
            "estado": str,
            "municipio": str,
            "esfera": str,
            "delay_seconds": float,
            "sections": list,
        },
        {"user_agent": str},
    )
    _url(cfg["base_url"], "prefeitura_html base_url", base=True)
    if (
        cfg["esfera"] != "M"
        or not math.isfinite(cfg["delay_seconds"])
        or cfg["delay_seconds"] < 0
    ):
        raise ValueError("Invalid prefeitura_html esfera or delay_seconds")
    if not cfg["sections"]:
        raise ValueError("prefeitura_html.sections must be non-empty")
    sections: list[PrefeituraHtmlSection] = []
    for item in cfg["sections"]:
        sec = _fields(
            item,
            {
                "path": str,
                "tipo_id": int,
                "tipo_sigla": str,
                "tipo_descricao": str,
            },
            {"include_numbers": list, "exclude_numbers": list},
        )
        if not sec["path"].startswith("/") or any(
            ch.isspace() or ord(ch) < 32 for ch in sec["path"]
        ):
            raise ValueError(f"Invalid prefeitura_html section path: {sec['path']!r}")
        if sec["tipo_id"] not in act_types:
            raise ValueError(
                f"prefeitura_html section tipo_id {sec['tipo_id']} not in act_type_ids"
            )
        include_nums = tuple(
            normalize_norm_number(n)
            for n in _unique_values(
                sec.get("include_numbers", []), str, "include_numbers"
            )
        )
        exclude_nums = tuple(
            normalize_norm_number(n)
            for n in _unique_values(
                sec.get("exclude_numbers", []), str, "exclude_numbers"
            )
        )
        if set(include_nums) & set(exclude_nums):
            raise ValueError(
                "prefeitura_html section include_numbers and exclude_numbers overlap"
            )
        sections.append(
            PrefeituraHtmlSection(
                path=sec["path"],
                tipo_id=sec["tipo_id"],
                tipo_sigla=sec["tipo_sigla"],
                tipo_descricao=sec["tipo_descricao"],
                include_numbers=include_nums,
                exclude_numbers=exclude_nums,
            )
        )
    return PrefeituraHtmlConfig(
        base_url=cfg["base_url"],
        estado=cfg["estado"],
        municipio=cfg["municipio"],
        sections=tuple(sections),
        esfera=cfg["esfera"],
        delay_seconds=cfg["delay_seconds"],
        user_agent=cfg.get("user_agent", PREFEITURA_HTML_USER_AGENT),
    )


def _google_drive_config(raw: object, act_types: tuple[int, ...]) -> GoogleDriveConfig:
    cfg = _fields(
        raw,
        {
            "estado": str,
            "municipio": str,
            "esfera": str,
            "delay_seconds": float,
            "sections": list,
        },
        {"user_agent": str},
    )
    if (
        cfg["esfera"] != "M"
        or not math.isfinite(cfg["delay_seconds"])
        or cfg["delay_seconds"] < 0
    ):
        raise ValueError("Invalid google_drive esfera or delay_seconds")
    if not cfg["sections"]:
        raise ValueError("google_drive.sections must be non-empty")
    sections: list[GoogleDriveSection] = []
    for item in cfg["sections"]:
        sec = _fields(
            item,
            {
                "folder_id": str,
                "portal_url": str,
                "tipo_id": int,
                "tipo_sigla": str,
                "tipo_descricao": str,
                "filename_prefix": str,
            },
            {
                "descend_year_folders": bool,
                "exclude_file_ids": list,
                "file_overrides": dict,
            },
        )
        if not is_valid_drive_id(sec["folder_id"]):
            raise ValueError(
                f"Invalid google_drive section folder_id: {sec['folder_id']!r}"
            )
        _url(sec["portal_url"], "google_drive section portal_url")
        if sec["tipo_id"] not in act_types:
            raise ValueError(
                f"google_drive section tipo_id {sec['tipo_id']} not in act_type_ids"
            )
        excluded_ids = _unique_values(
            sec.get("exclude_file_ids", []), str, "exclude_file_ids"
        )
        for fid in excluded_ids:
            if not is_valid_drive_id(fid):
                raise ValueError(f"Invalid google_drive exclude_file_id: {fid!r}")
        excluded_set = set(excluded_ids)
        raw_overrides = sec.get("file_overrides", {})
        parsed_overrides: list[tuple[str, GoogleDriveFileOverride]] = []
        for fid, ov_raw in raw_overrides.items():
            if not isinstance(fid, str) or not is_valid_drive_id(fid):
                raise ValueError(f"Invalid google_drive file_overrides id: {fid!r}")
            if fid in excluded_set:
                raise ValueError(
                    f"google_drive file_id {fid!r} cannot be both excluded and overridden"
                )
            ov = _fields(ov_raw, {}, {"numero": str, "ano": int})
            numero = normalize_norm_number(ov["numero"]) if "numero" in ov else None
            ano = ov.get("ano")
            if numero is None and ano is None:
                raise ValueError(
                    f"google_drive file_overrides[{fid!r}] must specify numero and/or ano"
                )
            if ano is not None and not (1900 <= ano <= 2100):
                raise ValueError(
                    f"Invalid google_drive file_overrides[{fid!r}].ano: {ano!r}"
                )
            parsed_overrides.append(
                (fid, GoogleDriveFileOverride(numero=numero, ano=ano))
            )
        sections.append(
            GoogleDriveSection(
                folder_id=sec["folder_id"],
                portal_url=sec["portal_url"],
                tipo_id=sec["tipo_id"],
                tipo_sigla=sec["tipo_sigla"],
                tipo_descricao=sec["tipo_descricao"],
                filename_prefix=sec["filename_prefix"],
                descend_year_folders=sec.get("descend_year_folders", False),
                exclude_file_ids=excluded_ids,
                file_overrides=tuple(parsed_overrides),
            )
        )
    return GoogleDriveConfig(
        estado=cfg["estado"],
        municipio=cfg["municipio"],
        sections=tuple(sections),
        esfera=cfg["esfera"],
        delay_seconds=cfg["delay_seconds"],
        user_agent=cfg.get("user_agent", GOOGLE_DRIVE_USER_AGENT),
    )


def _dom_sc_config(raw: object, act_types: tuple[int, ...]) -> DomScConfig:
    cfg = _fields(
        raw,
        {
            "base_url": str,
            "detail_base_url": str,
            "municipality_id": int,
            "estado": str,
            "municipio": str,
            "esfera": str,
            "years": list,
            "delay_seconds": float,
        },
        {
            "user_agent": str,
            "extra_act_ids": list,
            "exclude_act_ids": list,
            "camara_resolucoes": dict,
        },
    )
    _url(cfg["base_url"], "dom_sc base_url", base=True)
    _url(cfg["detail_base_url"], "dom_sc detail_base_url", base=True)
    if (
        cfg["municipality_id"] <= 0
        or cfg["esfera"] != "M"
        or not math.isfinite(cfg["delay_seconds"])
        or cfg["delay_seconds"] < 0
    ):
        raise ValueError("Invalid dom_sc municipality_id, esfera, or delay_seconds")
    years = _unique_values(cfg["years"], int, "dom_sc.years")
    if not years or any(not (1900 <= y <= 2100) for y in years):
        raise ValueError("dom_sc.years must contain valid 4-digit years")
    extra_ids = _unique_values(
        cfg.get("extra_act_ids", []), int, "dom_sc.extra_act_ids"
    )
    exclude_ids = _unique_values(
        cfg.get("exclude_act_ids", []), int, "dom_sc.exclude_act_ids"
    )
    if set(extra_ids) & set(exclude_ids):
        raise ValueError("dom_sc.extra_act_ids and exclude_act_ids must be disjoint")

    camara_cfg: CamaraResolucoesConfig | None = None
    if "camara_resolucoes" in cfg:
        cam = _fields(
            cfg["camara_resolucoes"],
            {
                "base_url": str,
                "section_path": str,
                "years": list,
                "tipo_id": int,
                "tipo_sigla": str,
                "tipo_descricao": str,
            },
            {
                "source_id_offset": int,
                "attachment_origins": list,
            },
        )
        _url(cam["base_url"], "dom_sc.camara_resolucoes base_url", base=True)
        if not cam["section_path"].startswith("/"):
            raise ValueError(
                "dom_sc.camara_resolucoes.section_path must start with '/'"
            )
        cam_years = _unique_values(cam["years"], int, "dom_sc.camara_resolucoes.years")
        if not cam_years or any(not (1900 <= y <= 2100) for y in cam_years):
            raise ValueError(
                "dom_sc.camara_resolucoes.years must contain valid 4-digit years"
            )
        if cam["tipo_id"] not in act_types:
            raise ValueError(
                f"dom_sc.camara_resolucoes tipo_id {cam['tipo_id']} not in act_type_ids"
            )
        offset = cam.get("source_id_offset", 1_000_000_000)
        if offset <= 0:
            raise ValueError(
                "dom_sc.camara_resolucoes.source_id_offset must be positive"
            )
        origins = tuple(
            _url(origin, "dom_sc.camara_resolucoes attachment_origin", base=True)
            for origin in cam.get(
                "attachment_origins", ["https://www.cloudsoftcam.com.br"]
            )
        )
        camara_cfg = CamaraResolucoesConfig(
            base_url=cam["base_url"],
            section_path=cam["section_path"],
            years=cam_years,
            tipo_id=cam["tipo_id"],
            tipo_sigla=cam["tipo_sigla"],
            tipo_descricao=cam["tipo_descricao"],
            source_id_offset=offset,
            attachment_origins=origins,
        )

    return DomScConfig(
        base_url=cfg["base_url"],
        detail_base_url=cfg["detail_base_url"],
        municipality_id=cfg["municipality_id"],
        estado=cfg["estado"],
        municipio=cfg["municipio"],
        years=years,
        esfera=cfg["esfera"],
        delay_seconds=cfg["delay_seconds"],
        user_agent=cfg.get("user_agent", DOM_SC_USER_AGENT),
        extra_act_ids=extra_ids,
        exclude_act_ids=exclude_ids,
        camara_resolucoes=camara_cfg,
    )


def _active_city(slug: str, raw: dict, config_dir: Path) -> CityConfig:
    row = _fields(
        raw,
        _ACTIVE,
        {
            "organic_law_source_id": int,
            "sapl": dict,
            "prefeitura": dict,
            "prefeitura_html": dict,
            "google_drive": dict,
            "dom_sc": dict,
            "quorum_config": str,
            "repo_url": str,
        },
    ).copy()
    if not re.fullmatch(r"[A-Z]{2}", row["uf"]):
        raise ValueError(f"Invalid UF: {row['uf']!r}")
    _url(row["source_url"], "source_url")
    if "repo_url" in row:
        row["repo_url"] = _url(row["repo_url"], "repo_url").rstrip("/")
    adapter = row["adapter"]
    if adapter not in {
        "sapl",
        "prefeitura_sapl",
        "prefeitura_html",
        "google_drive",
        "dom_sc",
    }:
        raise ValueError(
            "Unsupported source adapter; expected sapl, prefeitura_sapl, prefeitura_html, google_drive, or dom_sc"
        )
    if row["hostname"] != f"{slug}.lean.caarlos0.dev":
        raise ValueError(f"Invalid public hostname for {slug}")
    act_types = _unique_values(row["act_type_ids"], int, "act_type_ids")
    if row["default_act_type_id"] not in act_types:
        raise ValueError("default_act_type_id must be in act_type_ids")
    row["act_type_ids"] = act_types
    if adapter in {"sapl", "prefeitura_sapl"}:
        if (
            "sapl" not in row
            or "prefeitura_html" in row
            or "google_drive" in row
            or "dom_sc" in row
        ):
            raise ValueError(
                f"{adapter} adapter requires [sapl] and forbids [prefeitura_html], [google_drive], and [dom_sc]"
            )
        sapl = _fields(
            row["sapl"],
            {
                "base_url": str,
                "estado": str,
                "municipio": str,
                "esfera": str,
                "delay_seconds": float,
            },
            {"tipo_sigla_aliases": dict, "tipo_id_sigla_aliases": dict},
        ).copy()
        _url(sapl["base_url"], "SAPL base_url", base=True)
        if (
            sapl["esfera"] != "M"
            or not math.isfinite(sapl["delay_seconds"])
            or sapl["delay_seconds"] < 0
        ):
            raise ValueError("Invalid SAPL esfera or delay_seconds")
        raw_aliases = sapl.get("tipo_sigla_aliases") or {}
        aliases: dict[str, str] = {}
        for src_sigla, dst_sigla in raw_aliases.items():
            if (
                not isinstance(src_sigla, str)
                or not src_sigla.strip()
                or not isinstance(dst_sigla, str)
                or not dst_sigla.strip()
            ):
                raise ValueError("SAPL tipo_sigla_aliases must map non-empty strings")
            aliases[src_sigla.strip()] = dst_sigla.strip()
        sapl["tipo_sigla_aliases"] = MappingProxyType(aliases)
        raw_id_aliases = sapl.get("tipo_id_sigla_aliases") or {}
        id_aliases: dict[int, str] = {}
        for src_id, dst_sigla in raw_id_aliases.items():
            if (
                not isinstance(src_id, str)
                or not re.fullmatch(r"[1-9][0-9]*", src_id)
                or not isinstance(dst_sigla, str)
                or not dst_sigla.strip()
            ):
                raise ValueError(
                    "SAPL tipo_id_sigla_aliases must map positive integer strings to non-empty strings"
                )
            tid = int(src_id)
            if tid not in act_types:
                raise ValueError(
                    f"SAPL tipo_id_sigla_aliases key {tid} must be in act_type_ids"
                )
            id_aliases[tid] = dst_sigla.strip()
        sapl["tipo_id_sigla_aliases"] = MappingProxyType(id_aliases)
        row["sapl"] = SaplConfig(**sapl)
        row["prefeitura_html"] = None
        row["google_drive"] = None
        row["dom_sc"] = None
        if adapter == "prefeitura_sapl":
            if "prefeitura" not in row:
                raise ValueError(
                    "adapter='prefeitura_sapl' requires [cities.<slug>.prefeitura]"
                )
            pref = _fields(
                row["prefeitura"],
                {
                    "base_url": str,
                    "catalog_path": str,
                    "category": str,
                    "lc_subcategory_id": int,
                    "delay_seconds": float,
                },
                {"lom_subcategory_id": int},
            )
            _url(pref["base_url"], "Prefeitura base_url", base=True)
            if not pref["catalog_path"].startswith("/"):
                raise ValueError("Prefeitura catalog_path must start with '/'")
            if pref["lc_subcategory_id"] <= 0:
                raise ValueError("Invalid Prefeitura lc_subcategory_id")
            if "lom_subcategory_id" in pref and pref["lom_subcategory_id"] <= 0:
                raise ValueError("Invalid Prefeitura lom_subcategory_id")
            if not math.isfinite(pref["delay_seconds"]) or pref["delay_seconds"] < 0:
                raise ValueError("Invalid Prefeitura delay_seconds")
            row["prefeitura"] = PrefeituraConfig(**pref)
        else:
            if "prefeitura" in row:
                raise ValueError(
                    "prefeitura config is only valid for adapter='prefeitura_sapl'"
                )
            row["prefeitura"] = None
    elif adapter == "prefeitura_html":
        if (
            "prefeitura_html" not in row
            or "sapl" in row
            or "prefeitura" in row
            or "google_drive" in row
            or "dom_sc" in row
        ):
            raise ValueError(
                "prefeitura_html adapter requires [prefeitura_html] and forbids [sapl], [prefeitura], [google_drive], and [dom_sc]"
            )
        row["prefeitura_html"] = _prefeitura_html_config(
            row["prefeitura_html"], act_types
        )
        row["sapl"] = None
        row["prefeitura"] = None
        row["google_drive"] = None
        row["dom_sc"] = None
    elif adapter == "google_drive":
        if (
            "google_drive" not in row
            or "sapl" in row
            or "prefeitura" in row
            or "prefeitura_html" in row
            or "dom_sc" in row
        ):
            raise ValueError(
                "google_drive adapter requires [google_drive] and forbids [sapl], [prefeitura], [prefeitura_html], and [dom_sc]"
            )
        row["google_drive"] = _google_drive_config(row["google_drive"], act_types)
        row["sapl"] = None
        row["prefeitura"] = None
        row["prefeitura_html"] = None
        row["dom_sc"] = None
    else:
        if (
            "dom_sc" not in row
            or "sapl" in row
            or "prefeitura" in row
            or "prefeitura_html" in row
            or "google_drive" in row
        ):
            raise ValueError(
                "dom_sc adapter requires [dom_sc] and forbids [sapl], [prefeitura], [prefeitura_html], and [google_drive]"
            )
        row["dom_sc"] = _dom_sc_config(row["dom_sc"], act_types)
        row["sapl"] = None
        row["prefeitura"] = None
        row["prefeitura_html"] = None
        row["google_drive"] = None
    amendments = _unique_values(
        row["organic_law_amendment_ids"], int, "organic_law_amendment_ids"
    )
    organic_id = row.setdefault("organic_law_source_id", None)
    if organic_id is not None and (organic_id <= 0 or organic_id in amendments):
        raise ValueError("Invalid or duplicate organic_law_source_id")
    row["organic_law_amendment_ids"] = amendments

    dates = {"data_inicio": str, "data_fim": str}
    legislaturas = tuple(
        Legislatura(**_fields(item, dates | {"numero": int}))
        for item in row["legislaturas"]
    )
    sources = {
        key: _url(url, f"prefeito_sources.{key}")
        for key, url in row["prefeito_sources"].items()
    }
    prefeitos = []
    for item in row["prefeitos"]:
        mayor = _fields(item, dates | {"nome": str, "tipo": str, "fontes": list}).copy()
        mayor["fontes"] = _unique_values(mayor["fontes"], str, "mayor fontes")
        if unknown := set(mayor["fontes"]) - sources.keys():
            raise ValueError(f"Unknown mayor source keys: {sorted(unknown)}")
        prefeitos.append(PrefeitoMandato(**mayor))

    overrides: dict[int, DateOverride] = {}
    for item in row["date_overrides"]:
        override = DateOverride(
            **_fields(
                item,
                {
                    "source_id": int,
                    "norma": str,
                    "data_catalogo": str,
                    "data_efetiva": str,
                    "motivo": str,
                    "url_norma": str,
                },
            )
        )
        if override.source_id in overrides:
            raise ValueError(f"Duplicate override source_id: {override.source_id}")
        _url(override.url_norma, "url_norma")
        overrides[override.source_id] = override
    validate_legislaturas(legislaturas, overrides)
    validate_prefeitos(prefeitos)

    quorum = row.get("quorum_config")
    anchors = _unique_values(row["quality_place_anchors"], str, "quality_place_anchors")
    if any(re.fullmatch(r"[a-z]+", word) is None for word in anchors):
        raise ValueError("quality_place_anchors must be lowercase ASCII words")
    if quorum is not None and not re.fullmatch(
        r"[a-zA-Z0-9_][a-zA-Z0-9_.-]*\.json", quorum
    ):
        raise ValueError("quorum_config must name a JSON file next to the registry")
    row.update(
        legislature_source=_source(row["legislature_source"]),
        mayor_source=_source(row["mayor_source"]),
        prefeito_sources=MappingProxyType(sources),
        historical_notes=_unique_values(
            row["historical_notes"], str, "historical_notes"
        ),
        legislaturas=legislaturas,
        prefeitos=tuple(prefeitos),
        date_overrides=MappingProxyType(overrides),
        quality_exempt_mixed_case=frozenset(
            _unique_values(
                row["quality_exempt_mixed_case"], str, "quality_exempt_mixed_case"
            )
        ),
        quality_place_anchors=frozenset(anchors),
        quorum_config=config_dir / quorum if quorum is not None else None,
    )
    return CityConfig(slug=slug, **row)


def load_registry(*, path: Path | None = None) -> CityRegistry:
    """Validate and return the full registry of active and planned cities."""
    path = path if path is not None else REGISTRY_PATH
    try:
        with path.open("rb") as file:
            raw = tomllib.load(file)
        _fields(raw, {"registry": dict, "cities": dict})
        reg_meta = _fields(raw["registry"], {"default_city": str, "hub_url": str})
        default = reg_meta["default_city"]
        hub_url = _canonical_https_root_url(reg_meta["hub_url"], "registry.hub_url")
        active: dict[str, CityConfig] = {}
        planned: dict[str, PlannedCity] = {}
        order: list[str] = []
        seen_ibge: set[int] = set()
        seen_prefixes: dict[str, str] = {}
        seen_stems: dict[str, tuple[str, str]] = {}
        for key, city in raw["cities"].items():
            try:
                _validate_slug(key)
                prefix = lean_module_prefix_for_slug(key)
                prefix_key = prefix.lower()
                if prefix_key in seen_prefixes:
                    raise ValueError(
                        f"Duplicate Lean module prefix {prefix!r} (conflicts with {seen_prefixes[prefix_key]!r})"
                    )
                reserved_stems = (prefix, f"{prefix}Faixas", f"{prefix}Root")
                for stem in reserved_stems:
                    stem_key = stem.lower()
                    if stem_key in seen_stems:
                        other_slug, other_stem = seen_stems[stem_key]
                        raise ValueError(
                            f"Lean module prefix {prefix!r} collides with {other_slug!r} ({other_stem!r})"
                        )
                seen_prefixes[prefix_key] = key
                for stem in reserved_stems:
                    seen_stems[stem.lower()] = (key, stem)
                if not isinstance(city, dict) or city.get("status") not in (
                    "active",
                    "planned",
                ):
                    raise ValueError("status must be active or planned")
                ibge = city.get("ibge")
                if type(ibge) is not int or not 1_000_000 <= ibge < 6_000_000:
                    raise ValueError("ibge must be a seven-digit integer")
                if ibge in seen_ibge:
                    raise ValueError(f"Duplicate IBGE code: {ibge}")
                seen_ibge.add(ibge)
                if city["status"] == "planned":
                    planned[key] = _planned_city(key, city)
                else:
                    active[key] = _active_city(key, city, path.parent)
                order.append(key)
            except ValueError as exc:
                raise ValueError(f"cities.{key}: {exc}") from exc
        if default not in active:
            raise ValueError(
                f"registry.default_city must name an active city: {default!r}"
            )
    except (OSError, ValueError) as exc:
        raise ValueError(f"{path}: {exc}") from exc

    return CityRegistry(
        default_city=default,
        hub_url=hub_url,
        active=MappingProxyType(active),
        planned=MappingProxyType(planned),
        order=tuple(order),
    )


def city_from_registry(registry: CityRegistry, slug: str | None = None) -> CityConfig:
    """Select an active city from an already-validated registry."""
    selected = registry.default_city if slug is None else slug
    if selected in registry.active:
        return registry.active[selected]
    if selected in registry.planned:
        raise ValueError(f"City {selected!r} is planned and cannot run the audit")
    raise ValueError(
        f"Unknown city {selected!r}; active cities: {', '.join(sorted(registry.active))}"
    )


def load_active_cities(*, path: Path | None = None) -> tuple[CityConfig, ...]:
    """Validate the whole registry and return all active cities in registry order."""
    return tuple(load_registry(path=path).active.values())


def load_city(slug: str | None = None, *, path: Path | None = None) -> CityConfig:
    """Validate the whole registry and select an active city (default: registry default)."""
    return city_from_registry(load_registry(path=path), slug)


def add_city_argument(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--city", help="City slug (registry default: mcr).")


def select_city(parser: argparse.ArgumentParser, slug: str | None) -> CityConfig:
    try:
        return load_city(slug)
    except ValueError as exc:
        parser.error(str(exc))
