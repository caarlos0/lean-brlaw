"""Wave 0 disposition ledger, dry fail-closed diagnostic table, and JSON/Lean parity checks."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from collections import Counter
from pathlib import Path

from scripts.analyze import MAX_RECORTE_CODEPOINTS, MAX_RECORTE_LINES
from scripts.city_config import is_city_faixas_module, is_city_lean_module
from scripts.gen_lean import _RULE_ONLY_FAMILY, VERIFIED_CATEGORIES

SCHEMA_VERSION = 1

VALID_DISPOSITIONS = frozenset(
    {
        "pending_upgrade",
        "proved_as_stated",
        "proved_narrower_claim",
        "corrected_false_positive",
        "blocked_on_source",
    }
)

DIAGNOSTIC_CAUSES: tuple[str, ...] = (
    "no_span_or_boundary",
    "over_budget",
    "ambiguous_heading_or_clause",
    "wrong_scope",
    "historic_or_source_mismatch",
    "no_evidence_checker",
)

_STRUCTURAL_DUP_OR_COEX_CATEGORIES = frozenset(
    {
        "numeracao_duplicada",
        "paragrafo_duplicado",
        "inciso_duplicado",
        "alinea_duplicada",
        "paragrafo_unico_com_numerado",
    }
)

_STRUCTURAL_GAP_OR_LONE_CATEGORIES = frozenset(
    {
        "salto_numeracao_artigo",
        "salto_numeracao_paragrafo",
        "salto_numeracao_inciso",
        "salto_numeracao_alinea",
        "paragrafo_unico_numerado",
    }
)

_STRUCTURAL_CATEGORIES = (
    _STRUCTURAL_DUP_OR_COEX_CATEGORIES | _STRUCTURAL_GAP_OR_LONE_CATEGORIES
)

_HISTORIC_OR_SOURCE_MISMATCH_MOTIVOS = frozenset(
    {
        "cabecalho_consolidado_sem_clausula_operativa",
        "citacao_nao_decodificavel_ou_conflito_data",
        "chave_catalogo_ambigua",
        "catalogo_incompleto_ou_invalido",
        "data_desconhecida",
        "data_invalida",
        "revogada_apos_corte",
        "emissor_invalido",
        "marcador_inline_sem_data",
        "votacao_sem_id_unico",
        "config_quorum_ausente",
        "materia_invalida",
    }
)

_AMBIGUOUS_CLAUSE_OR_HEADING_MOTIVOS = frozenset(
    {
        "clausula_revogacao_nao_decodificavel",
        "clausula_revogacao_artigo_nao_decodificavel",
        "cabecalho_artigo_nao_decodificavel",
    }
)

_WRONG_SCOPE_MOTIVOS = frozenset({"auto_remissao"})

_NO_SPAN_OR_BOUNDARY_MOTIVOS = frozenset({"ausencia_sem_cobertura_integral_no_kernel"})

_RE_AMENDMENT_ELLIPSIS = re.compile(r"(?:\(\.{3}\)|\.\.\.|…)\s*$")
_RE_TRAILING_QUOTE = re.compile(r'["”]\s*$')
_RE_WRAPPED_PAR_UNICO = re.compile(
    r"^\s*par[áa]grafo\s+[úu]nico\s*(?:,|\be\b|\.\s*$)", re.IGNORECASE
)

_PUBLIC_THEOREM_RE = re.compile(r"^theorem\s+([A-Za-z_][A-Za-z0-9_']*)\b")
_TOPLEVEL_DECL_RE = re.compile(
    r"^(?:(?:private|protected|noncomputable|partial|unsafe|local|scoped)\s+)*"
    r"(?:theorem|lemma|def|abbrev|structure|inductive|class|instance|axiom|example|"
    r"namespace|end|section|import|open|variable|set_option)\b"
)
_VERIFIED_RESULT_HEAD_RE = re.compile(
    r"^(?:BrLaw\.Evidencia\.[A-Za-z0-9_]+Confere|BrLaw\.Quorum\.QuorumInsuficienteConfere)$"
)
_RULE_ONLY_RESULT_HEAD = "BrLaw.Evidencia.RegraSobreDadosExtraidos"


def target_wave_for_item(item: dict) -> str:
    """Map a `nao_verificada` finding to its planned upgrade wave and issue."""
    cat = str(item.get("categoria") or "")
    motivo = str(item.get("extracao_motivo") or "")
    if cat in _STRUCTURAL_DUP_OR_COEX_CATEGORIES:
        return "wave1_issue2"
    if cat in _STRUCTURAL_GAP_OR_LONE_CATEGORIES:
        return "wave1_issue3"
    if cat == "remissao_norma_revogada":
        if motivo == "clausula_revogacao_nao_decodificavel":
            return "wave2_issue4"
        return "wave2_issue5"
    if cat == "revogacao_duplicada":
        return "wave2_issue4"
    if cat == "credito_adicional_sem_fonte_ou_ilimitado":
        payload = item.get("payload") or {}
        fonte = payload.get("fonte")
        teto = payload.get("teto_centavos")
        cobertura = payload.get("cobertura_centavos")
        if (
            (
                fonte == "art43Especificada"
                and teto is not None
                and cobertura is not None
            )
            or (fonte == "delegadaDecreto" and teto is not None)
            or fonte == "dotacaoGenerica"
        ):
            return "wave3_issue6"
        return "wave3_issue7"
    if cat in _RULE_ONLY_FAMILY:
        return "wave4_unscheduled"
    return "unassigned"


def _same_snapshot_span_envelope(text_evs: list[dict]) -> tuple[int, int] | None:
    """Return lower-bound (char_span, line_span) when all text spans share one snapshot."""
    if not text_evs:
        return None
    snapshots = {(ev.get("snapshot") or "", ev.get("sha256") or "") for ev in text_evs}
    if len(snapshots) != 1:
        return None
    starts = [ev.get("inicio") for ev in text_evs]
    ends = [ev.get("fim") for ev in text_evs]
    if not all(isinstance(v, int) for v in starts + ends):
        return None
    char_span = max(ends) - min(starts)
    line_starts = [ev.get("linha_inicio") for ev in text_evs]
    line_ends = [ev.get("linha_fim") for ev in text_evs]
    if all(isinstance(v, int) for v in line_starts + line_ends):
        line_span = max(line_ends) - min(line_starts) + 1
    else:
        line_span = 0
    return char_span, line_span


def _has_wrong_scope_marker(text_evs: list[dict]) -> bool:
    for ev in text_evs:
        trecho = str(ev.get("trecho_exato") or "")
        first_line = trecho.splitlines()[0].strip() if trecho else ""
        if (
            _RE_AMENDMENT_ELLIPSIS.search(first_line)
            or _RE_TRAILING_QUOTE.search(first_line)
            or _RE_WRAPPED_PAR_UNICO.search(first_line)
        ):
            return True
    return False


def classify_fail_closed_cause(item: dict) -> str:
    """Infer a dry fail-closed diagnostic cause from a published `nao_verificada` row.

    Envelopes computed from published excerpts are lower bounds over spans sharing one
    snapshot; full source re-scanning happens in Waves 1-3 when raw texts are present.
    """
    cat = str(item.get("categoria") or "")
    motivo = str(item.get("extracao_motivo") or "")

    if cat in _RULE_ONLY_FAMILY or cat not in VERIFIED_CATEGORIES:
        return "no_evidence_checker"

    if motivo in _HISTORIC_OR_SOURCE_MISMATCH_MOTIVOS:
        return "historic_or_source_mismatch"

    if motivo in _AMBIGUOUS_CLAUSE_OR_HEADING_MOTIVOS:
        return "ambiguous_heading_or_clause"

    if motivo in _WRONG_SCOPE_MOTIVOS:
        return "wrong_scope"

    if motivo in _NO_SPAN_OR_BOUNDARY_MOTIVOS:
        return "no_span_or_boundary"

    evidencias = item.get("evidencias") or []
    text_evs = [ev for ev in evidencias if ev.get("tipo_fonte") == "texto_extraido"]
    if not text_evs:
        return "no_span_or_boundary"

    if cat in _STRUCTURAL_CATEGORIES:
        envelope = _same_snapshot_span_envelope(text_evs)
        if envelope is not None:
            char_span, line_span = envelope
            if char_span > MAX_RECORTE_CODEPOINTS or line_span > MAX_RECORTE_LINES:
                return "over_budget"

        has_recorte = any(ev.get("papel") == "recorte_estrutural" for ev in text_evs)
        if not has_recorte and (cat == "paragrafo_unico_numerado" or len(text_evs) < 2):
            return "no_span_or_boundary"

        if _has_wrong_scope_marker(text_evs):
            return "wrong_scope"

        return "ambiguous_heading_or_clause"

    return "ambiguous_heading_or_clause"


def summarize_diagnostic_table(
    achados: list[dict],
) -> dict[str, dict[str, int]]:
    """Aggregate `nao_verificada` rows into a sorted `{categoria: {cause: count}}` matrix."""
    counts: dict[str, Counter[str]] = {}
    for item in achados:
        if item.get("extracao") == "verificada_no_kernel":
            continue
        cat = str(item.get("categoria") or "")
        cause = classify_fail_closed_cause(item)
        counts.setdefault(cat, Counter())[cause] += 1
    return {
        cat: {cause: counts[cat].get(cause, 0) for cause in DIAGNOSTIC_CAUSES}
        for cat in sorted(counts)
    }


def format_diagnostic_table(achados: list[dict]) -> str:
    """Format a concise dry diagnostic table (category x inferred fail-closed cause)."""
    matrix = summarize_diagnostic_table(achados)
    short_headers = {
        "no_span_or_boundary": "no_span",
        "over_budget": "over_bud",
        "ambiguous_heading_or_clause": "ambig_hd",
        "wrong_scope": "bad_scope",
        "historic_or_source_mismatch": "src_mism",
        "no_evidence_checker": "no_check",
    }
    cat_width = max([len("categoria"), len("TOTAL"), *(len(cat) for cat in matrix)])
    col_widths = {
        cause: max(len(short_headers[cause]), 5) for cause in DIAGNOSTIC_CAUSES
    }

    header_parts = [f"{'categoria':<{cat_width}}"]
    for cause in DIAGNOSTIC_CAUSES:
        header_parts.append(f"{short_headers[cause]:>{col_widths[cause]}}")
    header_parts.append(f"{'total':>6}")
    header = "  ".join(header_parts)
    sep = "-" * len(header)

    lines = [
        "Dry fail-closed diagnostic table (snapshot-inferred causes):",
        header,
        sep,
    ]
    col_totals = Counter[str]()
    grand_total = 0
    for cat, row in matrix.items():
        row_total = sum(row.values())
        grand_total += row_total
        parts = [f"{cat:<{cat_width}}"]
        for cause in DIAGNOSTIC_CAUSES:
            n = row[cause]
            col_totals[cause] += n
            parts.append(f"{n:>{col_widths[cause]}}")
        parts.append(f"{row_total:>6}")
        lines.append("  ".join(parts))

    lines.append(sep)
    total_parts = [f"{'TOTAL':<{cat_width}}"]
    for cause in DIAGNOSTIC_CAUSES:
        total_parts.append(f"{col_totals[cause]:>{col_widths[cause]}}")
    total_parts.append(f"{grand_total:>6}")
    lines.append("  ".join(total_parts))
    return "\n".join(lines)


def build_ledger_from_achados(achados: list[dict], *, city: str = "mcr") -> dict:
    """Build the frozen Wave 0 disposition ledger from a city's `achados.json`."""
    all_categories = sorted({str(item["categoria"]) for item in achados})
    verified_by_cat: dict[str, list[str]] = {cat: [] for cat in all_categories}
    nao_verificada_entries: list[dict] = []
    seen_ids: set[str] = set()

    for item in achados:
        item_id = str(item["id"])
        if item_id in seen_ids:
            raise ValueError(f"Duplicate finding ID in achados: {item_id!r}")
        seen_ids.add(item_id)
        cat = str(item["categoria"])
        extracao = str(item.get("extracao") or "nao_verificada")
        if extracao == "verificada_no_kernel":
            verified_by_cat[cat].append(item_id)
        elif extracao == "nao_verificada":
            nao_verificada_entries.append(
                {
                    "artigo": int(item.get("artigo", 0)),
                    "blocked_source": None,
                    "categoria": cat,
                    "correction_reason": None,
                    "disposition": "pending_upgrade",
                    "extracao_motivo": str(item.get("extracao_motivo") or ""),
                    "id": item_id,
                    "narrower_claim_mapping": None,
                    "norma_origem": str(item.get("norma_origem") or ""),
                    "paragrafo": int(item.get("paragrafo", 0)),
                    "payload": item.get("payload") or {},
                    "proved_successor_id": None,
                    "target_wave": target_wave_for_item(item),
                    "teorema": str(item.get("teorema") or ""),
                    "urn_alvo": str(item.get("urn_alvo") or ""),
                    "urn_origem": str(item.get("urn_origem") or ""),
                }
            )
        else:
            raise ValueError(
                f"Unsupported extracao {extracao!r} for finding {item_id!r}"
            )

    for cat in all_categories:
        verified_by_cat[cat].sort()
    nao_verificada_entries.sort(key=lambda e: (e["categoria"], e["id"]))

    baseline_counts = {cat: len(verified_by_cat[cat]) for cat in all_categories}
    verified_total = sum(baseline_counts.values())
    nao_verificada_total = len(nao_verificada_entries)

    return {
        "baseline_verificada_counts": baseline_counts,
        "baseline_verificada_ids": {
            cat: ids for cat, ids in verified_by_cat.items() if ids
        },
        "city": city,
        "nao_verificada_entries": nao_verificada_entries,
        "schema_version": SCHEMA_VERSION,
        "snapshot_totals": {
            "nao_verificada": nao_verificada_total,
            "total": len(achados),
            "verificada_no_kernel": verified_total,
        },
    }


def serialize_ledger(ledger: dict) -> str:
    """Serialize a ledger deterministically for clean future wave diffs."""
    return json.dumps(ledger, ensure_ascii=False, indent=2, sort_keys=True) + "\n"


def _non_empty_str(value: object) -> bool:
    return isinstance(value, str) and bool(value.strip())


_DISPOSITION_EXTRA_FIELDS = (
    "proved_successor_id",
    "narrower_claim_mapping",
    "correction_reason",
    "blocked_source",
)

_MUTABLE_ENTRY_FIELDS = frozenset({"disposition", *_DISPOSITION_EXTRA_FIELDS})


def ledger_immutable_digest(ledger: dict) -> str:
    """Return a SHA-256 hex digest over all immutable baseline and frozen entry fields."""
    entries = ledger.get("nao_verificada_entries") or []
    frozen_entries = [
        {k: v for k, v in entry.items() if k not in _MUTABLE_ENTRY_FIELDS}
        for entry in entries
    ]
    frozen_entries.sort(
        key=lambda e: (str(e.get("categoria") or ""), str(e.get("id") or ""))
    )
    canonical = json.dumps(
        {
            "baseline_verificada_counts": ledger.get("baseline_verificada_counts"),
            "baseline_verificada_ids": ledger.get("baseline_verificada_ids"),
            "city": ledger.get("city"),
            "nao_verificada_entries": frozen_entries,
            "schema_version": ledger.get("schema_version"),
            "snapshot_totals": ledger.get("snapshot_totals"),
        },
        ensure_ascii=False,
        sort_keys=True,
        separators=(",", ":"),
    )
    return hashlib.sha256(canonical.encode("utf-8")).hexdigest()


def _check_unused_disposition_fields(
    entry: dict, entry_id: str, disposition: str, *, allowed: frozenset[str]
) -> list[str]:
    return [
        f"{disposition} entry {entry_id} must not set {field_name}"
        for field_name in _DISPOSITION_EXTRA_FIELDS
        if field_name not in allowed and entry.get(field_name) is not None
    ]


def validate_disposition_ledger(
    ledger: dict,
    achados: list[dict],
    resumo: dict | None = None,
) -> list[str]:
    """Validate a disposition ledger against live `achados.json` and optional `resumo.json`.

    Returns a list of violation descriptions; an empty list means all gates passed.
    """
    errors: list[str] = []

    if ledger.get("schema_version") != SCHEMA_VERSION:
        errors.append(
            f"Unsupported ledger schema_version: {ledger.get('schema_version')!r}"
        )

    baseline_counts = ledger.get("baseline_verificada_counts")
    baseline_ids_by_cat = ledger.get("baseline_verificada_ids")
    entries = ledger.get("nao_verificada_entries")
    if (
        not isinstance(baseline_counts, dict)
        or not isinstance(baseline_ids_by_cat, dict)
        or not isinstance(entries, list)
    ):
        return [*errors, "Ledger missing required top-level structures"]

    # 1. Verify live achados ID uniqueness and valid extracao modes before indexing.
    live_by_id: dict[str, dict] = {}
    live_verified_counts: Counter[str] = Counter()
    live_nao_verificada_ids: set[str] = set()
    for item in achados:
        item_id = item.get("id")
        if not _non_empty_str(item_id):
            errors.append(f"Live finding missing valid id: {item!r}")
            continue
        assert isinstance(item_id, str)
        if item_id in live_by_id:
            errors.append(f"Duplicate live finding id: {item_id}")
            continue
        live_by_id[item_id] = item
        extracao = item.get("extracao")
        if extracao == "verificada_no_kernel":
            live_verified_counts[str(item.get("categoria") or "")] += 1
        elif extracao == "nao_verificada":
            live_nao_verificada_ids.add(item_id)
        else:
            errors.append(f"Live finding {item_id} has invalid extracao={extracao!r}")

    # 2. Verify frozen baseline membership uniqueness and consistency before checks.
    baseline_id_to_cat: dict[str, str] = {}
    for cat, ids in baseline_ids_by_cat.items():
        if not isinstance(ids, list):
            errors.append(f"baseline_verificada_ids[{cat!r}] must be a list")
            continue
        if cat not in baseline_counts:
            errors.append(
                f"baseline_verificada_ids[{cat!r}] missing from baseline_verificada_counts"
            )
        for bid in ids:
            if not _non_empty_str(bid):
                errors.append(f"Invalid baseline id {bid!r} in category {cat!r}")
                continue
            assert isinstance(bid, str)
            if bid in baseline_id_to_cat:
                errors.append(f"Duplicate baseline verified id in ledger: {bid}")
                continue
            baseline_id_to_cat[bid] = cat

    for cat, expected_floor in baseline_counts.items():
        if (
            not isinstance(expected_floor, int)
            or isinstance(expected_floor, bool)
            or expected_floor < 0
        ):
            errors.append(
                f"baseline_verificada_counts[{cat!r}]={expected_floor!r} must be a non-negative int"
            )
            continue
        actual_ids = baseline_ids_by_cat.get(cat, [])
        if isinstance(actual_ids, list) and expected_floor != len(actual_ids):
            errors.append(
                f"baseline_verificada_counts[{cat!r}]={expected_floor} != {len(actual_ids)} IDs"
            )
        if live_verified_counts[cat] < expected_floor:
            errors.append(
                f"Baseline verificada_no_kernel count regression in {cat}: "
                f"{live_verified_counts[cat]} < {expected_floor}"
            )

    # 3. Verify every frozen baseline verified ID still exists and stays verificada_no_kernel.
    for bid, expected_cat in sorted(baseline_id_to_cat.items()):
        live = live_by_id.get(bid)
        if live is None:
            errors.append(
                f"Baseline verificada_no_kernel finding missing: {bid} ({expected_cat})"
            )
            continue
        if live.get("extracao") != "verificada_no_kernel":
            errors.append(
                f"Baseline finding {bid} ({expected_cat}) regressed to extracao={live.get('extracao')!r}"
            )
        if live.get("categoria") != expected_cat:
            errors.append(
                f"Baseline finding {bid} changed category: "
                f"{expected_cat!r} -> {live.get('categoria')!r}"
            )

    # 4. Verify frozen nao_verificada entries: uniqueness, disjointness, and transitions.
    ledger_nao_ids: set[str] = set()
    valid_entries: list[tuple[str, dict]] = []
    for entry in entries:
        if not isinstance(entry, dict):
            errors.append(f"Non-object entry in nao_verificada_entries: {entry!r}")
            continue
        entry_id = entry.get("id")
        if not _non_empty_str(entry_id):
            errors.append(f"Ledger entry missing valid id: {entry!r}")
            continue
        assert isinstance(entry_id, str)
        if entry_id in ledger_nao_ids:
            errors.append(f"Duplicate id in nao_verificada_entries: {entry_id}")
            continue
        ledger_nao_ids.add(entry_id)

        if entry_id in baseline_id_to_cat:
            errors.append(
                f"ID {entry_id} appears in both baseline_verificada_ids and nao_verificada_entries"
            )
        valid_entries.append((entry_id, entry))

    frozen_original_ids = set(baseline_id_to_cat) | ledger_nao_ids
    successor_claims: dict[str, list[tuple[str, str, bool]]] = {}

    for entry_id, entry in valid_entries:
        orig_cat = str(entry.get("categoria") or "")
        disposition = entry.get("disposition")
        if disposition not in VALID_DISPOSITIONS:
            errors.append(f"Entry {entry_id} has invalid disposition {disposition!r}")
            continue

        live_orig = live_by_id.get(entry_id)

        if disposition == "pending_upgrade":
            errors.extend(
                _check_unused_disposition_fields(
                    entry, entry_id, disposition, allowed=frozenset()
                )
            )
            if live_orig is None:
                errors.append(
                    f"pending_upgrade entry {entry_id} ({orig_cat}) disappeared silently from achados"
                )
            elif live_orig.get("extracao") != "nao_verificada":
                errors.append(
                    f"pending_upgrade entry {entry_id} ({orig_cat}) transitioned to "
                    f"{live_orig.get('extracao')!r} without updating disposition"
                )
            elif live_orig.get("categoria") != orig_cat:
                errors.append(
                    f"pending_upgrade entry {entry_id} changed category "
                    f"{orig_cat!r} -> {live_orig.get('categoria')!r}"
                )

        elif disposition == "proved_as_stated":
            errors.extend(
                _check_unused_disposition_fields(
                    entry,
                    entry_id,
                    disposition,
                    allowed=frozenset({"proved_successor_id"}),
                )
            )
            succ_id = entry.get("proved_successor_id")
            if not _non_empty_str(succ_id):
                errors.append(
                    f"proved_as_stated entry {entry_id} requires non-empty proved_successor_id"
                )
                continue
            assert isinstance(succ_id, str)
            if succ_id in frozen_original_ids:
                errors.append(
                    f"proved_as_stated entry {entry_id} cannot reuse frozen original id {succ_id}"
                )
            successor_claims.setdefault(succ_id, []).append(
                (entry_id, disposition, False)
            )

            if live_orig is not None:
                errors.append(
                    f"proved_as_stated entry {entry_id} still has stale original row in achados"
                )
            succ = live_by_id.get(succ_id)
            if succ is None:
                errors.append(
                    f"proved_as_stated entry {entry_id} successor {succ_id} not found in achados"
                )
            else:
                if succ.get("extracao") != "verificada_no_kernel":
                    errors.append(
                        f"proved_as_stated entry {entry_id} successor {succ_id} has "
                        f"extracao={succ.get('extracao')!r}, expected 'verificada_no_kernel'"
                    )
                if succ.get("categoria") != orig_cat:
                    errors.append(
                        f"proved_as_stated entry {entry_id} successor {succ_id} changed category "
                        f"{orig_cat!r} -> {succ.get('categoria')!r}"
                    )
                for loc_field in (
                    "urn_origem",
                    "urn_alvo",
                    "artigo",
                    "paragrafo",
                    "payload",
                ):
                    if loc_field in entry and succ.get(loc_field) != entry.get(
                        loc_field
                    ):
                        errors.append(
                            f"proved_as_stated entry {entry_id} successor {succ_id} changed "
                            f"{loc_field}: {entry.get(loc_field)!r} -> {succ.get(loc_field)!r}"
                        )

        elif disposition == "proved_narrower_claim":
            errors.extend(
                _check_unused_disposition_fields(
                    entry,
                    entry_id,
                    disposition,
                    allowed=frozenset({"narrower_claim_mapping"}),
                )
            )
            mapping = entry.get("narrower_claim_mapping")
            if not isinstance(mapping, dict):
                errors.append(
                    f"proved_narrower_claim entry {entry_id} requires narrower_claim_mapping object"
                )
                continue
            new_id = mapping.get("new_id")
            new_cat = mapping.get("new_categoria")
            claim_change = mapping.get("claim_change")
            if (
                not _non_empty_str(new_id)
                or not _non_empty_str(new_cat)
                or not _non_empty_str(claim_change)
            ):
                errors.append(
                    f"proved_narrower_claim entry {entry_id} narrower_claim_mapping requires "
                    "non-empty new_id, new_categoria, and claim_change"
                )
                continue
            assert isinstance(new_id, str) and isinstance(new_cat, str)
            if new_id in frozen_original_ids:
                errors.append(
                    f"proved_narrower_claim entry {entry_id} cannot reuse frozen original id {new_id}"
                )
            successor_claims.setdefault(new_id, []).append(
                (entry_id, disposition, _non_empty_str(mapping.get("merged_reason")))
            )

            if live_orig is not None:
                errors.append(
                    f"proved_narrower_claim entry {entry_id} still has stale original row in achados"
                )
            succ = live_by_id.get(new_id)
            if succ is None:
                errors.append(
                    f"proved_narrower_claim entry {entry_id} mapped new_id {new_id} not found in achados"
                )
            else:
                if succ.get("extracao") != "verificada_no_kernel":
                    errors.append(
                        f"proved_narrower_claim entry {entry_id} mapped new_id {new_id} has "
                        f"extracao={succ.get('extracao')!r}, expected 'verificada_no_kernel'"
                    )
                if succ.get("categoria") != new_cat:
                    errors.append(
                        f"proved_narrower_claim entry {entry_id} mapped new_id {new_id} has "
                        f"categoria={succ.get('categoria')!r}, expected {new_cat!r}"
                    )
                if (
                    "urn_origem" in entry
                    and succ.get("urn_origem") != entry.get("urn_origem")
                    and not _non_empty_str(mapping.get("urn_origem_change"))
                ):
                    errors.append(
                        f"proved_narrower_claim entry {entry_id} mapped new_id {new_id} changed "
                        f"urn_origem ({entry.get('urn_origem')!r} -> {succ.get('urn_origem')!r}) "
                        "without urn_origem_change"
                    )

        elif disposition == "corrected_false_positive":
            errors.extend(
                _check_unused_disposition_fields(
                    entry,
                    entry_id,
                    disposition,
                    allowed=frozenset({"correction_reason"}),
                )
            )
            if not _non_empty_str(entry.get("correction_reason")):
                errors.append(
                    f"corrected_false_positive entry {entry_id} requires non-empty correction_reason"
                )
            if live_orig is not None:
                errors.append(
                    f"corrected_false_positive entry {entry_id} still present in achados"
                )

        elif disposition == "blocked_on_source":
            errors.extend(
                _check_unused_disposition_fields(
                    entry,
                    entry_id,
                    disposition,
                    allowed=frozenset({"blocked_source"}),
                )
            )
            if not _non_empty_str(entry.get("blocked_source")):
                errors.append(
                    f"blocked_on_source entry {entry_id} requires non-empty blocked_source"
                )
            if live_orig is None:
                errors.append(
                    f"blocked_on_source entry {entry_id} ({orig_cat}) missing from achados; "
                    "a published fallback must remain explicitly tracked as nao_verificada"
                )
            elif live_orig.get("extracao") != "nao_verificada":
                errors.append(
                    f"blocked_on_source entry {entry_id} ({orig_cat}) cannot have "
                    f"extracao={live_orig.get('extracao')!r}"
                )
            elif live_orig.get("categoria") != orig_cat:
                errors.append(
                    f"blocked_on_source entry {entry_id} changed category "
                    f"{orig_cat!r} -> {live_orig.get('categoria')!r}"
                )

    # Order-independent shared-successor validation: only narrower-claim merges with merged_reason may share a successor.
    for succ_id, claims in sorted(successor_claims.items()):
        if len(claims) <= 1:
            continue
        all_merged_narrower = all(
            disp == "proved_narrower_claim" and has_merge_reason
            for _, disp, has_merge_reason in claims
        )
        if not all_merged_narrower:
            claimants = ", ".join(sorted(cid for cid, _, _ in claims))
            errors.append(
                f"Successor id {succ_id} is shared by multiple entries ({claimants}); "
                "shared successors require proved_narrower_claim with merged_reason on every claimant"
            )

    # 5. Zero untracked nao_verificada regressions in live achados.
    untracked_nao = sorted(live_nao_verificada_ids - ledger_nao_ids)
    for uid in untracked_nao:
        errors.append(
            f"Untracked nao_verificada finding in achados: {uid} "
            f"({live_by_id[uid].get('categoria')})"
        )

    # 6. Summary extraction count honesty gate (fallback never counted as verified).
    if resumo is not None:
        por_extracao = resumo.get("por_extracao")
        if not isinstance(por_extracao, dict):
            errors.append("resumo.json missing por_extracao object")
        else:
            actual_ver = sum(live_verified_counts.values())
            actual_nao = len(live_nao_verificada_ids)
            if por_extracao.get("verificada_no_kernel", 0) != actual_ver:
                errors.append(
                    f"resumo.por_extracao.verificada_no_kernel={por_extracao.get('verificada_no_kernel')} "
                    f"!= actual {actual_ver}"
                )
            if por_extracao.get("nao_verificada", 0) != actual_nao:
                errors.append(
                    f"resumo.por_extracao.nao_verificada={por_extracao.get('nao_verificada')} "
                    f"!= actual {actual_nao}"
                )
            if resumo.get("total_achados") != len(achados):
                errors.append(
                    f"resumo.total_achados={resumo.get('total_achados')} != actual {len(achados)}"
                )

    return errors


def _strip_lean_comments_and_strings(source: str) -> str:
    """Replace Lean comments, string literals, and char literals with spaces while keeping newlines."""
    out: list[str] = []
    i = 0
    n = len(source)
    block_depth = 0
    in_line_comment = False
    in_string = False
    while i < n:
        ch = source[i]
        nxt = source[i + 1] if i + 1 < n else ""
        if in_line_comment:
            if ch == "\n":
                in_line_comment = False
                out.append("\n")
            else:
                out.append(" ")
            i += 1
            continue
        if block_depth > 0:
            if ch == "/" and nxt == "-":
                block_depth += 1
                out.append("  ")
                i += 2
            elif ch == "-" and nxt == "/":
                block_depth -= 1
                out.append("  ")
                i += 2
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
            continue
        if in_string:
            if ch == "\\" and i + 1 < n:
                out.append("  " if nxt != "\n" else " \n")
                i += 2
            elif ch == '"':
                in_string = False
                out.append(" ")
                i += 1
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
            continue
        if ch == "-" and nxt == "-":
            in_line_comment = True
            out.append("  ")
            i += 2
            continue
        if ch == "/" and nxt == "-":
            block_depth = 1
            out.append("  ")
            i += 2
            continue
        if ch == '"':
            in_string = True
            out.append(" ")
            i += 1
            continue
        if ch == "'" and i + 2 < n:
            if nxt == "\\" and i + 3 < n and source[i + 3] == "'":
                out.append("    ")
                i += 4
                continue
            if nxt != "'" and nxt != "\n" and source[i + 2] == "'":
                out.append("   ")
                i += 3
                continue
        out.append(ch)
        i += 1
    return "".join(out)


def _split_theorem_type_and_proof(block: str) -> tuple[str, str]:
    """Return (type_signature, proof_body) for a stripped Lean theorem block."""
    depth = 0
    colon_idx: int | None = None
    i = 0
    n = len(block)
    while i < n:
        ch = block[i]
        if ch in "({[":
            depth += 1
        elif ch in ")}]" and depth > 0:
            depth -= 1
        elif depth == 0 and ch == ":":
            if i + 1 < n and block[i + 1] == "=":
                type_sig = (
                    block[colon_idx + 1 : i].strip() if colon_idx is not None else ""
                )
                return type_sig, block[i + 2 :].strip()
            if colon_idx is None:
                colon_idx = i
        i += 1
    return "", ""


def extract_public_theorems(source: str) -> list[tuple[str, str, str]]:
    """Return `(name, type_signature, proof_body)` for every public `theorem` in a Lean file."""
    stripped = _strip_lean_comments_and_strings(source)
    lines = stripped.splitlines()
    theorems: list[tuple[str, str, str]] = []
    i = 0
    while i < len(lines):
        m = _PUBLIC_THEOREM_RE.match(lines[i])
        if not m:
            i += 1
            continue
        name = m.group(1)
        block_lines = [lines[i]]
        i += 1
        while i < len(lines) and not _TOPLEVEL_DECL_RE.match(lines[i]):
            block_lines.append(lines[i])
            i += 1
        type_sig, proof_body = _split_theorem_type_and_proof("\n".join(block_lines))
        theorems.append((name, type_sig, proof_body))
    return theorems


def check_lean_theorem_parity(
    achados: list[dict],
    achados_dir: Path,
    *,
    module_prefix: str = "Mcr",
) -> list[str]:
    """Verify 1:1 theorem name and extraction-mode parity between `achados.json` and Lean shards."""
    errors: list[str] = []

    json_theorems: dict[str, dict] = {}
    for item in achados:
        thm = item.get("teorema")
        if not _non_empty_str(thm):
            errors.append(f"Finding {item.get('id')!r} missing teorema")
            continue
        assert isinstance(thm, str)
        if thm in json_theorems:
            errors.append(f"Duplicate teorema in achados.json: {thm}")
            continue
        json_theorems[thm] = item

    lean_theorems: dict[str, tuple[str, str]] = {}
    shard_paths = sorted(
        path
        for path in achados_dir.glob(f"{module_prefix}*.lean")
        if is_city_lean_module(path.stem, module_prefix)
        and path.stem != f"{module_prefix}Root"
        and not is_city_faixas_module(path.stem, module_prefix)
    )
    if not shard_paths:
        return [
            *errors,
            f"No Lean finding shards found for prefix {module_prefix!r} in {achados_dir}",
        ]

    for shard in shard_paths:
        source = shard.read_text(encoding="utf-8")
        for name, type_sig, _proof in extract_public_theorems(source):
            if name in lean_theorems:
                errors.append(
                    f"Duplicate Lean public theorem {name} in {shard.name} "
                    f"(previously in {lean_theorems[name][0]})"
                )
                continue
            lean_theorems[name] = (shard.name, type_sig)

    missing_in_lean = sorted(set(json_theorems) - set(lean_theorems))
    extra_in_lean = sorted(set(lean_theorems) - set(json_theorems))
    for name in missing_in_lean:
        errors.append(f"Finding theorem missing from Lean shards: {name}")
    for name in extra_in_lean:
        errors.append(
            f"Lean theorem has no matching entry in achados.json: {name} "
            f"({lean_theorems[name][0]})"
        )

    for name in sorted(set(json_theorems) & set(lean_theorems)):
        item = json_theorems[name]
        shard_name, type_sig = lean_theorems[name]
        head_tokens = type_sig.split(None, 1)
        head = head_tokens[0] if head_tokens else ""
        if not head:
            errors.append(
                f"Theorem {name} ({shard_name}) has empty or unparseable Lean result type"
            )
            continue
        extracao = item.get("extracao")
        if extracao == "nao_verificada":
            if head != _RULE_ONLY_RESULT_HEAD:
                errors.append(
                    f"Theorem {name} ({shard_name}) is nao_verificada in JSON but has "
                    f"Lean result head {head!r} instead of {_RULE_ONLY_RESULT_HEAD!r}"
                )
        elif extracao == "verificada_no_kernel":
            if head == _RULE_ONLY_RESULT_HEAD or not _VERIFIED_RESULT_HEAD_RE.match(
                head
            ):
                errors.append(
                    f"Theorem {name} ({shard_name}) is verificada_no_kernel in JSON but has "
                    f"non-evidence Lean result head {head!r}"
                )
        else:
            errors.append(
                f"Theorem {name} ({shard_name}) has invalid extracao={extracao!r} in JSON"
            )

    return errors


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Inspect or verify the Wave 0 nao_verificada disposition ledger."
    )
    parser.add_argument(
        "--achados",
        type=Path,
        default=Path("resultados/mcr/achados.json"),
        help="Path to achados.json (default: resultados/mcr/achados.json)",
    )
    parser.add_argument(
        "--resumo",
        type=Path,
        default=None,
        help="Optional path to resumo.json (defaults to sibling of --achados when present)",
    )
    parser.add_argument(
        "--achados-dir",
        type=Path,
        default=Path("BrLaw/Achados"),
        help="Path to generated BrLaw/Achados directory",
    )
    parser.add_argument(
        "--module-prefix",
        default="Mcr",
        help="Lean module prefix for parity checks (default: Mcr)",
    )
    parser.add_argument(
        "--city",
        default="mcr",
        help="City slug recorded in generated ledger (default: mcr)",
    )
    parser.add_argument(
        "--write-ledger",
        type=Path,
        default=None,
        help="Write a newly frozen ledger JSON to this path (refuses overwrite without --force)",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="Allow --write-ledger to overwrite an existing ledger file",
    )
    parser.add_argument(
        "--check-ledger",
        type=Path,
        default=None,
        help="Validate an existing ledger JSON and Lean theorem parity",
    )
    args = parser.parse_args(argv)

    achados = json.loads(args.achados.read_text(encoding="utf-8"))
    resumo_path = args.resumo or (args.achados.parent / "resumo.json")
    resumo = (
        json.loads(resumo_path.read_text(encoding="utf-8"))
        if resumo_path.is_file()
        else None
    )

    if args.write_ledger is not None:
        if args.write_ledger.exists() and not args.force:
            print(
                f"Refusing to overwrite existing ledger {args.write_ledger}; pass --force to rebaseline.",
                file=sys.stderr,
            )
            return 1
        ledger = build_ledger_from_achados(achados, city=args.city)
        args.write_ledger.parent.mkdir(parents=True, exist_ok=True)
        args.write_ledger.write_text(serialize_ledger(ledger), encoding="utf-8")
        print(
            f"Wrote {args.write_ledger} "
            f"({ledger['snapshot_totals']['verificada_no_kernel']} verificada_no_kernel, "
            f"{ledger['snapshot_totals']['nao_verificada']} nao_verificada)."
        )

    if args.check_ledger is not None:
        ledger = json.loads(args.check_ledger.read_text(encoding="utf-8"))
        errors = [
            *validate_disposition_ledger(ledger, achados, resumo=resumo),
            *check_lean_theorem_parity(
                achados, args.achados_dir, module_prefix=args.module_prefix
            ),
        ]
        if errors:
            for err in errors:
                print(f"ERROR: {err}", file=sys.stderr)
            return 1
        print(
            f"Ledger and Lean parity OK ({args.check_ledger}; "
            f"immutable_digest={ledger_immutable_digest(ledger)})."
        )

    if args.write_ledger is None and args.check_ledger is None:
        print(format_diagnostic_table(achados))

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
