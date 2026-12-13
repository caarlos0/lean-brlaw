"""Generate Lean 4 theorem candidates from a city's findings for checking with `decide +kernel`."""

from __future__ import annotations

import argparse
import hashlib
import json
from collections.abc import Iterator
from pathlib import Path

from scripts.analyze import (  # noqa: F401
    decode_catalog_date_field_strict,
    decode_citation_strict,
    decode_delegation_clause_strict,
    decode_device_citation_strict,
    decode_repeal_clause_strict,
    decode_sm_multiplier_bps_strict,
    verify_duplicado_recorte_strict,
    verify_salto_recorte_strict,
    violates_lrf_art21,
)
from scripts.city_config import add_city_argument, is_city_lean_module, select_city
from scripts.lean_handlers import CATEGORY_HANDLERS
from scripts.lean_handlers.common import (  # noqa: F401
    _DUP_CATEGORY_TIPO,
    _MAX_LEAN_STR_CHUNK_BYTES,
    _SALTO_CATEGORY_TIPO,
    _chunk_lean_text,
    _fonte_trecho_lit,
)

_EVIDENCE_FAMILY = {
    "data_impossivel": "Valores",
    "formatacao_artigo_lc95": "Tecnica",
    "clausula_revogacao_generica": "Tecnica",
    "anterioridade_e_irretroatividade_tributaria": "Tributario",
    "vinculacao_salario_minimo": "Salario",
    "anexo_normativo_ausente": "Anexos",
    "delegacao_decreto_reserva_legal": "Delegacao",
    "comando_alterador_divergente": "Estrutura",
    "despesa_pessoal_periodo_eleitoral_lrf": "Lrf",
    "receita_alienacao_despesa_corrente_lrf": "Lrf",
    "beneficio_fiscal_lrf_art14": "Lrf",
    "beneficio_pj_longo_prazo_lrf_art14a": "Lrf",
    "subvencao_lrf_art26": "Lrf",
    "publicacao_anterior_sancao": "Valores",
    "vigencia_anterior_sancao": "Valores",
    "prazo_vencido_na_publicacao": "Valores",
    "numeral_extenso_divergente": "Valores",
    "credito_adicional_soma_incorreta": "Valores",
    "credito_adicional_sem_fonte_ou_ilimitado": "Valores",
    "multa_faixa_invertida": "Valores",
    "multa_faixas_incompativeis": "Valores",
    "palavra_repetida": "Valores",
    "paragrafo_unico_com_numerado": "Estrutura",
    "paragrafo_unico_numerado": "Estrutura",
    "remissao_norma_revogada": "Remissoes",
    "remissao_futura": "Remissoes",
    "revogacao_duplicada": "Remissoes",
    "remissao_artigo_revogado": "Remissoes",
    "remissao_artigo_inexistente": "Remissoes",
    "remissao_dispositivo_duplicado": "Remissoes",
    "hierarquia_normativa": "Remissoes",
    "colisao_normativa_simultanea": "Remissoes",
    **dict.fromkeys(_DUP_CATEGORY_TIPO, "Estrutura"),
    **dict.fromkeys(_SALTO_CATEGORY_TIPO, "Estrutura"),
}
VERIFIED_CATEGORIES = frozenset(_EVIDENCE_FAMILY) | {"quorum_insuficiente"}

_RULE_ONLY_FAMILY: dict[str, str] = {}


def _validate_item_evidence(item: dict) -> tuple[str, list[dict]]:
    extracao = item.get("extracao", "nao_verificada")
    evidencias = item.get("evidencias") or []
    item_id = item.get("id", "<unknown>")
    if extracao not in ("verificada_no_kernel", "nao_verificada"):
        raise ValueError(f"Unsupported extracao mode for {item_id}: {extracao!r}")
    if extracao != "verificada_no_kernel":
        handler = CATEGORY_HANDLERS.get(str(item.get("categoria") or ""))
        if handler is not None and handler.render_unverified is None:
            raise ValueError(
                f"Category {item.get('categoria')!r} requires extracao='verificada_no_kernel' ({item_id})"
            )
        return extracao, evidencias

    cat = item.get("categoria")
    if cat not in VERIFIED_CATEGORIES:
        raise ValueError(
            f"Category {cat!r} cannot use extracao='verificada_no_kernel' ({item_id})"
        )
    if not evidencias:
        raise ValueError(f"Verified claim {item_id} is missing source evidence")
    payload = item.get("payload")
    if not isinstance(payload, dict):
        raise ValueError(f"Verified claim {item_id} has invalid payload")

    handler = CATEGORY_HANDLERS.get(str(cat))
    if handler is None or handler.validate_verified is None:
        raise ValueError(f"Unhandled verified category: {cat!r}")
    handler.validate_verified(item, payload, evidencias, item_id)
    return extracao, evidencias


def _render_module(mod: str, items: list[dict]) -> tuple[str, int]:
    imports = {"BrLaw.Evidencia.Base"}
    for item in items:
        cat = item["categoria"]
        if cat == "quorum_insuficiente":
            imports.add("BrLaw.Quorum")
        elif cat in _EVIDENCE_FAMILY:
            imports.add(f"BrLaw.Evidencia.{_EVIDENCE_FAMILY[cat]}")
        elif cat in _RULE_ONLY_FAMILY:
            imports.add(f"BrLaw.Regras.{_RULE_ONLY_FAMILY[cat]}")
    lines = [
        *(f"import {dep}" for dep in sorted(imports)),
        "",
        "/-!",
        f"# BrLaw.Achados.{mod}",
        "",
        "Arquivo gerado automaticamente por `scripts/gen_lean.py`.",
        "Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),",
        "distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de",
        "regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).",
        "-/",
        f"namespace BrLaw.Achados.{mod}",
        "",
    ]

    seen: set[str] = set()
    count = 0
    for item in items:
        cat = item["categoria"]
        thm = item.get("teorema") or ""
        if not thm or thm in seen:
            raise ValueError(
                f"Teorema duplicado ou vazio: {thm!r} (achado {item.get('id', '?')})"
            )
        seen.add(thm)
        payload = item["payload"]
        extracao, evidencias = _validate_item_evidence(item)
        comment = " ".join(
            f"{item['norma_origem']} | {extracao} | {item['detalhe']}".split()
        )
        lines.append(f"-- {comment}")

        handler = CATEGORY_HANDLERS.get(cat)
        if extracao == "verificada_no_kernel":
            by_papel = {str(ev["papel"]): ev for ev in evidencias}
            if handler is None or handler.render_verified is None:
                raise ValueError(f"Unhandled verified category: {cat!r}")
            handler.render_verified(lines, item, thm, payload, evidencias, by_papel)
            count += 1
        else:
            ev_list = ", ".join(_fonte_trecho_lit(ev) for ev in evidencias)
            lines.append(
                f"def {thm}_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ev_list}]"
            )
            if handler is None or handler.render_unverified is None:
                raise ValueError(
                    f"Categoria desconhecida para geração Lean: {cat!r} (achado {item.get('id', '?')})"
                )
            rule_prop = handler.render_unverified(lines, item, thm, payload)
            lines.append(
                f"theorem {thm} : BrLaw.Evidencia.RegraSobreDadosExtraidos {thm}_evidencias "
                f"({rule_prop}) := by decide +kernel"
            )
            count += 1

        lines.append("")

    lines.append(f"end BrLaw.Achados.{mod}")
    lines.append("")
    return "\n".join(lines), count


def _canonical_json(value: object) -> str:
    return json.dumps(value, sort_keys=True, ensure_ascii=False, separators=(",", ":"))


def _witness_digest(canonical_key: str) -> str:
    return hashlib.sha256(canonical_key.encode("utf-8")).hexdigest()


def _fine_range_side(r: dict) -> list[object]:
    return [
        r["urn"],
        r["artigo"],
        r["paragrafo"],
        r["inciso"],
        r["range_start"],
        r["range_end"],
        r["min_value"],
        r["max_value"],
    ]


def _fine_pair_side(p: dict, suffix: str) -> list[object]:
    return [
        p[f"urn{suffix}"],
        p[f"artigo{suffix}"],
        p[f"paragrafo{suffix}"],
        p[f"inciso{suffix}"],
        p[f"range_start{suffix}"],
        p[f"range_end{suffix}"],
        p[f"lo{suffix}"],
        p[f"hi{suffix}"],
    ]


def _collect_fine_witnesses(fine_audit: dict) -> list[dict]:
    """Collect, canonicalize, deduplicate, and name positive fine-range witnesses."""
    by_key: dict[str, dict] = {}

    for r in fine_audit.get("ranges", []):
        if not (r.get("operative") and r.get("ordered")):
            continue
        side = _fine_range_side(r)
        canonical_key = _canonical_json(["faixa_ok", side, r["unit"]])
        comment = (
            f"-- {r['norma']} | art={r['artigo']} par={r['paragrafo']} "
            f"inc={r['inciso']} | {r['unit']}"
        )
        existing = by_key.get(canonical_key)
        if existing is None or comment < existing["comment"]:
            by_key[canonical_key] = {
                "prefix": "faixa_ok",
                "canonical_key": canonical_key,
                "categoria": "testemunhos",
                "comment": comment,
                "prop": (
                    f"BrLaw.Regras.faixaOrdenada "
                    f"{r['min_value']} {r['max_value']} = true"
                ),
            }

    for p in fine_audit.get("pairs", []):
        if not p.get("compatible"):
            continue
        s1 = _fine_pair_side(p, "1")
        s2 = _fine_pair_side(p, "2")
        (_, norma_a, side_a), (_, norma_b, side_b) = sorted(
            [
                (_canonical_json(s1), p["norma1"], s1),
                (_canonical_json(s2), p["norma2"], s2),
            ],
            key=lambda entry: (entry[0], entry[1]),
        )
        canonical_key = _canonical_json(
            [
                "faixas_comp_ok",
                [side_a, side_b],
                p["unit"],
                p["offense_key"],
                p["liable_party"],
                sorted(set(p["qualifiers"])),
            ]
        )
        comment = f"-- {norma_a} x {norma_b} | {p['unit']} | {p['liable_party']}"
        existing = by_key.get(canonical_key)
        if existing is None or comment < existing["comment"]:
            by_key[canonical_key] = {
                "prefix": "faixas_comp_ok",
                "canonical_key": canonical_key,
                "categoria": "testemunhos",
                "comment": comment,
                "prop": (
                    f"BrLaw.Regras.faixasCompativeis "
                    f"{side_a[6]} {side_a[7]} {side_b[6]} {side_b[7]} = true"
                ),
            }

    short_groups: dict[tuple[str, str], list[tuple[str, dict]]] = {}
    for entry in by_key.values():
        digest = _witness_digest(entry["canonical_key"])
        short_groups.setdefault((entry["prefix"], digest[:16]), []).append(
            (digest, entry)
        )

    witnesses: list[dict] = []
    for (prefix, short_hex), group in short_groups.items():
        if len(group) == 1:
            _, entry = group[0]
            entry["teorema"] = f"{prefix}_{short_hex}"
            witnesses.append(entry)
            continue
        full_groups: dict[str, list[dict]] = {}
        for digest, entry in group:
            full_groups.setdefault(digest, []).append(entry)
        for digest, full_group in full_groups.items():
            if len(full_group) == 1:
                entry = full_group[0]
                entry["teorema"] = f"{prefix}_{digest}"
                witnesses.append(entry)
            else:
                full_group.sort(key=lambda item: item["canonical_key"])
                for rank, entry in enumerate(full_group, start=1):
                    entry["teorema"] = f"{prefix}_{digest}_{rank}"
                    witnesses.append(entry)

    witnesses.sort(key=lambda item: item["teorema"])
    return witnesses


def _render_fine_witnesses(
    shard_mod: str, namespace_mod: str, witnesses: list[dict]
) -> str:
    """Render one shard of passing-witness theorems for ordered fine ranges and compatible pairs."""
    lines = [
        "import BrLaw.Regras.Valores",
        "",
        "/-!",
        f"# BrLaw.Achados.{shard_mod}",
        "",
        "Provas de testemunho positivo para faixas de multa ordenadas e pares compatíveis.",
        "Não alteram a contagem de achados problemáticos.",
        "-/",
        f"namespace BrLaw.Achados.{namespace_mod}",
        "",
    ]
    for item in witnesses:
        lines.append(item["comment"])
        lines.append(f"theorem {item['teorema']} : {item['prop']} := by decide +kernel")
        lines.append("")

    lines.append(f"end BrLaw.Achados.{namespace_mod}")
    lines.append("")
    return "\n".join(lines)


def _fits_shard(items: list[dict], shard_size: int) -> bool:
    if len(items) > shard_size:
        return False
    # Long excerpts can exhaust Lean's per-process memory limit even with few findings.
    scan_chars = sum(
        len(ev.get("trecho_exato") or "")
        for item in items
        if item.get("extracao") == "verificada_no_kernel"
        for ev in item.get("evidencias") or []
        if ev.get("tipo_fonte") == "texto_extraido"
    )
    return scan_chars <= 4_000 or len(items) == 1


def _proof_shards(
    module_name: str, items: list[dict], shard_size: int
) -> Iterator[tuple[str, list[dict]]]:
    if shard_size < 1:
        raise ValueError("shard_size must be positive")
    if _fits_shard(items, shard_size):
        yield module_name, sorted(items, key=lambda item: item.get("teorema") or "")
        return

    # Only an overflowing bucket splits; names in other buckets stay put.
    def split(
        name: str, bucket: list[dict], depth: int
    ) -> Iterator[tuple[str, list[dict]]]:
        if _fits_shard(bucket, shard_size):
            yield name, bucket
            return
        if depth == 256:
            raise ValueError(f"Cannot split duplicate theorem hashes in {name}")
        halves: tuple[list[dict], list[dict]] = ([], [])
        for item in bucket:
            halves[(hashes[item["teorema"]] >> depth) & 1].append(item)
        for bit, half in enumerate(halves):
            if half:
                yield from split(f"{name}{bit}", half, depth + 1)

    groups: dict[str, list[dict]] = {}
    hashes: dict[str, int] = {}
    for item in items:
        thm = item.get("teorema")
        if not thm or thm in hashes:
            raise ValueError(
                f"Teorema duplicado ou vazio: {thm!r} (achado {item.get('id', '?')})"
            )
        hashes[thm] = int.from_bytes(hashlib.sha256(thm.encode()).digest(), "big")
        groups.setdefault(item["categoria"], []).append(item)
    for cat, group in sorted(groups.items()):
        group.sort(key=lambda item: item["teorema"])
        yield from split(f"{module_name}_{cat}", group, 0)


def _write_if_changed(path: Path, content: str) -> None:
    data = content.encode("utf-8")
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)


def generate_lean(
    achados_path: Path,
    repo_root: Path,
    module_name: str = "Mcr",
    shard_size: int = 80,
) -> int:
    """Generate proof shards under a common namespace and update their root imports."""
    achados = json.loads(achados_path.read_text(encoding="utf-8"))

    # Render and validate all modules in memory before mutating any generated files.
    rendered_modules: list[tuple[str, str]] = []
    total = 0

    for shard_mod, items in _proof_shards(module_name, achados, shard_size):
        content, n = _render_module(module_name, items)
        rendered_modules.append((shard_mod, content))
        total += n

    if total != len(achados):
        raise ValueError(
            f"Contagem de teoremas gerados ({total}) difere dos achados ({len(achados)})"
        )

    faixas_path = achados_path.parent / "faixas_multa.json"
    if faixas_path.exists():
        fine_audit = json.loads(faixas_path.read_text(encoding="utf-8"))
        witnesses = _collect_fine_witnesses(fine_audit)
        if witnesses:
            witness_ns = f"{module_name}Faixas"
            for shard_mod, shard_items in _proof_shards(
                witness_ns, witnesses, shard_size
            ):
                rendered_modules.append(
                    (
                        shard_mod,
                        _render_fine_witnesses(shard_mod, witness_ns, shard_items),
                    )
                )

    modules = sorted(mod for mod, _ in rendered_modules)
    city_root_mod = f"{module_name}Root"
    city_root_content = "\n".join(
        [*(f"import BrLaw.Achados.{mod}" for mod in modules), ""]
    )
    owned_current = set(modules) | {city_root_mod}

    out_dir = repo_root / "BrLaw" / "Achados"
    out_dir.mkdir(parents=True, exist_ok=True)
    for old in out_dir.glob(f"{module_name}*.lean"):
        if is_city_lean_module(old.stem, module_name) and old.stem not in owned_current:
            old.unlink()

    for mod, content in rendered_modules:
        _write_if_changed(out_dir / f"{mod}.lean", content)
    _write_if_changed(out_dir / f"{city_root_mod}.lean", city_root_content)

    all_modules = sorted(path.stem for path in out_dir.glob("*.lean"))
    root_lines = [
        "import BrLaw.Model",
        "import BrLaw.Texto",
        "import BrLaw.Historico",
        "import BrLaw.Regras",
        "import BrLaw.Evidencia",
        "import BrLaw.Quorum",
        *(f"import BrLaw.Achados.{mod}" for mod in all_modules),
        "",
    ]
    root_file = repo_root / "BrLaw" / "Achados.lean"
    _write_if_changed(root_file, "\n".join(root_lines))
    return total


def main(argv: list[str] | None = None, *, repo_root: Path | None = None) -> None:
    parser = argparse.ArgumentParser(description="Generate Lean theorem candidates.")
    add_city_argument(parser)
    args = parser.parse_args(argv)
    city = select_city(parser, args.city)
    repo_root = repo_root or Path(__file__).resolve().parent.parent
    total = generate_lean(
        city.resultados_dir(repo_root) / "achados.json",
        repo_root,
        module_name=city.lean_module_prefix,
    )
    print(f"Generated {total} Lean theorem candidates.")


if __name__ == "__main__":
    main()
