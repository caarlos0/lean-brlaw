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
from scripts.sources.sapl import SaplConfig

REGISTRY_PATH = Path(__file__).resolve().parents[1] / "config" / "cities.toml"
_SLUG = re.compile(r"[a-z][a-z0-9]*(?:-[a-z0-9]+)*")


def lean_module_prefix_for_slug(slug: str) -> str:
    if not _SLUG.fullmatch(slug):
        raise ValueError(f"Invalid city slug: {slug!r}")
    return "".join(part.capitalize() for part in slug.split("-"))


def is_city_lean_module(stem: str, module_prefix: str) -> bool:
    """Return True when a flat BrLaw/Achados/<stem>.lean module belongs to module_prefix."""
    return (
        stem == module_prefix
        or stem == f"{module_prefix}Faixas"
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
class CityConfig:
    """An active city. Planned entries cannot supply pipeline paths or inputs."""

    slug: str
    status: str
    name: str
    uf: str
    ibge: int
    sapl: SaplConfig
    act_type_ids: tuple[int, ...]
    default_act_type_id: int
    organic_law_source_id: int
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

    def __post_init__(self) -> None:
        if not _SLUG.fullmatch(self.slug):
            raise ValueError(f"Invalid city slug: {self.slug!r}")

    @property
    def lean_module_prefix(self) -> str:
        return lean_module_prefix_for_slug(self.slug)

    def data_dir(self, repo_root: Path) -> Path:
        return repo_root / "data" / self.slug

    def resultados_dir(self, repo_root: Path) -> Path:
        return repo_root / "resultados" / self.slug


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


def _source(raw: dict) -> HistorySource:
    row = _fields(raw, {"name": str, "url": str, "captured_at": str})
    _url(row["url"], "history source")
    if parse_strict_iso_date(row["captured_at"]) is None:
        raise ValueError(f"Invalid captured_at date: {row['captured_at']!r}")
    return HistorySource(**row)


_COMMON = {"status": str, "ibge": int}
_ACTIVE = {
    **_COMMON,
    "name": str,
    "uf": str,
    "adapter": str,
    "sapl": dict,
    "act_type_ids": list,
    "default_act_type_id": int,
    "organic_law_source_id": int,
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


def _active_city(slug: str, raw: dict, config_dir: Path) -> CityConfig:
    row = _fields(raw, _ACTIVE, {"quorum_config": str}).copy()
    if not re.fullmatch(r"[A-Z]{2}", row["uf"]):
        raise ValueError(f"Invalid UF: {row['uf']!r}")
    if row.pop("adapter") != "sapl":
        raise ValueError("Unsupported source adapter; expected sapl")
    if row["hostname"] != f"{slug}.lean.caarlos0.dev":
        raise ValueError(f"Invalid public hostname for {slug}")
    sapl = _fields(
        row["sapl"],
        {
            "base_url": str,
            "estado": str,
            "municipio": str,
            "esfera": str,
            "delay_seconds": float,
        },
    )
    _url(sapl["base_url"], "SAPL base_url", base=True)
    if (
        sapl["esfera"] != "M"
        or not math.isfinite(sapl["delay_seconds"])
        or sapl["delay_seconds"] < 0
    ):
        raise ValueError("Invalid SAPL esfera or delay_seconds")
    row["sapl"] = SaplConfig(**sapl)
    act_types = _unique_values(row["act_type_ids"], int, "act_type_ids")
    if row["default_act_type_id"] not in act_types:
        raise ValueError("default_act_type_id must be in act_type_ids")
    row["act_type_ids"] = act_types
    amendments = _unique_values(
        row["organic_law_amendment_ids"], int, "organic_law_amendment_ids"
    )
    if row["organic_law_source_id"] <= 0 or row["organic_law_source_id"] in amendments:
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


def _load_registry(
    path: Path | None = None,
) -> tuple[str, dict[str, CityConfig], dict[str, Any]]:
    path = path if path is not None else REGISTRY_PATH
    try:
        with path.open("rb") as file:
            raw = tomllib.load(file)
        _fields(raw, {"registry": dict, "cities": dict})
        default = _fields(raw["registry"], {"default_city": str})["default_city"]
        active: dict[str, CityConfig] = {}
        seen_ibge: set[int] = set()
        seen_prefixes: dict[str, str] = {}
        seen_stems: dict[str, tuple[str, str]] = {}
        for key, city in raw["cities"].items():
            try:
                if not _SLUG.fullmatch(key):
                    raise ValueError(f"Invalid city slug: {key!r}")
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
                    _fields(city, _COMMON, {"name": str, "uf": str})
                else:
                    active[key] = _active_city(key, city, path.parent)
            except ValueError as exc:
                raise ValueError(f"cities.{key}: {exc}") from exc
        if default not in active:
            raise ValueError(
                f"registry.default_city must name an active city: {default!r}"
            )
    except (OSError, ValueError) as exc:
        raise ValueError(f"{path}: {exc}") from exc
    return default, active, raw["cities"]


def load_active_cities(*, path: Path | None = None) -> tuple[CityConfig, ...]:
    """Validate the whole registry and return all active cities in registry order."""
    _, active, _ = _load_registry(path)
    return tuple(active.values())


def load_city(slug: str | None = None, *, path: Path | None = None) -> CityConfig:
    """Validate the whole registry and select an active city (default: registry default)."""
    default, active, cities = _load_registry(path)
    selected = default if slug is None else slug
    if selected in active:
        return active[selected]
    if selected in cities:
        raise ValueError(f"City {selected!r} is planned and cannot run the audit")
    raise ValueError(
        f"Unknown city {selected!r}; active cities: {', '.join(sorted(active))}"
    )


def add_city_argument(parser: argparse.ArgumentParser) -> None:
    parser.add_argument("--city", help="City slug (registry default: mcr).")


def select_city(parser: argparse.ArgumentParser, slug: str | None) -> CityConfig:
    try:
        return load_city(slug)
    except ValueError as exc:
        parser.error(str(exc))
