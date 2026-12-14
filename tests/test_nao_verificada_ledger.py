"""Wave 0 regression gates for the MCR nao_verificada disposition ledger and JSON/Lean parity."""

from __future__ import annotations

import contextlib
import copy
import io
import json
import tempfile
import unittest
from dataclasses import asdict
from pathlib import Path

from scripts.analyze import write_results
from scripts.gen_lean import generate_lean
from scripts.gen_site import generate_site
from scripts.nao_verificada_ledger import (
    DIAGNOSTIC_CAUSES,
    build_ledger_from_achados,
    check_lean_theorem_parity,
    classify_fail_closed_cause,
    format_diagnostic_table,
    ledger_immutable_digest,
    summarize_diagnostic_table,
    validate_disposition_ledger,
)
from scripts.nao_verificada_ledger import main as ledger_cli_main
from tests._fixtures import _load_generated_site, _make_meta, _run_fixture

REPO_ROOT = Path(__file__).resolve().parent.parent
MCR_ACHADOS_PATH = REPO_ROOT / "resultados" / "mcr" / "achados.json"
MCR_RESUMO_PATH = REPO_ROOT / "resultados" / "mcr" / "resumo.json"
MCR_ACHADOS_DIR = REPO_ROOT / "BrLaw" / "Achados"
MCR_LEDGER_PATH = REPO_ROOT / "tests" / "fixtures" / "mcr_nao_verificada_ledger.json"
FROZEN_MCR_IMMUTABLE_DIGEST = (
    "b59225148f1d0092d1acabb8a9a99c9039db98dd032d2310d93b9538034d7c99"
)


def _load_json(path: Path):
    return json.loads(path.read_text(encoding="utf-8"))


def _synthetic_finding(
    item_id: str,
    *,
    categoria: str = "salto_numeracao_artigo",
    extracao: str = "verificada_no_kernel",
    urn_origem: str = "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-01-01;1",
    urn_alvo: str = "",
    artigo: int = 3,
    paragrafo: int = 0,
    extracao_motivo: str = "",
    payload: dict | None = None,
) -> dict:
    return {
        "id": item_id,
        "categoria": categoria,
        "grau": "certo",
        "urn_origem": urn_origem,
        "norma_origem": "LO 1/2024",
        "url_origem": "https://example.org/norma/1",
        "urn_alvo": urn_alvo,
        "norma_alvo": "",
        "url_alvo": "",
        "artigo": artigo,
        "paragrafo": paragrafo,
        "detalhe": "Detalhe sintetico",
        "trecho": "Art. 3º Texto sintetico.",
        "teorema": f"mcr_{item_id}",
        "payload": {} if payload is None else payload,
        "evidencia": "kernel_verified",
        "evidencias": [],
        "extracao": extracao,
        "extracao_motivo": extracao_motivo,
    }


def _synthetic_resumo(achados: list[dict]) -> dict:
    por_cat: dict[str, int] = {}
    por_extracao: dict[str, int] = {}
    for item in achados:
        cat = item["categoria"]
        ext = item["extracao"]
        por_cat[cat] = por_cat.get(cat, 0) + 1
        por_extracao[ext] = por_extracao.get(ext, 0) + 1
    return {
        "total_normas": 1,
        "normas_com_texto": 1,
        "total_achados": len(achados),
        "por_categoria": por_cat,
        "por_extracao": por_extracao,
        "revogadas": {},
    }


class TestMcrDispositionLedgerLive(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.achados = _load_json(MCR_ACHADOS_PATH)
        cls.resumo = _load_json(MCR_RESUMO_PATH)
        cls.ledger = _load_json(MCR_LEDGER_PATH)

    def test_live_mcr_passes_disposition_ledger_and_baseline_counts(self) -> None:
        errors = validate_disposition_ledger(
            self.ledger, self.achados, resumo=self.resumo
        )
        self.assertEqual(errors, [])

        self.assertEqual(self.ledger["city"], "mcr")
        self.assertEqual(
            ledger_immutable_digest(self.ledger), FROZEN_MCR_IMMUTABLE_DIGEST
        )
        self.assertEqual(self.ledger["snapshot_totals"]["verificada_no_kernel"], 1585)
        self.assertEqual(self.ledger["snapshot_totals"]["nao_verificada"], 263)
        self.assertEqual(self.ledger["snapshot_totals"]["total"], 1848)
        self.assertEqual(
            sum(len(ids) for ids in self.ledger["baseline_verificada_ids"].values()),
            1585,
        )
        self.assertEqual(len(self.ledger["nao_verificada_entries"]), 263)

        by_wave: dict[str, int] = {}
        wave3_issue6_dispositions: list[str] = []
        wave3_issue7_dispositions: list[str] = []
        for entry in self.ledger["nao_verificada_entries"]:
            wave = entry["target_wave"]
            by_wave[wave] = by_wave.get(wave, 0) + 1
            if wave == "wave3_issue6":
                wave3_issue6_dispositions.append(entry["disposition"])
            elif wave == "wave3_issue7":
                wave3_issue7_dispositions.append(entry["disposition"])
        self.assertEqual(
            by_wave,
            {
                "wave1_issue2": 42,
                "wave1_issue3": 109,
                "wave2_issue4": 78,
                "wave2_issue5": 18,
                "wave3_issue6": 6,
                "wave3_issue7": 10,
            },
        )
        self.assertEqual(
            sorted(wave3_issue6_dispositions),
            ["proved_as_stated"] + ["proved_narrower_claim"] * 5,
        )
        self.assertEqual(
            sorted(wave3_issue7_dispositions),
            [
                "blocked_on_source",
                "corrected_false_positive",
                "corrected_false_positive",
                "corrected_false_positive",
                "corrected_false_positive",
                "corrected_false_positive",
                "proved_as_stated",
                "proved_narrower_claim",
                "proved_narrower_claim",
                "proved_narrower_claim",
            ],
        )

    def test_live_mcr_json_lean_theorem_parity(self) -> None:
        errors = check_lean_theorem_parity(
            self.achados, MCR_ACHADOS_DIR, module_prefix="Mcr"
        )
        self.assertEqual(errors, [])

    def test_wave1_issue2_structural_duplicates_resolved(self) -> None:
        issue2_cats = {
            "numeracao_duplicada",
            "paragrafo_duplicado",
            "inciso_duplicado",
            "alinea_duplicada",
            "paragrafo_unico_com_numerado",
        }
        w1_entries = [
            e
            for e in self.ledger["nao_verificada_entries"]
            if e["target_wave"] == "wave1_issue2"
        ]
        self.assertEqual(len(w1_entries), 42)
        dispositions: dict[str, int] = {}
        for entry in w1_entries:
            self.assertIn(entry["categoria"], issue2_cats)
            disp = entry["disposition"]
            dispositions[disp] = dispositions.get(disp, 0) + 1
        self.assertEqual(
            dispositions,
            {
                "proved_narrower_claim": 3,
                "corrected_false_positive": 39,
            },
        )
        live_issue2_nv = [
            item["id"]
            for item in self.achados
            if item["categoria"] in issue2_cats
            and item.get("extracao") != "verificada_no_kernel"
        ]
        self.assertEqual(live_issue2_nv, [])

    def test_diagnostic_table_matches_live_nao_verificada_by_category(self) -> None:
        expected_by_cat: dict[str, int] = {}
        for item in self.achados:
            if item.get("extracao") != "verificada_no_kernel":
                cat = str(item["categoria"])
                expected_by_cat[cat] = expected_by_cat.get(cat, 0) + 1

        matrix = summarize_diagnostic_table(self.achados)
        self.assertEqual(set(matrix.keys()), set(expected_by_cat.keys()))
        for cat, row in matrix.items():
            self.assertEqual(tuple(row.keys()), DIAGNOSTIC_CAUSES)
            self.assertEqual(sum(row.values()), expected_by_cat[cat])

        rendered = format_diagnostic_table(self.achados)
        self.assertIn("Dry fail-closed diagnostic table", rendered)
        self.assertIn("TOTAL", rendered)
        self.assertIn(str(sum(expected_by_cat.values())), rendered)
        for cat in matrix:
            self.assertIn(cat, rendered)

    def test_diagnostic_classifier_covers_all_six_causes(self) -> None:
        cases = [
            (
                {
                    "categoria": "paragrafo_unico_numerado",
                    "extracao_motivo": "",
                    "evidencias": [
                        {
                            "tipo_fonte": "texto_extraido",
                            "papel": "paragrafo_isolado",
                            "snapshot": "txt/1.txt",
                            "sha256": "abc",
                            "inicio": 10,
                            "fim": 40,
                            "linha_inicio": 2,
                            "linha_fim": 2,
                            "trecho_exato": "§ 1º Texto.",
                        }
                    ],
                },
                "no_span_or_boundary",
            ),
            (
                {
                    "categoria": "numeracao_duplicada",
                    "extracao_motivo": "",
                    "evidencias": [
                        {
                            "tipo_fonte": "texto_extraido",
                            "papel": "primeira_ocorrencia",
                            "snapshot": "txt/2.txt",
                            "sha256": "def",
                            "inicio": 0,
                            "fim": 20,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "trecho_exato": "Art. 1º A.",
                        },
                        {
                            "tipo_fonte": "texto_extraido",
                            "papel": "segunda_ocorrencia",
                            "snapshot": "txt/2.txt",
                            "sha256": "def",
                            "inicio": 9000,
                            "fim": 9020,
                            "linha_inicio": 100,
                            "linha_fim": 100,
                            "trecho_exato": "Art. 1º B.",
                        },
                    ],
                },
                "over_budget",
            ),
            (
                {
                    "categoria": "remissao_norma_revogada",
                    "extracao_motivo": "clausula_revogacao_nao_decodificavel",
                    "evidencias": [],
                },
                "ambiguous_heading_or_clause",
            ),
            (
                {
                    "categoria": "numeracao_duplicada",
                    "extracao_motivo": "",
                    "evidencias": [
                        {
                            "tipo_fonte": "texto_extraido",
                            "papel": "primeira_ocorrencia",
                            "snapshot": "txt/3.txt",
                            "sha256": "ghi",
                            "inicio": 0,
                            "fim": 30,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "trecho_exato": 'Art. 1º Redação dada..."',
                        },
                        {
                            "tipo_fonte": "texto_extraido",
                            "papel": "segunda_ocorrencia",
                            "snapshot": "txt/3.txt",
                            "sha256": "ghi",
                            "inicio": 40,
                            "fim": 60,
                            "linha_inicio": 2,
                            "linha_fim": 2,
                            "trecho_exato": "Art. 1º Texto.",
                        },
                    ],
                },
                "wrong_scope",
            ),
            (
                {
                    "categoria": "remissao_norma_revogada",
                    "extracao_motivo": "cabecalho_consolidado_sem_clausula_operativa",
                    "evidencias": [],
                },
                "historic_or_source_mismatch",
            ),
            (
                {
                    "categoria": "categoria_sem_verificador_sintetica",
                    "extracao_motivo": "",
                    "evidencias": [],
                },
                "no_evidence_checker",
            ),
        ]
        seen_causes = set()
        for row, expected in cases:
            actual = classify_fail_closed_cause(row)
            self.assertEqual(actual, expected)
            seen_causes.add(actual)
        self.assertEqual(seen_causes, set(DIAGNOSTIC_CAUSES))

    def test_cli_write_refuses_overwrite_without_force_and_check_passes(self) -> None:
        with (
            tempfile.TemporaryDirectory() as tmp,
            contextlib.redirect_stdout(io.StringIO()),
            contextlib.redirect_stderr(io.StringIO()),
        ):
            out_path = Path(tmp) / "ledger.json"
            self.assertEqual(
                ledger_cli_main(
                    [
                        "--achados",
                        str(MCR_ACHADOS_PATH),
                        "--write-ledger",
                        str(out_path),
                    ]
                ),
                0,
            )
            self.assertTrue(out_path.is_file())
            self.assertEqual(
                ledger_cli_main(
                    [
                        "--achados",
                        str(MCR_ACHADOS_PATH),
                        "--write-ledger",
                        str(out_path),
                    ]
                ),
                1,
            )
            self.assertEqual(
                ledger_cli_main(
                    [
                        "--achados",
                        str(MCR_ACHADOS_PATH),
                        "--write-ledger",
                        str(out_path),
                        "--force",
                    ]
                ),
                0,
            )
            self.assertEqual(
                ledger_cli_main(
                    [
                        "--achados",
                        str(MCR_ACHADOS_PATH),
                        "--resumo",
                        str(MCR_RESUMO_PATH),
                        "--achados-dir",
                        str(MCR_ACHADOS_DIR),
                        "--check-ledger",
                        str(MCR_LEDGER_PATH),
                    ]
                ),
                0,
            )


class TestDispositionLedgerNegativeControls(unittest.TestCase):
    def _base_pair(self) -> tuple[list[dict], dict]:
        achados = [
            _synthetic_finding("base_ver_1", extracao="verificada_no_kernel", artigo=1),
            _synthetic_finding(
                "orig_nao_1",
                extracao="nao_verificada",
                artigo=3,
                extracao_motivo="cabecalho_artigo_nao_decodificavel",
            ),
            _synthetic_finding(
                "orig_nao_2",
                categoria="remissao_norma_revogada",
                extracao="nao_verificada",
                artigo=5,
                extracao_motivo="clausula_revogacao_nao_decodificavel",
            ),
        ]
        ledger = build_ledger_from_achados(achados, city="mcr")
        return achados, ledger

    def test_rejects_untracked_nao_verificada_regression(self) -> None:
        achados, ledger = self._base_pair()
        achados.append(
            _synthetic_finding("surprise_nao_9", extracao="nao_verificada", artigo=9)
        )
        errors = validate_disposition_ledger(
            ledger, achados, resumo=_synthetic_resumo(achados)
        )
        self.assertTrue(
            any(
                "Untracked nao_verificada finding" in e and "surprise_nao_9" in e
                for e in errors
            ),
            errors,
        )

    def test_rejects_baseline_verificada_downgrade_or_deletion(self) -> None:
        achados, ledger = self._base_pair()

        downgraded = copy.deepcopy(achados)
        downgraded[0]["extracao"] = "nao_verificada"
        errors = validate_disposition_ledger(
            ledger, downgraded, resumo=_synthetic_resumo(downgraded)
        )
        self.assertTrue(any("regressed to extracao" in e for e in errors), errors)
        self.assertTrue(any("count regression" in e for e in errors), errors)

        deleted = [a for a in achados if a["id"] != "base_ver_1"]
        errors = validate_disposition_ledger(
            ledger, deleted, resumo=_synthetic_resumo(deleted)
        )
        self.assertTrue(
            any("Baseline verificada_no_kernel finding missing" in e for e in errors),
            errors,
        )

    def test_rejects_silent_disappearance_of_pending_upgrade(self) -> None:
        achados, ledger = self._base_pair()
        trimmed = [a for a in achados if a["id"] != "orig_nao_1"]
        errors = validate_disposition_ledger(
            ledger, trimmed, resumo=_synthetic_resumo(trimmed)
        )
        self.assertTrue(any("disappeared silently" in e for e in errors), errors)

    def test_proved_as_stated_requires_valid_verified_successor_and_matching_locator(
        self,
    ) -> None:
        achados, ledger = self._base_pair()
        entry = next(
            e for e in ledger["nao_verificada_entries"] if e["id"] == "orig_nao_1"
        )
        entry["disposition"] = "proved_as_stated"
        entry["proved_successor_id"] = "upgraded_ver_1"

        upgraded_achados = [a for a in achados if a["id"] != "orig_nao_1"] + [
            _synthetic_finding(
                "upgraded_ver_1", extracao="verificada_no_kernel", artigo=3
            )
        ]
        self.assertEqual(
            validate_disposition_ledger(
                ledger, upgraded_achados, resumo=_synthetic_resumo(upgraded_achados)
            ),
            [],
        )

        # Rejects reusing a pre-existing baseline verified ID or original ID in-place.
        reused_ledger = copy.deepcopy(ledger)
        reused_entry = next(
            e
            for e in reused_ledger["nao_verificada_entries"]
            if e["id"] == "orig_nao_1"
        )
        reused_entry["proved_successor_id"] = "base_ver_1"
        errors = validate_disposition_ledger(
            reused_ledger,
            [a for a in achados if a["id"] != "orig_nao_1"],
        )
        self.assertTrue(
            any("cannot reuse frozen original id" in e for e in errors), errors
        )

        same_id_ledger = copy.deepcopy(ledger)
        same_id_entry = next(
            e
            for e in same_id_ledger["nao_verificada_entries"]
            if e["id"] == "orig_nao_1"
        )
        same_id_entry["proved_successor_id"] = "orig_nao_1"
        flipped_in_place = copy.deepcopy(achados)
        flipped_in_place[1]["extracao"] = "verificada_no_kernel"
        errors = validate_disposition_ledger(same_id_ledger, flipped_in_place)
        self.assertTrue(
            any("cannot reuse frozen original id" in e for e in errors), errors
        )

        # Rejects successor that changed artigo.
        moved_achados = copy.deepcopy(upgraded_achados)
        moved_achados[-1]["artigo"] = 99
        errors = validate_disposition_ledger(ledger, moved_achados)
        self.assertTrue(any("changed artigo" in e for e in errors), errors)

        # Rejects leaving stale original nao_verificada row alongside successor.
        stale_achados = [*achados, _synthetic_finding("upgraded_ver_1", artigo=3)]
        errors = validate_disposition_ledger(ledger, stale_achados)
        self.assertTrue(any("stale original row" in e for e in errors), errors)

    def test_proved_as_stated_rejects_swapped_same_locator_claims(self) -> None:
        # Two distinct inciso gaps in the same norma and artigo (mirrors LO 4739/2015 Art. 13).
        gap_a = _synthetic_finding(
            "gap_i_iii",
            categoria="salto_numeracao_inciso",
            extracao="nao_verificada",
            artigo=1300,
            payload={"anterior": 100, "posterior": 300, "sequencia": [100, 300]},
        )
        gap_b = _synthetic_finding(
            "gap_xi_xiii",
            categoria="salto_numeracao_inciso",
            extracao="nao_verificada",
            artigo=1300,
            payload={"anterior": 1100, "posterior": 1300, "sequencia": [1100, 1300]},
        )
        ledger = build_ledger_from_achados([gap_a, gap_b], city="mcr")

        ver_a = _synthetic_finding(
            "ver_i_iii",
            categoria="salto_numeracao_inciso",
            extracao="verificada_no_kernel",
            artigo=1300,
            payload={"anterior": 100, "posterior": 300, "sequencia": [100, 300]},
        )
        ver_b = _synthetic_finding(
            "ver_xi_xiii",
            categoria="salto_numeracao_inciso",
            extracao="verificada_no_kernel",
            artigo=1300,
            payload={"anterior": 1100, "posterior": 1300, "sequencia": [1100, 1300]},
        )
        entries_by_id = {e["id"]: e for e in ledger["nao_verificada_entries"]}
        entries_by_id["gap_i_iii"]["disposition"] = "proved_as_stated"
        entries_by_id["gap_i_iii"]["proved_successor_id"] = "ver_xi_xiii"
        entries_by_id["gap_xi_xiii"]["disposition"] = "proved_as_stated"
        entries_by_id["gap_xi_xiii"]["proved_successor_id"] = "ver_i_iii"

        errors = validate_disposition_ledger(ledger, [ver_a, ver_b])
        self.assertTrue(any("changed payload" in e for e in errors), errors)

    def test_shared_successor_validation_is_order_independent(self) -> None:
        base_rows = [
            _synthetic_finding("orig_a", extracao="nao_verificada", artigo=1),
            _synthetic_finding("orig_b", extracao="nao_verificada", artigo=2),
        ]
        shared_ver = _synthetic_finding(
            "shared_ver",
            categoria="salto_numeracao_artigo",
            extracao="verificada_no_kernel",
            artigo=1,
        )
        # Mixed as_stated + narrower_with_merged_reason must fail in BOTH entry orders.
        for order in (("orig_a", "orig_b"), ("orig_b", "orig_a")):
            ledger = build_ledger_from_achados(base_rows, city="mcr")
            by_id = {e["id"]: e for e in ledger["nao_verificada_entries"]}
            by_id["orig_a"]["disposition"] = "proved_as_stated"
            by_id["orig_a"]["proved_successor_id"] = "shared_ver"
            by_id["orig_b"]["disposition"] = "proved_narrower_claim"
            by_id["orig_b"]["narrower_claim_mapping"] = {
                "new_id": "shared_ver",
                "new_categoria": "salto_numeracao_artigo",
                "claim_change": "Consolidated witness.",
                "merged_reason": "Single merged range.",
            }
            ledger["nao_verificada_entries"] = [by_id[k] for k in order]
            errors = validate_disposition_ledger(ledger, [shared_ver])
            self.assertTrue(
                any("shared by multiple entries" in e for e in errors),
                (order, errors),
            )

        # Two proved_narrower_claim entries that both supply merged_reason succeed.
        merged_ledger = build_ledger_from_achados(base_rows, city="mcr")
        for entry in merged_ledger["nao_verificada_entries"]:
            entry["disposition"] = "proved_narrower_claim"
            entry["narrower_claim_mapping"] = {
                "new_id": "shared_ver",
                "new_categoria": "salto_numeracao_artigo",
                "claim_change": "Consolidated witness.",
                "merged_reason": "Single merged range.",
            }
        self.assertEqual(validate_disposition_ledger(merged_ledger, [shared_ver]), [])

    def test_proved_narrower_claim_requires_verified_mapped_successor(self) -> None:
        achados, ledger = self._base_pair()
        entry = next(
            e for e in ledger["nao_verificada_entries"] if e["id"] == "orig_nao_2"
        )
        entry["disposition"] = "proved_narrower_claim"
        entry["narrower_claim_mapping"] = {
            "new_id": "narrow_ver_2",
            "new_categoria": "remissao_cabecalho_revogado",
            "claim_change": "Narrowed to consolidated-header repeal witness.",
        }

        upgraded_achados = [a for a in achados if a["id"] != "orig_nao_2"] + [
            _synthetic_finding(
                "narrow_ver_2",
                categoria="remissao_cabecalho_revogado",
                extracao="verificada_no_kernel",
                artigo=5,
            )
        ]
        self.assertEqual(
            validate_disposition_ledger(
                ledger, upgraded_achados, resumo=_synthetic_resumo(upgraded_achados)
            ),
            [],
        )

        # Missing claim_change must fail.
        bad_ledger = copy.deepcopy(ledger)
        bad_entry = next(
            e for e in bad_ledger["nao_verificada_entries"] if e["id"] == "orig_nao_2"
        )
        bad_entry["narrower_claim_mapping"]["claim_change"] = "  "
        errors = validate_disposition_ledger(bad_ledger, upgraded_achados)
        self.assertTrue(
            any("narrower_claim_mapping requires" in e for e in errors), errors
        )

        # Unverified mapped successor must fail.
        unverified_achados = copy.deepcopy(upgraded_achados)
        unverified_achados[-1]["extracao"] = "nao_verificada"
        errors = validate_disposition_ledger(ledger, unverified_achados)
        self.assertTrue(
            any("expected 'verificada_no_kernel'" in e for e in errors), errors
        )

        # Same-ID in-place flip must fail.
        same_id_ledger = copy.deepcopy(ledger)
        same_id_entry = next(
            e
            for e in same_id_ledger["nao_verificada_entries"]
            if e["id"] == "orig_nao_2"
        )
        same_id_entry["narrower_claim_mapping"]["new_id"] = "orig_nao_2"
        flipped = copy.deepcopy(achados)
        flipped[2]["extracao"] = "verificada_no_kernel"
        flipped[2]["categoria"] = "remissao_cabecalho_revogado"
        errors = validate_disposition_ledger(same_id_ledger, flipped)
        self.assertTrue(
            any("cannot reuse frozen original id" in e for e in errors), errors
        )

        # Unrelated urn_origem without urn_origem_change must fail.
        other_law_achados = copy.deepcopy(upgraded_achados)
        other_law_achados[-1]["urn_origem"] = (
            "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-01-01;999"
        )
        errors = validate_disposition_ledger(ledger, other_law_achados)
        self.assertTrue(any("without urn_origem_change" in e for e in errors), errors)

    def test_corrected_false_positive_requires_reason_and_removal(self) -> None:
        achados, ledger = self._base_pair()
        entry = next(
            e for e in ledger["nao_verificada_entries"] if e["id"] == "orig_nao_1"
        )
        entry["disposition"] = "corrected_false_positive"
        entry["correction_reason"] = "Quoted amendment line was outside norma scope."

        cleaned = [a for a in achados if a["id"] != "orig_nao_1"]
        self.assertEqual(
            validate_disposition_ledger(
                ledger, cleaned, resumo=_synthetic_resumo(cleaned)
            ),
            [],
        )

        errors_still_present = validate_disposition_ledger(ledger, achados)
        self.assertTrue(
            any("still present in achados" in e for e in errors_still_present),
            errors_still_present,
        )

        entry["correction_reason"] = ""
        errors_blank = validate_disposition_ledger(ledger, cleaned)
        self.assertTrue(
            any("requires non-empty correction_reason" in e for e in errors_blank),
            errors_blank,
        )

    def test_blocked_on_source_requires_source_note_and_keeps_nao_verificada(
        self,
    ) -> None:
        achados, ledger = self._base_pair()
        entry = next(
            e for e in ledger["nao_verificada_entries"] if e["id"] == "orig_nao_2"
        )
        entry["disposition"] = "blocked_on_source"
        entry["blocked_source"] = "SAPL catalog lacks original 1979 decree PDF."

        self.assertEqual(
            validate_disposition_ledger(
                ledger, achados, resumo=_synthetic_resumo(achados)
            ),
            [],
        )

        # Silent disappearance of blocked entry must fail.
        removed = [a for a in achados if a["id"] != "orig_nao_2"]
        errors_missing = validate_disposition_ledger(ledger, removed)
        self.assertTrue(
            any("missing from achados" in e for e in errors_missing), errors_missing
        )

        entry["blocked_source"] = None
        errors_no_note = validate_disposition_ledger(ledger, achados)
        self.assertTrue(
            any("requires non-empty blocked_source" in e for e in errors_no_note),
            errors_no_note,
        )

    def test_rejects_duplicate_and_overlapping_ledger_ids(self) -> None:
        achados, ledger = self._base_pair()
        bad_ledger = copy.deepcopy(ledger)
        bad_ledger["nao_verificada_entries"].append(
            copy.deepcopy(bad_ledger["nao_verificada_entries"][0])
        )
        bad_ledger["baseline_verificada_ids"]["salto_numeracao_artigo"].append(
            "orig_nao_1"
        )
        errors = validate_disposition_ledger(bad_ledger, achados)
        self.assertTrue(
            any("Duplicate id in nao_verificada_entries" in e for e in errors), errors
        )
        self.assertTrue(any("appears in both" in e for e in errors), errors)

    def test_rejects_resumo_por_extracao_inflation(self) -> None:
        achados, ledger = self._base_pair()
        inflated_resumo = _synthetic_resumo(achados)
        inflated_resumo["por_extracao"]["verificada_no_kernel"] += 1
        inflated_resumo["por_extracao"]["nao_verificada"] -= 1
        errors = validate_disposition_ledger(ledger, achados, resumo=inflated_resumo)
        self.assertTrue(
            any("por_extracao.verificada_no_kernel" in e for e in errors), errors
        )
        self.assertTrue(any("por_extracao.nao_verificada" in e for e in errors), errors)


class TestPythonLeanFailClosedParityAndSiteHonesty(unittest.TestCase):
    def test_strict_fallback_renders_regra_sobre_dados_extraidos_and_detects_tampering(
        self,
    ) -> None:
        meta_verified = _make_meta(101, "LO", "101", "2024-03-01")
        text_verified = (
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º Disposição inicial.\n"
            "Art. 3º Disposição que salta o segundo artigo.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        meta_fallback = _make_meta(102, "LO", "102", "2024-03-02")
        text_fallback = (
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º Fica o Poder Executivo autorizado a abrir créditos suplementares para atender às despesas desta Lei.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        meta_struct_fallback = _make_meta(103, "LO", "103", "2024-03-03")
        text_struct_fallback = (
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º Disposição inicial.\n"
            "Art. 2º Último artigo sem artigo seguinte.\n"
            "§ 1º Único parágrafo no último artigo sem fronteira de fechamento.\n"
        )
        achados, _ = _run_fixture(
            [
                (meta_verified, text_verified),
                (meta_fallback, text_fallback),
                (meta_struct_fallback, text_struct_fallback),
            ]
        )
        rows = [asdict(a) for a in achados]
        extracao_modes = {row["extracao"] for row in rows}
        self.assertEqual(extracao_modes, {"verificada_no_kernel", "nao_verificada"})
        # Confirm both a rule-only category and a strict-scanner structural fail-closed category stay nao_verificada.
        fallback_cats = {
            row["categoria"] for row in rows if row["extracao"] == "nao_verificada"
        }
        self.assertIn("credito_adicional_sem_fonte_ou_ilimitado", fallback_cats)
        self.assertIn("paragrafo_unico_numerado", fallback_cats)

        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            achados_path = tmp_path / "achados.json"
            achados_path.write_text(
                json.dumps(rows, ensure_ascii=False, indent=2), encoding="utf-8"
            )
            lean_dir = tmp_path / "BrLaw" / "Achados"
            generate_lean(achados_path, tmp_path, module_name="TestCity")

            self.assertEqual(
                check_lean_theorem_parity(rows, lean_dir, module_prefix="TestCity"),
                [],
            )

            # Tampering a nao_verificada theorem type must fail parity.
            fallback_row = next(r for r in rows if r["extracao"] == "nao_verificada")
            verified_row = next(
                r for r in rows if r["extracao"] == "verificada_no_kernel"
            )
            shard = next(
                p
                for p in sorted(lean_dir.glob("TestCity*.lean"))
                if p.stem not in {"TestCityRoot", "TestCityFaixas"}
                and f"theorem {fallback_row['teorema']}"
                in p.read_text(encoding="utf-8")
            )
            orig_src = shard.read_text(encoding="utf-8")
            idx = orig_src.index(f"theorem {fallback_row['teorema']}")
            shard.write_text(
                orig_src[:idx]
                + orig_src[idx:].replace(
                    "BrLaw.Evidencia.RegraSobreDadosExtraidos",
                    "BrLaw.Evidencia.EvidenciaFake",
                    1,
                ),
                encoding="utf-8",
            )
            errors = check_lean_theorem_parity(rows, lean_dir, module_prefix="TestCity")
            self.assertTrue(
                any(
                    "instead of 'BrLaw.Evidencia.RegraSobreDadosExtraidos'" in e
                    for e in errors
                ),
                errors,
            )

            # Reverse tampering: giving a verificada_no_kernel theorem RegraSobreDadosExtraidos must fail parity.
            shard.write_text(orig_src, encoding="utf-8")
            v_shard = next(
                p
                for p in sorted(lean_dir.glob("TestCity*.lean"))
                if p.stem not in {"TestCityRoot", "TestCityFaixas"}
                and f"theorem {verified_row['teorema']}"
                in p.read_text(encoding="utf-8")
            )
            v_orig = v_shard.read_text(encoding="utf-8")
            v_idx = v_orig.index(f"theorem {verified_row['teorema']}")
            colon_idx = v_orig.index(":", v_idx)
            assign_idx = v_orig.index(":=", colon_idx)
            v_shard.write_text(
                v_orig[: colon_idx + 1]
                + " BrLaw.Evidencia.RegraSobreDadosExtraidos "
                + v_orig[assign_idx:],
                encoding="utf-8",
            )
            rev_errors = check_lean_theorem_parity(
                rows, lean_dir, module_prefix="TestCity"
            )
            self.assertTrue(
                any("non-evidence Lean result head" in e for e in rev_errors),
                rev_errors,
            )

            # Trivial-theorem tampering (`: True := by trivial`) must also fail parity.
            v_shard.write_text(
                v_orig[: colon_idx + 1] + " True := by trivial\n",
                encoding="utf-8",
            )
            trivial_errors = check_lean_theorem_parity(
                rows, lean_dir, module_prefix="TestCity"
            )
            self.assertTrue(
                any(
                    "non-evidence Lean result head 'True'" in e for e in trivial_errors
                ),
                trivial_errors,
            )

    def test_site_publication_keeps_nao_verificada_fallback_honest(self) -> None:
        meta_verified = _make_meta(201, "LO", "201", "2024-04-01")
        text_verified = (
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º Disposição inicial.\n"
            "Art. 3º Disposição que salta o segundo artigo.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        meta_fallback = _make_meta(202, "LO", "202", "2024-04-02")
        text_fallback = (
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º Fica o Poder Executivo autorizado a abrir créditos suplementares para atender às despesas desta Lei.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        achados, summary = _run_fixture(
            [(meta_verified, text_verified), (meta_fallback, text_fallback)]
        )
        # Mirror published MCR state where kernel-checked fallback theorems carry
        # evidencia="kernel_verified" alongside extracao="nao_verificada".
        for item in achados:
            item.evidencia = "kernel_verified"
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            res_dir = tmp_path / "resultados" / "mcr"
            docs_dir = tmp_path / "docs"
            write_results(achados, summary, res_dir)
            out_html = docs_dir / "index.html"
            count = generate_site(
                res_dir, out_html, use_cache=False, repo_root=tmp_path
            )
            self.assertEqual(count, len(achados))

            site = _load_generated_site(out_html)
            payload = site["payload"]
            por_extracao = payload["resumo"]["por_extracao"]
            expected_by_id = {item.id: item.extracao for item in achados}
            actual_by_id = {row["id"]: row["extracao"] for row in payload["rows"]}
            self.assertEqual(actual_by_id, expected_by_id)

            expected_verified = sum(
                1 for ext in expected_by_id.values() if ext == "verificada_no_kernel"
            )
            expected_fallback = sum(
                1 for ext in expected_by_id.values() if ext == "nao_verificada"
            )
            self.assertGreaterEqual(expected_verified, 1)
            self.assertGreaterEqual(expected_fallback, 1)
            self.assertEqual(por_extracao["verificada_no_kernel"], expected_verified)
            self.assertEqual(por_extracao["nao_verificada"], expected_fallback)
            for row in payload["rows"]:
                if expected_by_id[row["id"]] == "nao_verificada":
                    self.assertEqual(row["evidencia"], "kernel_verified")
                    self.assertEqual(row["extracao"], "nao_verificada")

    def test_parity_ignores_unsplit_and_sharded_faixas_witness_files(self) -> None:
        meta = _make_meta(301, "LO", "301", "2024-05-01")
        text = (
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º Disposição inicial.\n"
            "Art. 3º Disposição que salta o segundo artigo.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture([(meta, text)])
        rows = [asdict(a) for a in achados]

        def _range(i: int) -> dict:
            return {
                "urn": f"urn:lex:br;parana;testcity:municipal:lei:2024-05-01;{i}",
                "norma": f"LO {i}/2024",
                "artigo": i * 100,
                "paragrafo": 0,
                "inciso": 0,
                "range_start": 0,
                "range_end": 20,
                "min_value": 100,
                "max_value": 200 + i,
                "unit": "UFM",
                "operative": True,
                "ordered": True,
            }

        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            achados_path = tmp_path / "achados.json"
            achados_path.write_text(
                json.dumps(rows, ensure_ascii=False), encoding="utf-8"
            )
            faixas_path = tmp_path / "faixas_multa.json"
            lean_dir = tmp_path / "BrLaw" / "Achados"

            # Unsplit witness shard (<= shard_size) is ignored by parity.
            faixas_path.write_text(
                json.dumps({"ranges": [_range(1)], "pairs": []}), encoding="utf-8"
            )
            generate_lean(achados_path, tmp_path, module_name="TestCity", shard_size=2)
            self.assertTrue((lean_dir / "TestCityFaixas.lean").is_file())
            self.assertEqual(
                check_lean_theorem_parity(rows, lean_dir, module_prefix="TestCity"),
                [],
            )

            # Overflow witness shards (TestCityFaixas_testemunhos[01]*.lean) are ignored by parity.
            faixas_path.write_text(
                json.dumps({"ranges": [_range(i) for i in range(1, 6)], "pairs": []}),
                encoding="utf-8",
            )
            generate_lean(achados_path, tmp_path, module_name="TestCity", shard_size=2)
            split_files = sorted(lean_dir.glob("TestCityFaixas_testemunhos*.lean"))
            self.assertGreaterEqual(len(split_files), 2)
            self.assertEqual(
                check_lean_theorem_parity(rows, lean_dir, module_prefix="TestCity"),
                [],
            )


if __name__ == "__main__":
    unittest.main()
