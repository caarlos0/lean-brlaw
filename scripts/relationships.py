"""Provenance-first norm relationship tracking and generic revocation records.

Combines narrow explicit-text operative clauses and cached SAPL
``normarelacionada`` / ``tipovinculonormajuridica`` snapshots without merging
provenance or altering LC 95 findings, ``resumo.revogadas``, or Lean theorem
parity.
"""

from __future__ import annotations

import hashlib
import json
from collections.abc import Iterable, Mapping
from pathlib import Path
from typing import Any

from scripts.city_config import CityConfig
from scripts.parse_norma import ParsedNorma, TextSpan
from scripts.sources.sapl import NormaMeta
from scripts.text_utils import normalize_ascii

RELATIONSHIPS_SCHEMA_VERSION = 1

RELATIONSHIP_KINDS = (
    "revoga_integral",
    "revoga_parcial",
    "altera",
    "acrescenta",
    "regulamenta",
    "outro",
)


def _norm_key(tipo_sigla: str, numero: str, ano: int) -> tuple[str, str, int]:
    clean_num = numero.replace(".", "").lstrip("0") or "0"
    return (tipo_sigla.upper(), clean_num, ano)


def _norm_label(meta: NormaMeta) -> str:
    return f"{meta.tipo_sigla} {meta.numero}/{meta.ano}"


def _format_cited_label(tipo_sigla: str, numero: str, ano: int) -> str:
    clean_num = numero.replace(".", "").lstrip("0") or "0"
    return f"{tipo_sigla.upper()} {clean_num}/{ano}"


def _span_dict(span: TextSpan | None) -> dict[str, int] | None:
    if span is None:
        return None
    return {
        "inicio": span.inicio,
        "fim": span.fim,
        "linha_inicio": span.linha_inicio,
        "linha_fim": span.linha_fim,
    }


def _stable_id(prefix: str, parts: Iterable[object]) -> str:
    payload = "\x1f".join("" if p is None else str(p) for p in parts)
    digest = hashlib.sha256(payload.encode("utf-8")).hexdigest()[:12]
    return f"{prefix}_{digest}"


def classify_sapl_tipo_vinculo(tipo_vinculo: Mapping[str, Any] | None) -> str:
    """Map SAPL ``tipovinculonormajuridica`` metadata to a canonical relationship kind."""
    if not isinstance(tipo_vinculo, Mapping):
        return "outro"
    if tipo_vinculo.get("revoga_integralmente") is True:
        return "revoga_integral"
    desc = normalize_ascii(str(tipo_vinculo.get("descricao_ativa") or "")).lower()
    if "revog" in desc:
        if "integral" in desc or "total" in desc:
            return "revoga_integral"
        return "revoga_parcial"
    if "regulament" in desc:
        return "regulamenta"
    if "acrescent" in desc or "inclui" in desc:
        return "acrescenta"
    if "altera" in desc or "modific" in desc or "nova redac" in desc:
        return "altera"
    return "outro"


def _is_int_id(val: object) -> bool:
    return isinstance(val, int) and not isinstance(val, bool)


def _normalize_url(url: str | None) -> str:
    return (url or "").strip().rstrip("/")


def _index_catalog(
    catalog: list[NormaMeta],
) -> tuple[
    dict[int, NormaMeta],
    dict[tuple[str, str, int], NormaMeta | None],
]:
    by_source_id: dict[int, NormaMeta] = {}
    by_key: dict[tuple[str, str, int], NormaMeta | None] = {}
    for meta in catalog:
        by_source_id[meta.source_id] = meta
        key = _norm_key(meta.tipo_sigla, meta.numero, meta.ano)
        if key in by_key:
            # Ambiguous catalog key: never resolve text citations by guessing.
            by_key[key] = None
        else:
            by_key[key] = meta
    return by_source_id, by_key


def build_relationships(
    catalog: list[NormaMeta],
    parsed_by_urn: Mapping[str, ParsedNorma],
    *,
    city: CityConfig | None = None,
    usable_text_source_ids: set[int] | None = None,
    relacionadas: Mapping[str, Any] | None = None,
) -> dict[str, Any]:
    """Build deterministic provenance-separated norm relationships and generic revocations."""
    by_source_id, by_key = _index_catalog(catalog)
    city_slug = city.slug if city is not None else "unknown"
    expected_base_url = (
        city.sapl.base_url if (city is not None and city.sapl is not None) else None
    )

    relationships: list[dict[str, Any]] = []
    generic_revocations: list[dict[str, Any]] = []
    seen_rel_ids: set[str] = set()
    seen_gen_ids: set[str] = set()

    # 1. Explicit-text operative relationships and generic revocation clauses
    norms_with_usable_text = 0
    explicit_rel_count = 0
    sorted_catalog = sorted(catalog, key=lambda m: (m.urn, m.source_id))
    for meta in sorted_catalog:
        if (
            usable_text_source_ids is not None
            and meta.source_id not in usable_text_source_ids
        ):
            continue
        parsed = parsed_by_urn.get(meta.urn)
        if parsed is None:
            continue
        norms_with_usable_text += 1
        src_key = _norm_key(meta.tipo_sigla, meta.numero, meta.ano)
        src_label = _norm_label(meta)

        for rel in parsed.relacoes_texto:
            tgt_key = _norm_key(rel.target_tipo, rel.target_numero, rel.target_ano)
            if tgt_key == src_key:
                continue
            target_meta: NormaMeta | None = None
            resolution_note: str | None = None
            if tgt_key in by_key:
                target_meta = by_key[tgt_key]
                if target_meta is None:
                    resolution_note = "ambiguous_catalog_key"
                elif rel.target_data:
                    catalog_dates = {
                        d
                        for d in (target_meta.data, target_meta.data_publicacao)
                        if isinstance(d, str) and len(d) == 10
                    }
                    if catalog_dates and rel.target_data not in catalog_dates:
                        target_meta = None
                        resolution_note = "date_mismatch"
            if target_meta is not None and target_meta.urn == meta.urn:
                continue

            target_urn = target_meta.urn if target_meta is not None else None
            target_label = (
                _norm_label(target_meta)
                if target_meta is not None
                else _format_cited_label(
                    rel.target_tipo, rel.target_numero, rel.target_ano
                )
            )
            target_id = target_meta.source_id if target_meta is not None else None
            target_resolved = target_meta is not None
            kind = rel.acao if rel.acao in RELATIONSHIP_KINDS else "outro"
            scope = rel.escopo if rel.escopo in ("norma", "dispositivo") else "norma"

            rel_id = _stable_id(
                "rel",
                (
                    "explicit_text",
                    meta.urn,
                    target_urn or target_label,
                    kind,
                    scope,
                    rel.dispositivo,
                ),
            )
            if rel_id in seen_rel_ids:
                continue
            seen_rel_ids.add(rel_id)

            evidence: dict[str, Any] = {
                "trecho": rel.trecho,
                "span": _span_dict(rel.span),
                "from_mixed_generic_clause": bool(rel.from_mixed_generic_clause),
            }
            if rel.target_data:
                evidence["cited_date"] = rel.target_data
            if resolution_note is not None:
                evidence["resolution_note"] = resolution_note

            relationships.append(
                {
                    "id": rel_id,
                    "source_urn": meta.urn,
                    "source_label": src_label,
                    "source_id": meta.source_id,
                    "target_urn": target_urn,
                    "target_label": target_label,
                    "target_id": target_id,
                    "target_resolved": target_resolved,
                    "kind": kind,
                    "scope": scope,
                    "dispositivo": rel.dispositivo,
                    "provenance": "explicit_text",
                    "evidence": evidence,
                }
            )
            explicit_rel_count += 1

        for gen in parsed.clausulas_genericas_relacao:
            span_dict = _span_dict(gen.span)
            gen_id = _stable_id(
                "gen",
                (
                    meta.urn,
                    span_dict["inicio"] if span_dict else "",
                    span_dict["fim"] if span_dict else "",
                    gen.trecho,
                ),
            )
            if gen_id in seen_gen_ids:
                continue
            seen_gen_ids.add(gen_id)
            generic_revocations.append(
                {
                    "id": gen_id,
                    "source_urn": meta.urn,
                    "source_label": src_label,
                    "source_id": meta.source_id,
                    "clause": gen.trecho,
                    "span": span_dict,
                    "provenance": "explicit_text",
                    "has_explicit_named_targets": bool(gen.has_explicit_named_targets),
                    "candidates": [],
                }
            )

    # 2. Cached SAPL normarelacionada snapshot (distinct provenance; never merged)
    sapl_meta: dict[str, Any] = {
        "status": "not_supported" if expected_base_url is None else "not_fetched",
        "base_url": expected_base_url,
        "fetched_at": None,
        "completo": None,
        "tipos_vinculo_count": 0,
        "raw_rows": 0,
        "relations": 0,
        "skipped_rows": 0,
    }

    if expected_base_url is not None and isinstance(relacionadas, Mapping):
        snap_base_url = str(relacionadas.get("base_url") or "")
        sapl_meta["fetched_at"] = relacionadas.get("capturado_em") or relacionadas.get(
            "fetched_at"
        )
        completo = relacionadas.get("completo")
        sapl_meta["completo"] = completo if isinstance(completo, bool) else None
        raw_tipos = relacionadas.get("tipos_vinculo")
        raw_rows = relacionadas.get("normas_relacionadas")
        tipos_list = raw_tipos if isinstance(raw_tipos, list) else []
        rows_list = raw_rows if isinstance(raw_rows, list) else []
        sapl_meta["tipos_vinculo_count"] = len(tipos_list)
        sapl_meta["raw_rows"] = len(rows_list)

        if _normalize_url(snap_base_url) != _normalize_url(expected_base_url):
            sapl_meta["status"] = "source_mismatch"
        elif completo is not True:
            sapl_meta["status"] = "incomplete"
        else:
            sapl_meta["status"] = "loaded"
            tipos_by_id: dict[int, Mapping[str, Any]] = {}
            for tv in tipos_list:
                if isinstance(tv, Mapping) and _is_int_id(tv.get("id")):
                    tipos_by_id[tv["id"]] = tv

            sapl_rel_count = 0
            skipped_rows = 0
            for row in rows_list:
                if not isinstance(row, Mapping):
                    skipped_rows += 1
                    continue
                rec_id = row.get("id")
                principal_id = row.get("norma_principal")
                target_id_raw = row.get("norma_relacionada")
                tipo_vinculo_id = row.get("tipo_vinculo")
                if not (
                    _is_int_id(principal_id)
                    and _is_int_id(target_id_raw)
                    and principal_id != target_id_raw
                ):
                    skipped_rows += 1
                    continue

                src_meta = by_source_id.get(principal_id)
                tgt_meta = by_source_id.get(target_id_raw)
                if src_meta is None and tgt_meta is None:
                    skipped_rows += 1
                    continue

                tv = (
                    tipos_by_id.get(tipo_vinculo_id)
                    if _is_int_id(tipo_vinculo_id)
                    else None
                )
                kind = classify_sapl_tipo_vinculo(tv)
                src_urn = src_meta.urn if src_meta is not None else None
                src_label = (
                    _norm_label(src_meta)
                    if src_meta is not None
                    else f"SAPL #{principal_id}"
                )
                tgt_urn = tgt_meta.urn if tgt_meta is not None else None
                tgt_label = (
                    _norm_label(tgt_meta)
                    if tgt_meta is not None
                    else f"SAPL #{target_id_raw}"
                )

                rel_id = _stable_id(
                    "rel",
                    (
                        "sapl_normarelacionada",
                        rec_id,
                        principal_id,
                        target_id_raw,
                        tipo_vinculo_id,
                    ),
                )
                if rel_id in seen_rel_ids:
                    continue
                seen_rel_ids.add(rel_id)

                evidence = {
                    "sapl_record_id": rec_id,
                    "sapl_tipo_vinculo_id": tipo_vinculo_id,
                    "sapl_sigla": str(tv.get("sigla") or "") if tv else "",
                    "sapl_descricao_ativa": (
                        str(tv.get("descricao_ativa") or "") if tv else ""
                    ),
                    "sapl_descricao_passiva": (
                        str(tv.get("descricao_passiva") or "") if tv else ""
                    ),
                }
                resumo_val = row.get("resumo")
                if isinstance(resumo_val, str) and resumo_val.strip():
                    evidence["sapl_resumo"] = resumo_val.strip()

                relationships.append(
                    {
                        "id": rel_id,
                        "source_urn": src_urn,
                        "source_label": src_label,
                        "source_id": principal_id,
                        "target_urn": tgt_urn,
                        "target_label": tgt_label,
                        "target_id": target_id_raw,
                        "target_resolved": tgt_meta is not None,
                        "kind": kind,
                        "scope": "norma",
                        "dispositivo": "",
                        "provenance": "sapl_normarelacionada",
                        "evidence": evidence,
                    }
                )
                sapl_rel_count += 1

            sapl_meta["relations"] = sapl_rel_count
            sapl_meta["skipped_rows"] = skipped_rows

    relationships.sort(
        key=lambda r: (
            r["source_urn"] or "",
            r["source_id"] or 0,
            r["provenance"],
            r["kind"],
            r["scope"],
            r["target_urn"] or "",
            r["target_label"],
            r["dispositivo"],
            r["id"],
        )
    )
    generic_revocations.sort(
        key=lambda g: (
            g["source_urn"],
            g["source_id"],
            (g["span"]["inicio"] if isinstance(g["span"], dict) else -1),
            g["clause"],
            g["id"],
        )
    )

    by_source = {
        "explicit_text": sum(
            1 for r in relationships if r["provenance"] == "explicit_text"
        ),
        "sapl_normarelacionada": sum(
            1 for r in relationships if r["provenance"] == "sapl_normarelacionada"
        ),
    }
    by_kind = {
        k: sum(1 for r in relationships if r["kind"] == k) for k in RELATIONSHIP_KINDS
    }
    by_scope = {
        "norma": sum(1 for r in relationships if r["scope"] == "norma"),
        "dispositivo": sum(1 for r in relationships if r["scope"] == "dispositivo"),
    }
    resolved_targets = sum(1 for r in relationships if r["target_resolved"])
    unresolved_targets = len(relationships) - resolved_targets
    candidate_conflicts = sum(len(g["candidates"]) for g in generic_revocations)
    generic_with_candidates = sum(1 for g in generic_revocations if g["candidates"])

    return {
        "schema_version": RELATIONSHIPS_SCHEMA_VERSION,
        "city": city_slug,
        "sources": {
            "explicit_text": {
                "status": "evaluated",
                "norms_with_usable_text": norms_with_usable_text,
                "relations": explicit_rel_count,
                "generic_revocations": len(generic_revocations),
            },
            "sapl_normarelacionada": sapl_meta,
        },
        "summary": {
            "total_relationships": len(relationships),
            "by_source": by_source,
            "by_kind": by_kind,
            "by_scope": by_scope,
            "resolved_targets": resolved_targets,
            "unresolved_targets": unresolved_targets,
            "generic_revocations": len(generic_revocations),
            "generic_revocations_with_candidates": generic_with_candidates,
            "candidate_conflicts": candidate_conflicts,
        },
        "relationships": relationships,
        "generic_revocations": generic_revocations,
    }


def write_relationships(report: Mapping[str, Any], out_dir: Path) -> Path:
    """Write deterministic ``relationships.json`` atomically to ``out_dir``."""
    out_dir.mkdir(parents=True, exist_ok=True)
    path = out_dir / "relationships.json"
    tmp_path = out_dir / f".{path.name}.tmp"
    tmp_path.write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )
    tmp_path.replace(path)
    return path
