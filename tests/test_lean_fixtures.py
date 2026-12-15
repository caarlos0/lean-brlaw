"""Opt-in Lean 4 kernel fixture tests and suite-discovery guardrails."""

from __future__ import annotations

import csv
import json
import os
import re
import shutil
import subprocess
import tempfile
import unittest
from dataclasses import asdict
from pathlib import Path
from unittest import mock

from scripts.analyze import analyze_corpus, write_results
from scripts.gen_lean import _render_module, generate_lean
from scripts.parse_norma import parse_norma_text
from scripts.sources.sapl import NormaMeta, save_catalog
from tests._fixtures import (
    LRF_ART44_AMOUNT,
    LRF_ART44_DIRECT,
    LRF_ART44_SOURCE,
    _build_negative_control_cases,
    _load_generated_site,
    _lrf_art44_text,
    _make_meta,
    _run_fixture,
)

REPO_ROOT = Path(__file__).resolve().parent.parent
DISCOVERY_ARGS = "python -m unittest discover -s tests -p 'test_lean_fixtures.py' -v"


def _require_lean_fixture_lake(tc: unittest.TestCase, reason: str) -> str:
    if os.environ.get("RUN_LEAN_FIXTURES") != "1":
        tc.skipTest(f"Set RUN_LEAN_FIXTURES=1 to {reason}")
    lake = shutil.which("lake")
    tc.assertIsNotNone(lake, "RUN_LEAN_FIXTURES=1 requires `lake` in PATH")
    assert lake is not None
    return lake


def _mk_synthetic_meta(
    sid: int, data: str = "2024-06-15", ano: int = 2024
) -> NormaMeta:
    return NormaMeta(
        urn=f"urn:lex:br;parana;marechal.candido.rondon:municipal:lei:{data};{sid}",
        source_id=sid,
        tipo_id=1,
        tipo_sigla="LO",
        tipo_descricao="Lei Ordinária",
        numero=str(sid),
        ano=ano,
        data=data,
        data_publicacao=data,
        ementa=f"Norma sintética {sid}",
        url_norma=f"https://example.org/norma/{sid}",
        url_pdf=None,
    )


class TestLeanFixtureSuiteGuard(unittest.TestCase):
    def test_lean_fixture_opt_in_fails_when_lake_missing(self) -> None:
        with mock.patch.dict(os.environ, {}, clear=False):
            os.environ.pop("RUN_LEAN_FIXTURES", None)
            with self.assertRaises(unittest.SkipTest):
                _require_lean_fixture_lake(self, "verify Lean fixtures")
        with mock.patch.dict(os.environ, {"RUN_LEAN_FIXTURES": "0"}, clear=False):
            with self.assertRaises(unittest.SkipTest):
                _require_lean_fixture_lake(self, "verify Lean fixtures")
        with mock.patch.dict(os.environ, {"RUN_LEAN_FIXTURES": "1"}, clear=False):
            with mock.patch("shutil.which", return_value=None):
                with self.assertRaises(AssertionError):
                    _require_lean_fixture_lake(self, "verify Lean fixtures")

    def test_no_lean_fixture_gating_outside_this_module(self) -> None:
        tests_dir = REPO_ROOT / "tests"
        this_file = Path(__file__).resolve()
        offenders: list[str] = []
        for path in sorted(tests_dir.rglob("*.py")):
            if path.resolve() == this_file:
                continue
            source = path.read_text(encoding="utf-8")
            for token in ("_require_lean_fixture_lake", "RUN_LEAN_FIXTURES"):
                if token in source:
                    offenders.append(f"{path.relative_to(REPO_ROOT)}: {token}")
        self.assertEqual(
            offenders,
            [],
            "Lean fixture gating must live only in tests/test_lean_fixtures.py so Taskfile and CI auto-discover every Lean test.",
        )

    def test_taskfile_python_test_blocks_inherited_lean_fixture_opt_in(self) -> None:
        taskfile = (REPO_ROOT / "Taskfile.yaml").read_text(encoding="utf-8")
        test_block = re.search(r"(?ms)^  test:\n(.*?)(?=^  \S|\Z)", taskfile)
        fixtures_block = re.search(
            r"(?ms)^  test:lean:fixtures:\n(.*?)(?=^  \S|\Z)", taskfile
        )
        analyze_block = re.search(r"(?ms)^  analyze:\n(.*?)(?=^  \S|\Z)", taskfile)
        check_block = re.search(r"(?ms)^  check:\n(.*?)(?=^  \S|\Z)", taskfile)
        self.assertIsNotNone(test_block)
        self.assertIsNotNone(fixtures_block)
        self.assertIsNotNone(analyze_block)
        self.assertIsNotNone(check_block)

        assert (
            test_block is not None
            and fixtures_block is not None
            and analyze_block is not None
            and check_block is not None
        )
        self.assertIn(
            "RUN_LEAN_FIXTURES=0 uv run python -m unittest discover -s tests -v",
            test_block.group(1),
        )
        build_pos = fixtures_block.group(1).find("lake build BrLaw")
        opt_in_cmd = f"RUN_LEAN_FIXTURES=1 uv run {DISCOVERY_ARGS}"
        opt_in_pos = fixtures_block.group(1).find(opt_in_cmd)
        self.assertGreaterEqual(build_pos, 0)
        self.assertGreater(opt_in_pos, build_pos)
        self.assertNotIn("tests.test_pipeline.", fixtures_block.group(1))

        ci_yml = (REPO_ROOT / ".github" / "workflows" / "ci.yml").read_text(
            encoding="utf-8"
        )
        lean_job = re.search(r"(?ms)^  lean:\n(.*?)(?=^  \S|\Z)", ci_yml)
        self.assertIsNotNone(lean_job)
        assert lean_job is not None
        ci_build_pos = lean_job.group(1).find("lake build BrLaw")
        ci_discover_cmd = f"uv run --locked {DISCOVERY_ARGS}"
        ci_discover_pos = lean_job.group(1).find(ci_discover_cmd)
        self.assertIn('RUN_LEAN_FIXTURES: "1"', lean_job.group(1))
        self.assertGreaterEqual(ci_build_pos, 0)
        self.assertGreater(ci_discover_pos, ci_build_pos)
        self.assertNotIn("tests.test_pipeline.", lean_job.group(1))

        self.assertIn(
            "--skip-fetch --skip-download --no-ocr --verify-lean",
            analyze_block.group(1),
        )

        test_pos = check_block.group(1).find("task: test\n")
        fixtures_pos = check_block.group(1).find("task: test:lean:fixtures")
        analyze_pos = check_block.group(1).find("task: analyze")
        self.assertGreaterEqual(test_pos, 0)
        self.assertGreater(fixtures_pos, test_pos)
        self.assertGreater(analyze_pos, fixtures_pos)
        self.assertNotIn("scripts.run_mcr", check_block.group(1))
        self.assertRegex(
            check_block.group(1)[analyze_pos:], r'(?m)^\s+CLI_ARGS:\s*""\s*$'
        )

        task_bin = shutil.which("task")
        if task_bin:
            dry_analyze = subprocess.run(
                [task_bin, "--dry", "analyze", "--", "--workers", "1"],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(
                dry_analyze.returncode, 0, dry_analyze.stderr + dry_analyze.stdout
            )
            self.assertIn(
                "--verify-lean --workers 1", dry_analyze.stdout + dry_analyze.stderr
            )

            dry_check = subprocess.run(
                [task_bin, "--dry", "check", "--", "--dry-run"],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(
                dry_check.returncode, 0, dry_check.stderr + dry_check.stdout
            )
            combined = dry_check.stdout + dry_check.stderr
            self.assertIn("--verify-lean", combined)
            self.assertNotIn("--dry-run", combined)


class TestLeanKernelFixtures(unittest.TestCase):
    def test_verified_evidence_theorems_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify extracted-evidence theorems under Lean"
        )
        meta = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;7001",
            source_id=7001,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="7001",
            ano=2024,
            data="2024-06-15",
            data_publicacao="2024-06-10",
            ementa="Teste todas as seis categorias verificadas no kernel",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/7001",
            url_pdf=None,
        )
        text = (
            "Art. 1º Fica aberto crédito adicional suplementar no valor de R$ 100.000,00 (duzentos mil reais):\n"
            "3.3.90.30.0000 - Material de Consumo R$ 40.000,00\n"
            "3.3.90.39.0000 - Serviços R$ 50.000,00\n"
            "TOTAL R$ 100.000,00\n"
            "Art. 2º O relatório será entregue até 1º de junho de 2024 e o prazo encerra em 31 de abril de 2024.\n"
            "Art. 3º Pela infração ao art. 2º desta Lei, aplicável ao proprietário, multa de 80 a 30 UFM.\n"
            "Art. 10º Dez com ordinal indevido.\n"
        )
        achados, summary = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
        expected_cats = {
            "data_impossivel",
            "formatacao_artigo_lc95",
            "publicacao_anterior_sancao",
            "prazo_vencido_na_publicacao",
            "numeral_extenso_divergente",
            "credito_adicional_soma_incorreta",
            "multa_faixa_invertida",
        }
        verified = [a for a in achados if a.categoria in expected_cats]
        self.assertEqual({a.categoria for a in verified}, expected_cats)
        for a in verified:
            self.assertEqual(
                a.extracao, "verificada_no_kernel", f"{a.categoria} was not verified"
            )

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(verified, summary, out_dir)
            achados_path = out_dir / "achados.json"
            self.assertEqual(
                generate_lean(achados_path, root, module_name="ValidAll"), len(verified)
            )
            valid_lean = root / "BrLaw" / "Achados" / "ValidAll.lean"
            valid_code = valid_lean.read_text(encoding="utf-8")
            self.assertIn("BrLaw.Evidencia.DataExtraidaConfere", valid_code)
            self.assertIn("BrLaw.Evidencia.ArtigoFormatacaoLC95Confere", valid_code)
            self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", valid_code)

            ok = subprocess.run(
                [lake, "env", "lean", str(valid_lean)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stderr + ok.stdout)

            tampered_lean = root / "BrLaw" / "Achados" / "TamperedLean.lean"
            tampered_code = valid_code.replace(" 31 4 2024 :=", " 30 2 2024 :=")
            self.assertNotEqual(tampered_code, valid_code)
            tampered_lean.write_text(tampered_code, encoding="utf-8")
            bad = subprocess.run(
                [lake, "env", "lean", str(tampered_lean)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertNotEqual(
                bad.returncode,
                0,
                "Tampered DataExtraidaConfere theorem unexpectedly compiled",
            )

            # Bypass Python validation by mutating generated Lean literals for ArtigoFormatacaoLC95Confere.
            lc95_lean_mutations = [
                (
                    "lc95_tampered_numero",
                    " 10 true true 20240615 :=",
                    " 11 true true 20240615 :=",
                ),
                (
                    "lc95_tampered_cutoff",
                    '\\"data\\":\\"2024-06-15\\"',
                    '\\"data\\":\\"1998-05-27\\"',
                ),
                (
                    "lc95_tampered_origin",
                    'ponteiroJson := "/data"',
                    'ponteiroJson := "/data_publicacao"',
                ),
            ]
            for mut_name, old_lit, new_lit in lc95_lean_mutations:
                with self.subTest(lean_mutation=mut_name):
                    mut_code = valid_code.replace(old_lit, new_lit, 1)
                    self.assertNotEqual(mut_code, valid_code)
                    mut_lean = root / "BrLaw" / "Achados" / f"{mut_name}.lean"
                    mut_lean.write_text(mut_code, encoding="utf-8")
                    res = subprocess.run(
                        [lake, "env", "lean", str(mut_lean)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        res.returncode,
                        0,
                        f"Tampered ArtigoFormatacaoLC95Confere ({mut_name}) unexpectedly compiled",
                    )

            # High-symbol canonical Roman numeral (288 = CCLXXXVIII) must compile in Lean without fuel truncation.
            meta_288 = _mk_synthetic_meta(91288, data="2024-06-15", ano=2024)
            txt_288 = (
                "Art. 1º Regra:\n"
                "CCLXXXVIII - primeiro item duzentos e oitenta e oito;\n"
                "CCLXXXVIII - segundo item duzentos e oitenta e oito.\n"
            )
            ach_288, _ = analyze_corpus(
                [meta_288], {meta_288.urn: parse_norma_text(txt_288)}
            )
            dup_288 = [a for a in ach_288 if a.categoria == "inciso_duplicado"]
            self.assertEqual(len(dup_288), 1)
            self.assertEqual(dup_288[0].extracao, "verificada_no_kernel")
            code_288, count_288 = _render_module("Roman288", [asdict(dup_288[0])])
            self.assertEqual(count_288, 1)
            self.assertIn("BrLaw.Evidencia.DuplicadoExtraidoConfere", code_288)
            self.assertIn(".inciso [28800]", code_288)
            lean_288 = root / "BrLaw" / "Achados" / "Roman288.lean"
            lean_288.write_text(code_288, encoding="utf-8")
            ok_288 = subprocess.run(
                [lake, "env", "lean", str(lean_288)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                ok_288.returncode,
                0,
                f"Expected CCLXXXVIII DuplicadoExtraidoConfere theorem to compile:\n{ok_288.stdout}\n{ok_288.stderr}",
            )

            # Nonbreaking space (U+00A0) after Art. period must compile in Lean identically to Python.
            meta_nbsp = _mk_synthetic_meta(91289, data="2024-06-15", ano=2024)
            txt_nbsp = "Art.\u00a01º Um.\nArt. 3º Três.\n"
            ach_nbsp, _ = analyze_corpus(
                [meta_nbsp], {meta_nbsp.urn: parse_norma_text(txt_nbsp)}
            )
            gap_nbsp = [a for a in ach_nbsp if a.categoria == "salto_numeracao_artigo"]
            self.assertEqual(len(gap_nbsp), 1)
            self.assertEqual(gap_nbsp[0].extracao, "verificada_no_kernel")
            code_nbsp, count_nbsp = _render_module("NbspGap", [asdict(gap_nbsp[0])])
            self.assertEqual(count_nbsp, 1)
            self.assertIn("BrLaw.Evidencia.SaltoExtraidoConfere", code_nbsp)
            self.assertIn(".artigo 100 300", code_nbsp)
            lean_nbsp = root / "BrLaw" / "Achados" / "NbspGap.lean"
            lean_nbsp.write_text(code_nbsp, encoding="utf-8")
            ok_nbsp = subprocess.run(
                [lake, "env", "lean", str(lean_nbsp)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                ok_nbsp.returncode,
                0,
                f"Expected U+00A0 SaltoExtraidoConfere theorem to compile:\n{ok_nbsp.stdout}\n{ok_nbsp.stderr}",
            )

            # Compact Roman hyphen (e.g. "V- ações;", "VII-", "XI-") must compile in Lean identically to Python.
            meta_compact = _mk_synthetic_meta(91291, data="2024-06-15", ano=2024)
            txt_compact = (
                "Art. 1º Compete ao órgão:\n"
                "V- ações iniciais;\n"
                "VI - ações intermediárias;\n"
                "V- ações repetidas;\n"
                "VII- ações finais;\n"
                "XI- ações complementares;\n"
            )
            ach_compact, _ = analyze_corpus(
                [meta_compact], {meta_compact.urn: parse_norma_text(txt_compact)}
            )
            dup_compact = [a for a in ach_compact if a.categoria == "inciso_duplicado"]
            self.assertEqual(len(dup_compact), 1)
            self.assertEqual(dup_compact[0].extracao, "verificada_no_kernel")
            code_compact, count_compact = _render_module(
                "CompactHyphen", [asdict(dup_compact[0])]
            )
            self.assertEqual(count_compact, 1)
            self.assertIn("BrLaw.Evidencia.DuplicadoExtraidoConfere", code_compact)
            self.assertIn(".inciso [500]", code_compact)
            lean_compact = root / "BrLaw" / "Achados" / "CompactHyphen.lean"
            lean_compact.write_text(code_compact, encoding="utf-8")
            ok_compact = subprocess.run(
                [lake, "env", "lean", "-M", "2048", str(lean_compact)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                ok_compact.returncode,
                0,
                f"Expected compact Roman hyphen DuplicadoExtraidoConfere theorem to compile:\n{ok_compact.stdout}\n{ok_compact.stderr}",
            )

            # Long structural span (~6,900 codepoints, reproducing the MCR-01036 / 6,939-char worst-case
            # failure shape) must emit chunked `trechoPartes` and compile under -M 2048 via decide +kernel.
            meta_long = _mk_synthetic_meta(91290, data="2024-06-15", ano=2024)
            filler_line = (
                "Disposição regulamentar contínua com acentuação portuguesa: "
                "órgãos municipais, funções administrativas, parágrafos, dotações e critérios técnicos.\n"
            )
            txt_long = (
                "Art. 1º Disposição introdutória.\n"
                "Art. 2º Regra inicial com corpo normativo extenso.\n"
                + filler_line * 44
                + "Art. 2º Repetição após recorte extenso em múltiplos blocos UTF-8.\n"
            )
            self.assertGreater(len(txt_long), 6000)
            self.assertLess(len(txt_long), 8192)
            ach_long, _ = analyze_corpus(
                [meta_long], {meta_long.urn: parse_norma_text(txt_long)}
            )
            dup_long = [a for a in ach_long if a.categoria == "numeracao_duplicada"]
            self.assertEqual(len(dup_long), 1)
            self.assertEqual(dup_long[0].extracao, "verificada_no_kernel")
            code_long, count_long = _render_module("LongRecorte", [asdict(dup_long[0])])
            self.assertEqual(count_long, 1)
            self.assertIn("trechoPartes := [", code_long)
            self.assertIn('trechoExato := "", ', code_long)
            self.assertIn(
                "BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes", code_long
            )
            self.assertIn("decide +kernel", code_long)
            self.assertNotIn("native_decide", code_long)
            self.assertNotIn("sorry", code_long)
            self.assertNotIn("axiom ", code_long)
            lean_long = root / "BrLaw" / "Achados" / "LongRecorte.lean"
            lean_long.write_text(code_long, encoding="utf-8")
            ok_long = subprocess.run(
                [lake, "env", "lean", "-M", "2048", str(lean_long)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                ok_long.returncode,
                0,
                f"Expected ~6.9k-char chunked DuplicadoExtraidoConfere theorem to compile under -M 2048:\n{ok_long.stdout}\n{ok_long.stderr}",
            )

            meta_single = _mk_synthetic_meta(91295, data="2024-06-15", ano=2024)
            txt_single = (
                "Art. 1º "
                + ("disposição regulamentar " * 305)
                + "\nArt. 1º Repetição após linha física longa única.\n"
            )
            self.assertGreater(len(txt_single), 7000)
            self.assertLess(len(txt_single), 8192)
            ach_single, _ = analyze_corpus(
                [meta_single], {meta_single.urn: parse_norma_text(txt_single)}
            )
            dup_single = [a for a in ach_single if a.categoria == "numeracao_duplicada"]
            self.assertEqual(len(dup_single), 1)
            self.assertEqual(dup_single[0].extracao, "verificada_no_kernel")
            code_single, count_single = _render_module(
                "LongSingleLineRecorte", [asdict(dup_single[0])]
            )
            self.assertEqual(count_single, 1)
            self.assertIn("BrLaw.Evidencia.escanearParte_sem_quebra", code_single)
            self.assertIn("decide +kernel", code_single)
            self.assertNotIn("native_decide", code_single)
            self.assertNotIn("sorry", code_single)
            self.assertNotIn("axiom ", code_single)
            lean_single = root / "BrLaw" / "Achados" / "LongSingleLineRecorte.lean"
            lean_single.write_text(code_single, encoding="utf-8")
            ok_single = subprocess.run(
                [lake, "env", "lean", "-M", "2048", str(lean_single)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                ok_single.returncode,
                0,
                f"Expected ~7.3k-char single-line DuplicadoExtraidoConfere theorem to compile under -M 2048:\n{ok_single.stdout}\n{ok_single.stderr}",
            )

            meta_acc = _mk_synthetic_meta(91297, data="2024-06-15", ano=2024)
            txt_acc = (
                "Art. 1º Disposições gerais:\n"
                "I - primeira regra municipal.\n"
                + ("Observação complementar de controle interno.\n" * 6)
                + "Observação (revogådo).\n"
                + "I - primeira regra repetida.\n"
            )
            self.assertGreater(len(txt_acc.encode("utf-8")), 192)
            ach_acc, _ = analyze_corpus(
                [meta_acc], {meta_acc.urn: parse_norma_text(txt_acc)}
            )
            dup_acc = [a for a in ach_acc if a.categoria == "inciso_duplicado"]
            self.assertEqual(len(dup_acc), 1)
            self.assertEqual(dup_acc[0].extracao, "verificada_no_kernel")
            code_acc, count_acc = _render_module(
                "AccentedRevokedMarker", [asdict(dup_acc[0])]
            )
            self.assertEqual(count_acc, 1)
            self.assertIn("trechoPartes := [", code_acc)
            self.assertIn("(.texto, true)", code_acc)
            self.assertIn("decide +kernel", code_acc)
            lean_acc = root / "BrLaw" / "Achados" / "AccentedRevokedMarker.lean"
            lean_acc.write_text(code_acc, encoding="utf-8")
            ok_acc = subprocess.run(
                [lake, "env", "lean", "-M", "2048", str(lean_acc)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                ok_acc.returncode,
                0,
                f"Expected chunked duplicate-inciso theorem with accented '(revogådo)' marker to compile under -M 2048:\n{ok_acc.stdout}\n{ok_acc.stderr}",
            )

    def test_brlaw_relationships_module_verifies_in_kernel(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify BrLaw.Relationships decide +kernel fixtures"
        )
        rel_lean = REPO_ROOT / "BrLaw" / "Relationships.lean"
        source = rel_lean.read_text(encoding="utf-8")
        self.assertIn("decide +kernel", source)
        for forbidden in ("sorry", "axiom", "native_decide"):
            self.assertNotRegex(source, rf"\b{forbidden}\b")
        proc = subprocess.run(
            [lake, "env", "lean", "-M", "2048", str(rel_lean)],
            cwd=REPO_ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(
            proc.returncode,
            0,
            f"BrLaw/Relationships.lean failed Lean kernel check:\n{proc.stdout}\n{proc.stderr}",
        )

    def test_corpus_active_rows_verify_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(self, "verify real corpus rows under Lean")
        if not (REPO_ROOT / "data" / "mcr").is_dir():
            self.skipTest("data/mcr/ corpus cache not present")
        corpus_path = REPO_ROOT / "resultados" / "mcr" / "achados.json"
        if not corpus_path.exists():
            self.skipTest("resultados/mcr/achados.json not present")
        raw_items = json.loads(corpus_path.read_text(encoding="utf-8"))
        target_cats = {
            "data_impossivel",
            "publicacao_anterior_sancao",
            "prazo_vencido_na_publicacao",
            "numeral_extenso_divergente",
            "credito_adicional_soma_incorreta",
            "multa_faixa_invertida",
        }
        selected = []
        for item in raw_items:
            if item.get("categoria") not in target_cats:
                continue
            copy_item = json.loads(json.dumps(item))
            copy_item["extracao"] = "verificada_no_kernel"
            if copy_item["categoria"] == "numeral_extenso_divergente":
                ev0 = copy_item["evidencias"][0]
                if ev0["trecho_exato"].startswith(("Cr$", "CR$")) and not any(
                    ev.get("papel") == "data_norma" for ev in copy_item["evidencias"]
                ):
                    m_date = re.search(r"(\d{4}-\d{2}-\d{2})", copy_item["urn_origem"])
                    self.assertIsNotNone(m_date)
                    d_iso = m_date.group(1)
                    copy_item["evidencias"].append(
                        {
                            "papel": "data_norma",
                            "tipo_fonte": "catalogo_sapl",
                            "urn": ev0["urn"],
                            "source_id": ev0["source_id"],
                            "snapshot": f"catalog.json?source_id={ev0['source_id']}",
                            "sha256": "0" * 64,
                            "trecho_exato": f'"data":"{d_iso}"',
                            "inicio": 0,
                            "fim": 19,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "ponteiro_json": "/data",
                        }
                    )
            selected.append(copy_item)
        self.assertGreaterEqual(len(selected), 36)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            in_path = root / "corpus_target.json"
            in_path.write_text(
                json.dumps(selected, ensure_ascii=False), encoding="utf-8"
            )
            n = generate_lean(in_path, root, module_name="CorpusVerified")
            self.assertEqual(n, len(selected))
            lean_file = root / "BrLaw" / "Achados" / "CorpusVerified.lean"
            lean_code = lean_file.read_text(encoding="utf-8")
            self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", lean_code)
            res = subprocess.run(
                [lake, "env", "lean", str(lean_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stderr + res.stdout)

    def test_negative_control_theorems_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify negative-control theorems under Lean"
        )

        cases = _build_negative_control_cases()
        items = []
        for idx, case in enumerate(cases, start=1):
            achados, _ = _run_fixture(
                case["bad"],
                quorum_config=case.get("quorum_config"),
                votacoes=case.get("votacoes_bad"),
            )
            matched = [a for a in achados if a.categoria == case["categoria"]]
            self.assertEqual(len(matched), 1)
            finding = matched[0]
            finding.id = f"NC-{idx:05d}"
            finding.teorema = f"nc_{case['name']}_{idx:03d}"
            items.append(asdict(finding))

        content, count = _render_module("NegativeControls", items)
        self.assertEqual(count, len(items))

        with tempfile.TemporaryDirectory() as tmp:
            shard = Path(tmp) / "NegativeControls.lean"
            shard.write_text(content, encoding="utf-8")
            res = subprocess.run(
                [lake, "env", "lean", str(shard)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stdout + "\n" + res.stderr)

            # Flip one proposition assertion in a scratch copy and require Lean to reject it
            flipped = content.replace(
                "31 4 2024 := by decide +kernel",
                "30 4 2024 := by decide +kernel",
                1,
            )
            self.assertNotEqual(flipped, content)
            bad_shard = Path(tmp) / "NegativeControlsBad.lean"
            bad_shard.write_text(flipped, encoding="utf-8")
            bad_res = subprocess.run(
                [lake, "env", "lean", str(bad_shard)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertNotEqual(
                bad_res.returncode, 0, "Expected Lean to reject flipped proposition"
            )

    def test_verify_lean_cli_publishes_kernel_verified(self) -> None:
        _require_lean_fixture_lake(
            self, "verify CLI --verify-lean promotion under Lean"
        )
        from scripts import run_mcr

        meta = _make_meta(
            7002, "LO", "7002", "2024-03-01", data_publicacao="2024-03-02"
        )
        text = "Art. 1º O prazo encerra em 31 de abril de 2024.\n"

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in ("lakefile.toml", "lean-toolchain", "BrLaw.lean"):
                shutil.copy2(REPO_ROOT / name, root / name)
            shutil.copytree(
                REPO_ROOT / "BrLaw",
                root / "BrLaw",
                ignore=shutil.ignore_patterns("Achados", "Achados.lean"),
            )

            data_dir = root / "data" / "mcr"
            txt_dir = data_dir / "txt"
            txt_dir.mkdir(parents=True, exist_ok=True)
            save_catalog([meta], data_dir / "catalog.json")
            (txt_dir / f"{meta.source_id}.txt").write_text(text, encoding="utf-8")

            with (
                mock.patch.object(
                    run_mcr,
                    "iter_normas",
                    side_effect=AssertionError("unexpected live fetch"),
                ),
                mock.patch.object(
                    run_mcr,
                    "download_pdf",
                    side_effect=AssertionError("unexpected PDF download"),
                ),
            ):
                run_mcr.main(
                    [
                        "--tipos",
                        "1",
                        "--skip-fetch",
                        "--skip-download",
                        "--no-ocr",
                        "--verify-lean",
                    ],
                    repo_root=root,
                )

            out_dir = root / "resultados" / "mcr"
            persisted_json = json.loads(
                (out_dir / "achados.json").read_text(encoding="utf-8")
            )
            self.assertEqual(len(persisted_json), 1)
            self.assertEqual(persisted_json[0]["categoria"], "data_impossivel")
            self.assertEqual(persisted_json[0]["evidencia"], "kernel_verified")

            with (out_dir / "achados.csv").open(
                "r", encoding="utf-8", newline=""
            ) as fp:
                csv_rows = list(csv.DictReader(fp))
            self.assertEqual(len(csv_rows), 1)
            self.assertEqual(csv_rows[0]["evidencia"], "kernel_verified")

            embedded_rows = _load_generated_site(root / "docs" / "index.html")[
                "payload"
            ]["rows"]
            self.assertEqual(len(embedded_rows), 1)
            self.assertEqual(embedded_rows[0]["evidencia"], "kernel_verified")

    def test_nbsp_repeal_witness_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify U+00A0 repeal witness under Lean kernel"
        )
        lo_base = _make_meta(100, "LO", "10", "2010-05-10")
        lo_qual = _make_meta(101, "LO", "20", "2015-03-01")
        lo_src = _make_meta(102, "LO", "30", "2020-08-10")
        ach_nbsp, _ = _run_fixture(
            [
                (lo_base, "Art. 1º Regra base.\n"),
                (lo_qual, "Art. 1º Fica revogada a Lei\u00a0nº 10/2010.\n"),
                (lo_src, "Art. 1º Aplica-se a Lei nº 10/2010.\n"),
            ]
        )
        rem_nbsp = [a for a in ach_nbsp if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_nbsp), 1)
        self.assertEqual(rem_nbsp[0].extracao, "verificada_no_kernel")
        rem_nbsp[0].id = "NBSP-00001"
        rem_nbsp[0].teorema = "nbsp_repeal_witness"
        nbsp_lean, nbsp_count = _render_module("NbspRepealCheck", [asdict(rem_nbsp[0])])
        self.assertEqual(nbsp_count, 1)
        self.assertIn("BrLaw.Evidencia.RemissaoNormaRevogadaConfere", nbsp_lean)
        with tempfile.TemporaryDirectory() as tmp:
            nbsp_file = Path(tmp) / "nbsp_repeal.lean"
            nbsp_file.write_text(nbsp_lean, encoding="utf-8")
            res_nbsp = subprocess.run(
                [lake, "env", "lean", str(nbsp_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                res_nbsp.returncode, 0, res_nbsp.stdout + "\n" + res_nbsp.stderr
            )

    def test_dl_quorum_witness_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify DL quorum witness under Lean kernel"
        )
        dl_q = _make_meta(120, "DL", "12", "2024-05-10", materia_id=9920)
        dl_cfg = {"membros": 13, "regras_por_tipo": {"DL": "maioriaAbsoluta"}}
        dl_vots = [
            {
                "id": 9921,
                "materia": 9920,
                "numero_votos_sim": 6,
                "numero_votos_nao": 5,
                "numero_votos_abstencoes": 1,
                "resultado_nome": "Aprovado",
                "resultado_natureza": "A",
            }
        ]
        ach_dl, _ = analyze_corpus([dl_q], {}, quorum_config=dl_cfg, votacoes=dl_vots)
        qa_dl = [a for a in ach_dl if a.categoria == "quorum_insuficiente"]
        self.assertEqual(len(qa_dl), 1)
        self.assertEqual(qa_dl[0].extracao, "verificada_no_kernel")
        qa_dl[0].id = "DL-00001"
        qa_dl[0].teorema = "dl_quorum_shortfall"
        dl_lean, dl_count = _render_module("DlQuorumCheck", [asdict(qa_dl[0])])
        self.assertEqual(dl_count, 1)
        self.assertIn("BrLaw.Quorum.QuorumInsuficienteConfere", dl_lean)
        with tempfile.TemporaryDirectory() as tmp:
            dl_file = Path(tmp) / "dl_quorum.lean"
            dl_file.write_text(dl_lean, encoding="utf-8")
            res_dl = subprocess.run(
                [lake, "env", "lean", str(dl_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(res_dl.returncode, 0, res_dl.stdout + "\n" + res_dl.stderr)

    def test_five_witness_categories_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify tampering rejection for all 5 new kernel witness categories"
        )
        cases_by_name = {c["name"]: c for c in _build_negative_control_cases()}
        targets = [
            ("revogacao_duplicada", "20150301 20180615", "20150301 20150301"),
            ("remissao_futura", "20180615 20220120", "20220120 20180615"),
            ("remissao_norma_revogada", ".jaQuebradaNaOrigem", ".vigente"),
            (
                "remissao_artigo_revogado_external_repeal",
                " 200 0 .jaQuebradaNaOrigem",
                " 200 0 .vigente",
            ),
            (
                "quorum_insuficiente",
                " 13 7 6 5 1 9801 8101 :=",
                " 13 7 7 5 1 9801 8101 :=",
            ),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for name, old_tok, new_tok in targets:
                with self.subTest(case=name):
                    case = cases_by_name[name]
                    achados, _ = _run_fixture(
                        case["bad"],
                        quorum_config=case.get("quorum_config"),
                        votacoes=case.get("votacoes_bad"),
                    )
                    finding = next(
                        a for a in achados if a.categoria == case["categoria"]
                    )
                    self.assertEqual(finding.extracao, "verificada_no_kernel")
                    finding.id = "TM-00001"
                    finding.teorema = f"tm_{name}"
                    content, count = _render_module("TamperCheck", [asdict(finding)])
                    self.assertEqual(count, 1)

                    good_file = Path(tmp) / f"{name}_good.lean"
                    good_file.write_text(content, encoding="utf-8")
                    ok = subprocess.run(
                        [lake, "env", "lean", str(good_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

                    tampered = content.replace(old_tok, new_tok, 1)
                    self.assertNotEqual(
                        tampered,
                        content,
                        f"Replacement token {old_tok!r} not found in {name}",
                    )
                    # Prove the tampered claim is strictly false in the kernel (¬ P := by decide +kernel)
                    negated = re.sub(
                        r"(theorem tm_\w+ : )(.+)( := by decide \+kernel)",
                        r"\1¬ (\2)\3",
                        tampered,
                        count=1,
                    )
                    self.assertNotEqual(negated, tampered)
                    bad_file = Path(tmp) / f"{name}_neg.lean"
                    bad_file.write_text(negated, encoding="utf-8")
                    neg_ok = subprocess.run(
                        [lake, "env", "lean", str(bad_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertEqual(
                        neg_ok.returncode,
                        0,
                        f"Expected kernel to prove ¬(tampered {name}):\n{neg_ok.stdout}\n{neg_ok.stderr}",
                    )

    def test_remissao_cabecalho_revogacao_witness_and_adversarial_negatives_under_lean(
        self,
    ) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify RemissaoCabecalhoRevogacaoConfere positive and adversarial negative witnesses under Lean kernel",
        )
        # Positive 1: short pre-article header
        lc_hdr = _make_meta(130, "LC", "60", "2010-05-10")
        lc_ref = _make_meta(131, "LC", "61", "2020-08-10")
        ach_pos, _ = _run_fixture(
            [
                (
                    lc_hdr,
                    "LEI COMPLEMENTAR Nº 60, DE 10 DE MAIO DE 2010.\n"
                    "(Revogada pela Lei Complementar nº 99/2015)\n"
                    "Art. 1º Base.\n",
                ),
                (lc_ref, "Art. 1º Aplica-se a Lei Complementar nº 60/2010.\n"),
            ]
        )
        rem_pos = [a for a in ach_pos if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_pos), 1)
        self.assertEqual(rem_pos[0].extracao, "verificada_no_kernel")
        self.assertEqual(rem_pos[0].payload.get("modo"), "cabecalho_consolidado")
        rem_pos[0].id = "HDR-00001"
        rem_pos[0].teorema = "hdr_pos_short"

        # Positive 2: pre-article ementa > 192 UTF-8 bytes exercising trechoPartes chunking
        long_ementa = (
            "LEI Nº 2.463, DE 08 DE JULHO DE 1991.\n"
            "Súmula: Dispõe sobre o regime jurídico dos servidores públicos municipais "
            "da administração direta, das autarquias e das fundações públicas, "
            "estabelecendo diretrizes administrativas gerais para o município.\n\n"
            "(Revogada pela Lei nº 4009/2008)\n"
            "Art. 1º Fica instituído o estatuto.\n"
        )
        lo_long = _make_meta(132, "LO", "2463", "1991-07-08")
        lo_ref_long = _make_meta(133, "LO", "3452", "2002-05-10")
        ach_long, _ = _run_fixture(
            [
                (lo_long, long_ementa),
                (
                    lo_ref_long,
                    "Art. 1º Aplica-se a Lei nº 2.463, de 08 de julho de 1991.\n",
                ),
            ]
        )
        rem_long = [a for a in ach_long if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_long), 1)
        self.assertEqual(rem_long[0].extracao, "verificada_no_kernel")
        rem_long[0].id = "HDR-00002"
        rem_long[0].teorema = "hdr_pos_chunked"

        pos_lean, pos_count = _render_module(
            "HdrPosCheck", [asdict(rem_pos[0]), asdict(rem_long[0])]
        )
        self.assertEqual(pos_count, 2)
        self.assertIn("BrLaw.Evidencia.RemissaoCabecalhoRevogacaoConfere", pos_lean)
        self.assertIn("trechoPartes := [", pos_lean)

        # Build adversarial Lean negations directly from the positive defs
        def _lean_esc(s: str) -> str:
            return s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")

        def _mk_neg_hdr(
            name: str,
            pref_str: str,
            hdr_str: str,
            rev_num: int = 99,
            rev_ano: int = 2015,
        ) -> str:
            ini = pref_str.index(hdr_str)
            fim = len(pref_str)
            self.assertEqual(pref_str[ini:fim], hdr_str)
            total_lines = pref_str.count("\n") + 1
            cab_line = pref_str[:ini].count("\n") + 1
            return (
                f"def {name}_prefix : BrLaw.Evidencia.FonteTrecho :=\n"
                f"  {{ hdr_pos_short_prefixo_alvo with\n"
                f'    trechoExato := "{_lean_esc(pref_str)}",\n'
                f"    inicio := 0, fim := {fim}, linhaInicio := 1, linhaFim := {total_lines} }}\n"
                f"def {name}_cab : BrLaw.Evidencia.FonteTrecho :=\n"
                f"  {{ hdr_pos_short_cabecalho with\n"
                f'    trechoExato := "{_lean_esc(hdr_str)}",\n'
                f"    inicio := {ini}, fim := {fim}, linhaInicio := {cab_line}, linhaFim := {total_lines} }}\n"
                f"theorem {name} : ¬ (BrLaw.Evidencia.RemissaoCabecalhoRevogacaoConfere\n"
                f"    hdr_pos_short_citacao hdr_pos_short_cat_orig hdr_pos_short_cat_alvo\n"
                f"    {name}_prefix {name}_cab 0 0\n"
                f"    {{ tipo := .lc, numero := {rev_num}, ano := {rev_ano} }}) := by decide +kernel\n"
            )

        hdr_lc99 = "(Revogada pela Lei Complementar nº 99/2015)"
        hdr_lc99_masc = "(Revogado pela Lei Complementar nº 99/2015)"
        hdr_lc60 = "(Revogada pela Lei Complementar nº 60/2010)"
        neg_extra = "\n".join(
            [
                "",
                "-- Adversarial 1: tampered expected revoker number (98 instead of 99)",
                "theorem hdr_neg_wrong_revoker : ¬ (BrLaw.Evidencia.RemissaoCabecalhoRevogacaoConfere",
                "    hdr_pos_short_citacao hdr_pos_short_cat_orig hdr_pos_short_cat_alvo",
                "    hdr_pos_short_prefixo_alvo hdr_pos_short_cabecalho 0 0",
                "    { tipo := .lc, numero := 98, ano := 2015 }) := by decide +kernel",
                "",
                "-- Adversarial 2: notice inside Art. 1º within 800 chars must be rejected by kernel",
                _mk_neg_hdr(
                    "hdr_neg_inline_art",
                    f"LEI COMPLEMENTAR Nº 60/2010.\nArt. 1º Base. {hdr_lc99}",
                    hdr_lc99,
                ),
                "-- Adversarial 3: notice on line after § 1º within 800 chars must be rejected by kernel",
                _mk_neg_hdr(
                    "hdr_neg_inline_par",
                    f"LEI COMPLEMENTAR Nº 60/2010.\n§ 1º Base.\n{hdr_lc99}",
                    hdr_lc99,
                ),
                "-- Adversarial 4: written citation date mismatch (2010-05-11 vs catalog 2010-05-10)",
                "def hdr_bad_date_cit : BrLaw.Evidencia.FonteTrecho :=",
                "  { hdr_pos_short_citacao with",
                '    trechoExato := "Lei Complementar nº 60, de 11 de maio de 2010",',
                "    inicio := 19, fim := 64 }",
                "theorem hdr_neg_date_conflict : ¬ (BrLaw.Evidencia.RemissaoCabecalhoRevogacaoConfere",
                "    hdr_bad_date_cit hdr_pos_short_cat_orig hdr_pos_short_cat_alvo",
                "    hdr_pos_short_prefixo_alvo hdr_pos_short_cabecalho 0 0",
                "    { tipo := .lc, numero := 99, ano := 2015 }) := by decide +kernel",
                "",
                "-- Adversarial 5: tampered prefix not starting at offset 0",
                "def hdr_bad_prefix_start : BrLaw.Evidencia.FonteTrecho :=",
                "  { hdr_pos_short_prefixo_alvo with",
                '    trechoExato := "'
                + _lean_esc(
                    "EI COMPLEMENTAR Nº 60, DE 10 DE MAIO DE 2010.\n" + hdr_lc99
                )
                + '",',
                "    inicio := 1, fim := 90 }",
                "theorem hdr_neg_prefix_start : ¬ (BrLaw.Evidencia.RemissaoCabecalhoRevogacaoConfere",
                "    hdr_pos_short_citacao hdr_pos_short_cat_orig hdr_pos_short_cat_alvo",
                "    hdr_bad_prefix_start hdr_pos_short_cabecalho 0 0",
                "    { tipo := .lc, numero := 99, ano := 2015 }) := by decide +kernel",
                "",
                "-- Adversarial 6: self-revoking header (names target LC 60/2010 itself)",
                _mk_neg_hdr(
                    "hdr_neg_self_revoker",
                    hdr_lc60,
                    hdr_lc60,
                    rev_num=60,
                    rev_ano=2010,
                ),
                "-- Adversarial 7: notice after enacting clause (even when OCR drops Art. 1º) must be rejected",
                _mk_neg_hdr(
                    "hdr_neg_enacting_clause",
                    f"LEI COMPLEMENTAR Nº 60/2010.\nA Câmara aprovou e eu sanciono a seguinte Lei:\n{hdr_lc99}",
                    hdr_lc99,
                ),
                "-- Adversarial 8: masculine (Revogado ...) on feminine LC target must be rejected",
                _mk_neg_hdr(
                    "hdr_neg_gender_mismatch",
                    f"LEI COMPLEMENTAR Nº 60/2010.\n{hdr_lc99_masc}",
                    hdr_lc99_masc,
                ),
                "-- Adversarial 9: inline notice on same line as ementa (describing another law) must be rejected",
                _mk_neg_hdr(
                    "hdr_neg_inline_ementa",
                    f"LEI COMPLEMENTAR Nº 60/2010.\nSúmula: altera a Lei nº 7/2000 {hdr_lc99}",
                    hdr_lc99,
                ),
                "-- Adversarial 10: notice after bare alínea heading must be rejected",
                _mk_neg_hdr(
                    "hdr_neg_bare_alinea",
                    f"LEI COMPLEMENTAR Nº 60/2010.\na) Base.\n{hdr_lc99}",
                    hdr_lc99,
                ),
            ]
        )
        full_lean = pos_lean.replace(
            "end BrLaw.Achados.HdrPosCheck",
            neg_extra + "\nend BrLaw.Achados.HdrPosCheck",
            1,
        )
        self.assertNotEqual(full_lean, pos_lean)
        with tempfile.TemporaryDirectory() as tmp:
            hdr_file = Path(tmp) / "hdr_witness.lean"
            hdr_file.write_text(full_lean, encoding="utf-8")
            res = subprocess.run(
                [lake, "env", "lean", str(hdr_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stdout + "\n" + res.stderr)

    def test_duplicates_and_generic_repeal_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel tampering for fallback duplicates and generic repeal",
        )
        base_ev = {
            "papel": "recorte_estrutural",
            "tipo_fonte": "texto_extraido",
            "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;9002",
            "source_id": 9002,
            "snapshot": "txt/9002.txt",
            "sha256": "0" * 64,
            "trecho_exato": "Art. 1º A.",
            "inicio": 0,
            "fim": 10,
            "linha_inicio": 1,
            "linha_fim": 1,
            "ponteiro_json": "",
        }
        dup_cases = [
            (
                "numeracao_duplicada",
                "artigos_ordem",
                [100, 200, 100, 300, 200],
                [100, 200],
            ),
            ("paragrafo_duplicado", "sequencia", [100, 200, 100, 300, 200], [100, 200]),
            ("inciso_duplicado", "sequencia", [100, 200, 100, 300, 200], [100, 200]),
            ("alinea_duplicada", "sequencia", [100, 200, 100, 300, 200], [100, 200]),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for cat, seq_key, seq, dups in dup_cases:
                with self.subTest(fallback_dup=cat):
                    item = {
                        "id": f"FB-{cat}",
                        "categoria": cat,
                        "grau": "certo",
                        "norma_origem": "LO 9002/2024",
                        "detalhe": "Duplicidade sintética",
                        "teorema": f"fb_{cat}",
                        "payload": {seq_key: seq, "duplicados": dups},
                        "evidencias": [base_ev],
                        "extracao": "nao_verificada",
                    }
                    content, _ = _render_module("FallbackDupCheck", [item])
                    good_file = Path(tmp) / f"{cat}_good.lean"
                    good_file.write_text(content, encoding="utf-8")
                    ok = subprocess.run(
                        [lake, "env", "lean", str(good_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

                    # Tamper with non-first designator (200 -> 300, which appears only once) and empty list.
                    for mut_name, old_tok, new_tok in (
                        ("non_first", "[100, 200] = true", "[100, 300] = true"),
                        ("empty", "[100, 200] = true", "[] = true"),
                    ):
                        tampered = content.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(tampered, content)
                        bad_file = Path(tmp) / f"{cat}_{mut_name}.lean"
                        bad_file.write_text(tampered, encoding="utf-8")
                        bad = subprocess.run(
                            [lake, "env", "lean", str(bad_file)],
                            cwd=REPO_ROOT,
                            capture_output=True,
                            text=True,
                        )
                        self.assertNotEqual(
                            bad.returncode,
                            0,
                            f"Tampered fallback duplicate ({cat}/{mut_name}) unexpectedly compiled",
                        )

            # Generic repeal clause positive + negative tampering controls under Lean kernel.
            meta = _make_meta(
                9202, "LO", "9202", "2001-04-27", data_publicacao="2001-04-28"
            )
            text = (
                "Art. 1º Disposição.\nArt. 2º Revogam-se as disposições em contrário.\n"
            )
            achados, _ = _run_fixture([(meta, text)])
            rev_gen = next(
                a for a in achados if a.categoria == "clausula_revogacao_generica"
            )
            rev_gen.id = "RG-00001"
            rev_gen.teorema = "rg_00001"
            rg_content, _ = _render_module("RevGenCheck", [asdict(rev_gen)])
            rg_good = Path(tmp) / "rev_gen_good.lean"
            rg_good.write_text(rg_content, encoding="utf-8")
            rg_ok = subprocess.run(
                [lake, "env", "lean", str(rg_good)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(rg_ok.returncode, 0, rg_ok.stdout + "\n" + rg_ok.stderr)

            for mut_name, repls in (
                (
                    "unrelated_phrase",
                    [
                        (
                            "Revogam-se as disposições em contrário",
                            "Esta Lei entra em vigor na data",
                        )
                    ],
                ),
                (
                    "pre_cutoff_date",
                    [
                        ('\\"data\\":\\"2001-04-27\\"', '\\"data\\":\\"2001-04-26\\"'),
                        (" 20010427 :=", " 20010426 :="),
                    ],
                ),
                ("mismatched_source", [("sourceId := 9202", "sourceId := 9999")]),
            ):
                with self.subTest(generic_repeal_mutation=mut_name):
                    mut_code = rg_content
                    for old_tok, new_tok in repls:
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"rev_gen_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered ClausulaRevogacaoGenericaConfere ({mut_name}) unexpectedly compiled",
                    )

            # Minimum-wage indexation positive + negative tampering controls under Lean kernel.
            sm_meta = _make_meta(
                9303, "LO", "9303", "2023-03-16", data_publicacao="2023-03-17"
            )
            sm_text = "Art. 1º Fica instituída subvenção financeira de até 5 (cinco) salários mínimos vigentes.\n"
            sm_achados, _ = _run_fixture([(sm_meta, sm_text)])
            vsm = next(
                a for a in sm_achados if a.categoria == "vinculacao_salario_minimo"
            )
            vsm.id = "SM-00001"
            vsm.teorema = "sm_00001"
            sm_content, _ = _render_module("VincSMCheck", [asdict(vsm)])
            sm_good = Path(tmp) / "vsm_good.lean"
            sm_good.write_text(sm_content, encoding="utf-8")
            sm_ok = subprocess.run(
                [lake, "env", "lean", str(sm_good)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(sm_ok.returncode, 0, sm_ok.stdout + "\n" + sm_ok.stderr)

            for mut_name, repls in (
                (
                    "administrative_fine",
                    [
                        (
                            "subvenção financeira de até 5 (cinco) salários mínimos",
                            "multa administrativa de até 5 (cinco) salários mínimos",
                        )
                    ],
                ),
                (
                    "negated_indexation",
                    [
                        (
                            "subvenção financeira de até 5 (cinco) salários mínimos",
                            "adicional de insalubridade não será calculado com base no salário mínimo",
                        ),
                        ("50000⟩ :=", "10000⟩ :="),
                    ],
                ),
                (
                    "negated_nao_tem_base",
                    [
                        (
                            "subvenção financeira de até 5 (cinco) salários mínimos",
                            "adicional de insalubridade não tem como base de cálculo o salário mínimo",
                        ),
                        ("50000⟩ :=", "10000⟩ :="),
                    ],
                ),
                (
                    "sem_qualquer_vinculacao",
                    [
                        (
                            "subvenção financeira de até 5 (cinco) salários mínimos",
                            "auxílio será pago em valor fixo, sem qualquer vinculação ao salário mínimo",
                        ),
                        ("50000⟩ :=", "10000⟩ :="),
                    ],
                ),
                (
                    "income_criterion",
                    [
                        (
                            "subvenção financeira de até 5 (cinco) salários mínimos",
                            "renda familiar de até 5 (cinco) salários mínimos",
                        )
                    ],
                ),
                ("tampered_bps", [("50000⟩ :=", "60000⟩ :=")]),
                (
                    "pre_cf88_date",
                    [
                        ('\\"data\\":\\"2023-03-16\\"', '\\"data\\":\\"1988-10-04\\"'),
                        ("⟨20230316,", "⟨19881004,"),
                    ],
                ),
                ("mismatched_source", [("sourceId := 9303", "sourceId := 9999")]),
            ):
                with self.subTest(vinculacao_sm_mutation=mut_name):
                    mut_code = sm_content
                    for old_tok, new_tok in repls:
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"vsm_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered VinculacaoSalarioMinimoConfere ({mut_name}) unexpectedly compiled",
                    )

    def test_verified_credito_adicional_positivo_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify CreditoAdicionalPositivoExtraidoConfere positive and tampered fixtures under Lean",
        )
        padding = "3.3.90.30.0000 - Material de Consumo para Secretaria Municipal de Educacao R$ 10.000,00\n"
        cases = [
            (
                "shortfall_steps",
                _make_meta(
                    9401,
                    "LO",
                    "9401",
                    "2002-10-30",
                    data_publicacao="2002-10-31",
                    ementa="Abre crédito adicional especial.",
                ),
                "Art. 2º Fica o Prefeito autorizado a abrir um Crédito Adicional Especial no valor de R$ 100.000,00:\n"
                + padding * 5
                + "3.3.90.39.0000 - Servicos de Terceiros para Secretaria Municipal de Saude R$ 50.000,00\n"
                "Art. 3º Servirá de recurso para a cobertura do Crédito Adicional Especial de que trata o Artigo anterior, "
                "na forma do art. 43, § 1º, inciso III, da Lei Federal nº 4.320/1964, a redução parcial das seguintes dotações:\n"
                + padding
                * 4
                + "3.3.90.39.0000 - Servicos de Terceiros para Secretaria Municipal de Saude R$ 40.000,00\n"
                "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n",
                [
                    (
                        "tampered_coverage",
                        [
                            (
                                "(.coberturaInsuficiente .brl 10000000 8000000)",
                                "(.coberturaInsuficiente .brl 10000000 7900000)",
                            )
                        ],
                    ),
                    (
                        "loa_ementa",
                        [
                            (
                                "Abre crédito adicional especial.",
                                "Estima a receita e fixa a despesa do Município para 2003.",
                            )
                        ],
                    ),
                ],
            ),
            (
                "delegacao_cr",
                _make_meta(
                    9402,
                    "LO",
                    "9402",
                    "1973-07-14",
                    data_publicacao="1973-07-15",
                    ementa="Abre crédito adicional especial.",
                ),
                "Art. 2º Fica o Chefe do Poder Executivo autorizado a abrir um Crédito Adicional Especial "
                "até o limite de Cr$ 60.000,00 (sessenta mil cruzeiros).\n"
                "Art. 3º O Prefeito indicará através de Decreto a redução de dotação orçamentária "
                "até o valor mencionado no artigo anterior.\n",
                [
                    (
                        "tampered_currency",
                        [
                            (
                                "(.delegacaoDecretoComTeto .cr 6000000)",
                                "(.delegacaoDecretoComTeto .brl 6000000)",
                            )
                        ],
                    ),
                    (
                        "post_era_date",
                        [
                            (
                                '\\"data\\":\\"1973-07-14\\"',
                                '\\"data\\":\\"2002-07-14\\"',
                            )
                        ],
                    ),
                ],
            ),
            (
                "dotacao_generica",
                _make_meta(
                    9403,
                    "LO",
                    "9403",
                    "1992-05-22",
                    data_publicacao="1992-05-23",
                    ementa="Autoriza abertura de crédito adicional especial.",
                ),
                "Art. 3º Fica autorizado o Executivo Municipal a abrir o crédito adicional especial "
                "para atender as despesas decorrentes da presente Lei.\n"
                "Parágrafo único. Os recursos para a cobertura do crédito adicional especial serão "
                "advindos de dotações da Secretaria Municipal de Indústria e Comércio.\n",
                [
                    (
                        "conflicting_credit_type",
                        [
                            (
                                "cobertura do crédito adicional especial",
                                "cobertura do crédito adicional suplementar",
                            )
                        ],
                    ),
                    (
                        "negated_generic_source",
                        [
                            (
                                "serão advindos de dotações",
                                "não serão advindos de dotações",
                            ),
                            ("fim := 289", "fim := 293"),
                        ],
                    ),
                ],
            ),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for name, meta, text, mutations in cases:
                with self.subTest(credito_positivo=name):
                    achados, _ = _run_fixture([(meta, text)])
                    hits = [
                        a
                        for a in achados
                        if a.categoria == "credito_adicional_sem_fonte_ou_ilimitado"
                    ]
                    self.assertEqual(len(hits), 1)
                    finding = hits[0]
                    self.assertEqual(finding.extracao, "verificada_no_kernel")
                    finding.id = f"CP-{name}"
                    finding.teorema = f"cp_{name}"
                    content, count = _render_module(
                        f"CredPos_{name}", [asdict(finding)]
                    )
                    self.assertEqual(count, 1)
                    self.assertIn(
                        "BrLaw.Evidencia.CreditoAdicionalPositivoExtraidoConfere",
                        content,
                    )
                    good_file = Path(tmp) / f"cp_{name}_good.lean"
                    good_file.write_text(content, encoding="utf-8")
                    ok = subprocess.run(
                        [lake, "env", "lean", str(good_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

                    for mut_name, repls in mutations:
                        with self.subTest(credito_mutation=f"{name}:{mut_name}"):
                            mut_code = content
                            for old_tok, new_tok in repls:
                                updated = mut_code.replace(old_tok, new_tok)
                                self.assertNotEqual(
                                    updated,
                                    mut_code,
                                    f"Token {old_tok!r} not found in {name}",
                                )
                                mut_code = updated
                            mut_file = Path(tmp) / f"cp_{name}_{mut_name}.lean"
                            mut_file.write_text(mut_code, encoding="utf-8")
                            bad = subprocess.run(
                                [lake, "env", "lean", str(mut_file)],
                                cwd=REPO_ROOT,
                                capture_output=True,
                                text=True,
                            )
                            self.assertNotEqual(
                                bad.returncode,
                                0,
                                f"Tampered CreditoAdicionalPositivoExtraidoConfere ({name}:{mut_name}) unexpectedly compiled",
                            )

    def test_verified_credito_adicional_ausencia_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify CreditoAdicionalAusenciaExtraidoConfere positive and tampered fixtures under Lean",
        )
        cases = [
            (
                "ausente_com_teto",
                _make_meta(
                    9411,
                    "LO",
                    "9411",
                    "1996-07-18",
                    data_publicacao="1996-07-19",
                    ementa="Autoriza abertura de crédito adicional especial.",
                ),
                "LEI Nº 9411, DE 18 DE JULHO DE 1996.\n"
                "A Câmara Municipal aprovou e eu, Prefeito Municipal, sanciono a seguinte Lei:\n"
                'Art. 1º Os grupos da alínea "a" do regulamento municipal terão auxílio financeiro '
                "para manutenção das atividades esportivas no exercício corrente.\n"
                "Art. 2º Fica o Executivo Municipal autorizado a abrir um crédito adicional especial "
                "no valor de até R$ 30.000,00 (trinta mil reais).\n"
                "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
                "Gabinete do Prefeito Municipal, em 18 de julho de 1996.\n"
                "Prefeito Municipal\n",
                [
                    (
                        "tampered_cap",
                        [
                            (
                                "(.fonteAusenteComTeto .brl 3000000)",
                                "(.fonteAusenteComTeto .brl 2999999)",
                            )
                        ],
                    ),
                    (
                        "pre_cf88_date",
                        [
                            (
                                '\\"data\\":\\"1996-07-18\\"',
                                '\\"data\\":\\"1988-10-04\\"',
                            )
                        ],
                    ),
                    (
                        "loa_ementa",
                        [
                            (
                                "Autoriza abertura de crédito adicional especial.",
                                "Estima a receita e fixa a despesa do Município para 1997.",
                            )
                        ],
                    ),
                ],
            ),
            (
                "ausente_teto_formula",
                _make_meta(
                    9412,
                    "LO",
                    "9412",
                    "1989-07-13",
                    data_publicacao="1989-07-14",
                    ementa="Autoriza abertura de crédito adicional especial.",
                ),
                "LEI Nº 9412, DE 13 DE JULHO DE 1989.\n"
                "A Câmara Municipal aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Fica o Executivo autorizado a executar serviços de calçamento.\n"
                "Art. 2º Fica o Executivo Municipal autorizado a abrir um credito adicional especial "
                "no valor total dos custos para a execução dos serviços mencionados no Artigo 1º desta Lei.\n"
                "Art. 3º Esta Lei entrará em vigor na data de sua publicação.\n"
                "Gabinete do Prefeito Municipal, em 13 de julho de 1989.\n"
                "Prefeito Municipal\n",
                [
                    (
                        "tampered_obs_to_both_absent",
                        [
                            (
                                ".fonteAusenteTetoIndefinido",
                                ".fonteETetoAusentes",
                            )
                        ],
                    ),
                ],
            ),
            (
                "ausente_fonte_e_teto",
                _make_meta(
                    9413,
                    "LO",
                    "9413",
                    "2007-10-26",
                    data_publicacao="2007-10-27",
                    ementa="Dispõe sobre horário de funcionamento de bares.",
                ),
                "LEI Nº 9413, DE 26 DE OUTUBRO DE 2007.\n"
                "O PRESIDENTE DA CÂMARA MUNICIPAL promulga a seguinte Lei:\n"
                "Art. 1º Fica definido o horário de funcionamento de bares.\n"
                "Art. 2º Fica o Poder Público Municipal autorizado a abrir crédito adicional especial "
                "no orçamento vigente.\n"
                "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
                "GABINETE DO PRESIDENTE, em 26 de outubro de 2007.\n"
                "Presidente\n",
                [
                    (
                        "tampered_obs_to_formula",
                        [
                            (
                                ".fonteETetoAusentes",
                                ".fonteAusenteTetoIndefinido",
                            )
                        ],
                    ),
                    (
                        "tampered_fim_truncation",
                        [
                            (
                                "inicio := 0, fim :=",
                                "inicio := 1, fim :=",
                            )
                        ],
                    ),
                    (
                        "non_lo_tipo_sigla",
                        [
                            (
                                '\\"tipo_sigla\\":\\"LO\\"',
                                '\\"tipo_sigla\\":\\"DEC\\"',
                            )
                        ],
                    ),
                    (
                        "cross_article_credit_limit",
                        [
                            (
                                "Art. 1º Fica definido o horário de funcionamento de bares.",
                                "Art. 1º O limite do crédito autorizado nesta Lei é de R$ 1.000,00.",
                            )
                        ],
                    ),
                    (
                        "custeio_transferencia",
                        [
                            (
                                "Art. 1º Fica definido o horário de funcionamento de bares.",
                                "Art. 1º As despesas serão custeadas pela transferência da União.",
                            )
                        ],
                    ),
                ],
            ),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            for name, meta, text, mutations in cases:
                with self.subTest(credito_ausencia=name):
                    achados, _ = _run_fixture([(meta, text)])
                    hits = [
                        a
                        for a in achados
                        if a.categoria == "credito_adicional_sem_fonte_ou_ilimitado"
                    ]
                    self.assertEqual(len(hits), 1)
                    finding = hits[0]
                    self.assertEqual(finding.extracao, "verificada_no_kernel")
                    finding.id = f"CA-{name}"
                    finding.teorema = f"ca_{name}"
                    content, count = _render_module(
                        f"CredAus_{name}", [asdict(finding)]
                    )
                    self.assertEqual(count, 1)
                    self.assertIn(
                        "BrLaw.Evidencia.CreditoAdicionalAusenciaExtraidoConfere",
                        content,
                    )
                    good_file = Path(tmp) / f"ca_{name}_good.lean"
                    good_file.write_text(content, encoding="utf-8")
                    ok = subprocess.run(
                        [lake, "env", "lean", str(good_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

                    for mut_name, repls in mutations:
                        with self.subTest(credito_aus_mutation=f"{name}:{mut_name}"):
                            mut_code = content
                            for old_tok, new_tok in repls:
                                updated = mut_code.replace(old_tok, new_tok)
                                self.assertNotEqual(
                                    updated,
                                    mut_code,
                                    f"Token {old_tok!r} not found in {name}",
                                )
                                mut_code = updated
                            mut_file = Path(tmp) / f"ca_{name}_{mut_name}.lean"
                            mut_file.write_text(mut_code, encoding="utf-8")
                            bad = subprocess.run(
                                [lake, "env", "lean", str(mut_file)],
                                cwd=REPO_ROOT,
                                capture_output=True,
                                text=True,
                            )
                            self.assertNotEqual(
                                bad.returncode,
                                0,
                                f"Tampered CreditoAdicionalAusenciaExtraidoConfere ({name}:{mut_name}) unexpectedly compiled",
                            )

    def test_anterioridade_tributaria_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel positive and tampering proofs for anterioridade_e_irretroatividade_tributaria",
        )
        meta = _make_meta(
            9305,
            "LC",
            "9305",
            "2019-10-15",
            data_publicacao="2019-10-16",
            ementa="Institui a taxa de fiscalização municipal.",
        )
        text = (
            "Art. 1º Fica instituída a taxa de fiscalização municipal no valor de R$ 100,00.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture([(meta, text)])
        hit = next(
            a
            for a in achados
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        )
        hit.id = "AT-00001"
        hit.teorema = "at_00001"
        content, _ = _render_module("AntTribCheck", [asdict(hit)])

        with tempfile.TemporaryDirectory() as tmp:
            good_file = Path(tmp) / "ant_trib_good.lean"
            good_file.write_text(content, encoding="utf-8")
            ok = subprocess.run(
                [lake, "env", "lean", str(good_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

            for mut_name, repls in (
                (
                    "unrelated_tax_clause",
                    [
                        (
                            "taxa de fiscalização municipal",
                            "disposição administrativa geral",
                        )
                    ],
                ),
                (
                    "disclosure_only_clause",
                    [
                        (
                            "Fica instituída a taxa de fiscalização municipal no valor de R$ 100,00.",
                            "O boleto da taxa de fiscalização municipal deverá informar o prazo de pagamento.",
                        )
                    ],
                ),
                (
                    "unrelated_vigencia",
                    [
                        (
                            "entra em vigor na data de sua publicação",
                            "terá regulamentação posterior",
                        )
                    ],
                ),
                (
                    "compliant_dates",
                    [
                        (
                            "Data.mk 2019 10 16, BrLaw.Regras.Data.mk 2019 10 16",
                            "Data.mk 2019 9 1, BrLaw.Regras.Data.mk 2020 1 1",
                        ),
                        (
                            '\\"data_publicacao\\":\\"2019-10-16\\"',
                            '\\"data_publicacao\\":\\"2019-09-01\\"',
                        ),
                    ],
                ),
                ("mismatched_source", [("sourceId := 9305", "sourceId := 9999")]),
            ):
                with self.subTest(anterioridade_mutation=mut_name):
                    mut_code = content
                    for old_tok, new_tok in repls:
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"ant_trib_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered AnterioridadeTributariaConfere ({mut_name}) unexpectedly compiled",
                    )

    def test_despesa_pessoal_periodo_eleitoral_lrf_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Lean kernel tampering for LRF art. 21"
        )
        fixtures = [
            (
                _make_meta(
                    9311,
                    "LO",
                    "9311",
                    "2016-07-15",
                    ementa="Fixa subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 26.000,00.\n"
                "Gabinete, em 15 de julho de 2016.\n",
            ),
            (
                _make_meta(
                    9312,
                    "LO",
                    "9312",
                    "2020-10-08",
                    ementa="Define os subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 26.535,60.\n"
                "Art. 2º Esta Lei produz efeitos a partir de 1º de janeiro de 2021.\n"
                "Gabinete, em 08 de outubro de 2020.\n",
            ),
        ]
        achados, _ = _run_fixture(fixtures)
        lrf = next(
            a for a in achados if a.categoria == "despesa_pessoal_periodo_eleitoral_lrf"
        )
        lrf.id = "LRF-00001"
        lrf.teorema = "lrf_00001"
        lrf_content, _ = _render_module("LrfKernelCheck", [asdict(lrf)])

        with tempfile.TemporaryDirectory() as tmp:
            good_file = Path(tmp) / "lrf_good.lean"
            good_file.write_text(lrf_content, encoding="utf-8")
            ok = subprocess.run(
                [lake, "env", "lean", str(good_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

            for mut_name, repls in (
                (
                    "forged_formula",
                    [("sanciono a seguinte LEI", "aprovou a seguinte LEI")],
                ),
                (
                    "reduction_not_increase",
                    [("R$ 26.535,60", "R$ 25.000,00"), (" 2653560 :=", " 2500000 :=")],
                ),
                (
                    "non_earlier_baseline",
                    [
                        ('\\"data\\":\\"2016-07-15\\"', '\\"data\\":\\"2020-10-08\\"'),
                        (" 20160715 ", " 20201008 "),
                    ],
                ),
                ("mismatched_source", [("sourceId := 9312", "sourceId := 9999")]),
            ):
                with self.subTest(lrf_mutation=mut_name):
                    mut_code = lrf_content
                    for old_tok, new_tok in repls:
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"lrf_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered DespesaPessoalPeriodoEleitoralLrfConfere ({mut_name}) unexpectedly compiled",
                    )

    def test_plano_carreira_periodo_eleitoral_lrf_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Lean kernel tampering for LRF art. 21 career plans"
        )
        fixtures = [
            (
                _make_meta(
                    9421,
                    "LC",
                    "9421",
                    "2022-03-10",
                    ementa="Institui o Plano de Cargos, Carreira e Remuneração dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Fica instituído o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º Enfermeiro - Nível I - 40h - R$ 4.200,00\n"
                "Gabinete, em 10 de março de 2022.\n",
            ),
            (
                _make_meta(
                    9422,
                    "LC",
                    "9422",
                    "2024-08-15",
                    ementa="Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º O impacto orçamentário-financeiro anual será de R$ 480.000,00.\n"
                "Art. 3º A primeira parcela produz efeitos a partir de 1º de setembro de 2024.\n"
                "Art. 4º A segunda parcela produz efeitos a partir de 1º de janeiro de 2025.\n"
                "Gabinete, em 15 de agosto de 2024.\n",
            ),
            (
                _make_meta(
                    9423,
                    "LC",
                    "9423",
                    "2024-06-10",
                    ementa="Reestrutura a tabela do Plano de Carreira dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Reestrutura o Plano de Carreira e Remuneração dos Servidores.\n"
                "Art. 2º Enfermeiro - Nível I - 40h - R$ 4.600,00\n"
                "Art. 3º A implementação das parcelas ocorre a partir de 1º de janeiro de 2025.\n"
                "Gabinete, em 10 de junho de 2024.\n",
            ),
            (
                _make_meta(
                    9424,
                    "LC",
                    "9424",
                    "2024-08-20",
                    ementa="Reestrutura o Plano de Carreira dos Servidores do Legislativo.",
                ),
                "A Câmara aprovou e eu, Presidente da Câmara Municipal, promulgo a seguinte LEI:\n"
                "Art. 1º Reestrutura o Plano de Cargos, Carreira e Remuneração dos Servidores da Câmara.\n"
                "Art. 2º O aumento de despesa com pessoal anual estimado será de R$ 120.000,00.\n"
                "Gabinete, em 20 de agosto de 2024.\n",
            ),
        ]
        achados, _ = _run_fixture(fixtures)
        career = [
            a for a in achados if a.categoria == "despesa_pessoal_periodo_eleitoral_lrf"
        ]
        self.assertEqual(len(career), 3)
        by_norma = {a.norma_origem: a for a in career}
        ordered = [
            by_norma["LC 9422/2024"],
            by_norma["LC 9423/2024"],
            by_norma["LC 9424/2024"],
        ]
        for idx, item in enumerate(ordered, start=1):
            item.id = f"LRF-CP-0000{idx}"
            item.teorema = f"lrf_cp_0000{idx}"

        all_content, _ = _render_module(
            "LrfCareerKernelCheck", [asdict(a) for a in ordered]
        )
        stated_content, _ = _render_module("LrfCareerStated", [asdict(ordered[0])])
        pred_content, _ = _render_module("LrfCareerPred", [asdict(ordered[1])])
        mesa_content, _ = _render_module("LrfCareerMesa", [asdict(ordered[2])])

        with tempfile.TemporaryDirectory() as tmp:
            good_file = Path(tmp) / "lrf_career_good.lean"
            good_file.write_text(all_content, encoding="utf-8")
            ok = subprocess.run(
                [lake, "env", "lean", str(good_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

            mutations = (
                (
                    "forged_bare_promulgo",
                    stated_content,
                    [
                        (
                            "eu, Prefeito Municipal, sanciono a seguinte LEI",
                            "promulgo a seguinte LEI",
                        )
                    ],
                ),
                (
                    "zero_stated_cost",
                    stated_content,
                    [("R$ 480.000,00", "R$ 0,00"), (" 48000000)", " 0)")],
                ),
                (
                    "forged_vacancy_clause",
                    stated_content,
                    [
                        (
                            "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.",
                            "Art. 1º Cria 5 vagas de Enfermeiro no quadro efetivo.",
                        )
                    ],
                ),
                (
                    "workload_mismatch",
                    pred_content,
                    [
                        (
                            "Enfermeiro - Nível I - 40h - R$ 4.600,00",
                            "Enfermeiro - Nível I - 20h - R$ 4.600,00",
                        )
                    ],
                ),
                (
                    "draft_predecessor",
                    pred_content,
                    [
                        (
                            'trechoExato := "eu, Prefeito Municipal, sanciono a seguinte LEI", inicio := 19, fim := 66, linhaInicio := 1, linhaFim := 1, ponteiroJson := "" }\ndef lrf_cp_00002_data_ant',
                            'trechoExato := "aprovou a seguinte LEI", inicio := 19, fim := 41, linhaInicio := 1, linhaFim := 1, ponteiroJson := "" }\ndef lrf_cp_00002_data_ant',
                        ),
                    ],
                ),
                (
                    "unproved_mesa_mandate",
                    mesa_content,
                    [
                        (
                            " none {",
                            " (some { inicioMandato := 20210101, fimMandato := 20241231, titularReeleito := false }) {",
                        )
                    ],
                ),
                (
                    "flipped_inciso_ii_on_mesa",
                    mesa_content,
                    [("false false true false", "true false true false")],
                ),
                (
                    "cost_reduction_clause",
                    stated_content,
                    [
                        (
                            "Art. 2º O impacto orçamentário-financeiro anual será de R$ 480.000,00.",
                            "Art. 2º A despesa com pessoal será reduzida em R$ 480.000,00.",
                        )
                    ],
                ),
                (
                    "non_pay_date_clause",
                    stated_content,
                    [
                        (
                            "Art. 4º A segunda parcela produz efeitos a partir de 1º de janeiro de 2025.",
                            "Art. 4º As inscrições abrem a partir de 1º de janeiro de 2025.",
                        )
                    ],
                ),
                (
                    "vacancy_with_table_reference",
                    stated_content,
                    [
                        (
                            "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.",
                            "Art. 1º Cria 5 vagas conforme a tabela de vencimentos vigente.",
                        )
                    ],
                ),
            )
            for mut_name, base_code, repls in mutations:
                with self.subTest(lrf_career_mutation=mut_name):
                    mut_code = base_code
                    for old_tok, new_tok in repls:
                        if old_tok == new_tok:
                            self.assertIn(old_tok, mut_code)
                            continue
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"lrf_career_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered PlanoCarreiraPeriodoEleitoralLrfConfere ({mut_name}) unexpectedly compiled",
                    )

    def test_lrf_art44_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Lean kernel tampering for LRF art. 44"
        )
        fixtures = [
            (_make_meta(sid, "LO", str(sid), "2000-05-05"), _lrf_art44_text(body))
            for sid, body in enumerate(
                (LRF_ART44_DIRECT, LRF_ART44_AMOUNT, LRF_ART44_SOURCE), start=9440
            )
        ]
        findings, _ = _run_fixture(fixtures)
        claims = [
            asdict(a)
            for a in findings
            if a.categoria == "receita_alienacao_despesa_corrente_lrf"
        ]
        content, count = _render_module("LrfArt44KernelCheck", claims)
        self.assertEqual(count, 3)
        with tempfile.TemporaryDirectory() as tmp:
            fixture = Path(tmp) / "LrfArt44.lean"
            for tweaked in (
                None,
                ("pessoal.", "capital."),
                ("R$1.200,00", "R$1.201,00"),
                ("recursos da fonte 0501", "recursos da fonte 0502"),
                ("sourceId := 9440", "sourceId := 9999"),
                ('"txt/9440.txt"', '"txt/9999.txt"'),
                (claims[0]["evidencias"][0]["sha256"], "0" * 64),
            ):
                with self.subTest(mutation=tweaked):
                    lean = content
                    if tweaked is not None:
                        self.assertIn(tweaked[0], lean)
                        lean = lean.replace(*tweaked, 1)
                    fixture.write_text(lean, encoding="utf-8")
                    result = subprocess.run(
                        [lake, "env", "lean", str(fixture)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    output = result.stdout + result.stderr
                    if tweaked is None:
                        self.assertEqual(result.returncode, 0, output)
                    else:
                        self.assertNotEqual(result.returncode, 0, output)
                        self.assertIn("decide", output)

    def test_lrf_art14_and_art14a_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel proofs and tampering for LRF art. 14 and art. 14-A",
        )
        header = "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
        fixtures = [
            # Art. 14 branch 1: explicit waiver
            (
                _make_meta(
                    9550, "LO", "9550", "2024-06-01", data_publicacao="2024-06-02"
                ),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas de base tecnológica.\n"
                + "Art. 2º A concessão fica dispensada da observância do art. 14 da LC 101/2000.\n"
                + "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n",
            ),
            # Art. 14 branch 2a: wrong schedule with fixed start date
            (
                _make_meta(
                    9551, "LO", "9551", "2025-11-10", data_publicacao="2025-11-12"
                ),
                header
                + "Art. 1º Fica concedida redução de alíquota de IPTU às empresas industriais.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro compreende os exercícios de 2024, 2025 e 2026.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2026.\n",
            ),
            # Art. 14 branch 2b: wrong schedule with publication-date effective clause
            (
                _make_meta(
                    9552, "LO", "9552", "2025-02-20", data_publicacao="2025-03-01"
                ),
                header
                + "Art. 1º Fica concedida isenção de ITBI às cooperativas habitacionais.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro abrange os exercícios de 2024, 2025 e 2026.\n"
                + "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n",
            ),
            # Art. 14 branch 3: exclusive route II start < compensation
            (
                _make_meta(
                    9553, "LC", "9553", "2024-12-01", data_publicacao="2024-12-02"
                ),
                header
                + "Art. 1º Fica concedida isenção de ISS às oficinas cadastradas.\n"
                + "Art. 2º A renúncia observará o art. 14, inciso II, da LRF mediante medida de compensação.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
                + "Art. 4º A medida de compensação entrará em vigor em 1º de julho de 2025.\n",
            ),
            # Art. 14-A: near-limit accented Portuguese excerpt (>280 chars)
            (
                _make_meta(
                    9554, "LO", "9554", "2026-01-01", data_publicacao="2026-01-02"
                ),
                header
                + "Art. 1º Fica concedida isenção tributária de ISSQN às pessoas jurídicas prestadoras de serviços de inovação tecnológica, educação profissionalizante e manutenção industrial estabelecidas no perímetro urbano municipal, com comprovação regular de inscrição cadastral, pelo prazo de 8 (oito) anos.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
            ),
            # Art. 14-A: adjacent Parágrafo único linkage
            (
                _make_meta(
                    9555, "LC", "9555", "2026-04-15", data_publicacao="2026-04-16"
                ),
                header
                + "Art. 1º Fica concedida isenção de IPTU às pessoas jurídicas industriais.\n"
                + "Parágrafo único. O benefício previsto neste artigo vigorará pelo prazo de 6 (seis) anos.\n",
            ),
        ]
        achados, _ = _run_fixture(fixtures)
        claims = [
            asdict(a)
            for a in achados
            if a.categoria
            in ("beneficio_fiscal_lrf_art14", "beneficio_pj_longo_prazo_lrf_art14a")
        ]
        self.assertEqual(len(claims), 6)
        content, count = _render_module("LrfArt14KernelCheck", claims)
        self.assertEqual(count, 6)

        ev0_data = next(
            e for e in claims[0]["evidencias"] if e["papel"] == "data_norma"
        )
        ev0_ben = next(
            e for e in claims[0]["evidencias"] if e["papel"] == "beneficio_tributario"
        )
        ev2_pub = next(
            e for e in claims[2]["evidencias"] if e["papel"] == "data_publicacao"
        )
        ev5_prazo = next(
            e for e in claims[5]["evidencias"] if e["papel"] == "prazo_beneficio"
        )

        with tempfile.TemporaryDirectory() as tmp:
            fixture = Path(tmp) / "LrfArt14.lean"
            for mut_name, repls in (
                ("valid_all_6", []),
                (
                    "art14_pre_lrf_date",
                    [
                        ('\\"data\\":\\"2024-06-01\\"', '\\"data\\":\\"2000-05-04\\"'),
                        (
                            "20240601 100 .naoEspecificada .dispensaExpressaArt14",
                            "20000504 100 .naoEspecificada .dispensaExpressaArt14",
                        ),
                    ],
                ),
                (
                    "art14_negated_waiver",
                    [
                        (
                            "fica dispensada da observância",
                            "não fica dispensada da observância",
                        )
                    ],
                ),
                (
                    "art14_compatible_schedule",
                    [
                        ("2024, 2025 e 2026.", "2026, 2027 e 2028."),
                        ("20260101 2024 2025 2026)", "20260101 2026 2027 2028)"),
                    ],
                ),
                (
                    "art14_route_i_instead_of_ii",
                    [("inciso II", "inciso I")],
                ),
                (
                    "art14_start_after_comp",
                    [
                        ("1º de julho de 2025.", "1º de janeiro de 2025."),
                        ("20250101 20250701)", "20250101 20250101)"),
                    ],
                ),
                (
                    "art14a_pre_lc224_date",
                    [
                        ('\\"data\\":\\"2026-01-01\\"', '\\"data\\":\\"2025-12-31\\"'),
                        (
                            "20260101 100 .vigenciaBeneficio 96",
                            "20251231 100 .vigenciaBeneficio 96",
                        ),
                    ],
                ),
                (
                    "art14a_5_years_boundary",
                    [
                        ("8 (oito) anos.", "5 (cinco) anos."),
                        (".vigenciaBeneficio 96", ".vigenciaBeneficio 60"),
                    ],
                ),
                (
                    "art14a_natural_person_only",
                    [("pessoas jurídicas prestadoras", "pessoas físicas prestadoras")],
                ),
                (
                    "art14a_payment_plan",
                    [("6 (seis) anos.", "72 parcelas.")],
                ),
                (
                    "art14a_broken_adjacency",
                    [
                        (
                            f"inicio := {ev5_prazo['inicio']}, fim := {ev5_prazo['fim']}",
                            f"inicio := {ev5_prazo['inicio'] + 1}, fim := {ev5_prazo['fim'] + 1}",
                        )
                    ],
                ),
                (
                    "art14_corrupted_linha_fim",
                    [
                        (
                            f"inicio := {ev0_ben['inicio']}, fim := {ev0_ben['fim']}, linhaInicio := {ev0_ben['linha_inicio']}, linhaFim := {ev0_ben['linha_fim']}",
                            f"inicio := {ev0_ben['inicio']}, fim := {ev0_ben['fim']}, linhaInicio := {ev0_ben['linha_inicio']}, linhaFim := 999",
                        )
                    ],
                ),
                (
                    "art14_corrupted_catalog_span",
                    [
                        (
                            f"inicio := {ev0_data['inicio']}, fim := {ev0_data['fim']}, linhaInicio := {ev0_data['linha_inicio']}, linhaFim := {ev0_data['linha_fim']}",
                            f"inicio := {ev0_data['inicio']}, fim := {ev0_data['fim'] + 5}, linhaInicio := {ev0_data['linha_inicio']}, linhaFim := {ev0_data['linha_fim']}",
                        )
                    ],
                ),
                (
                    "art14_corrupted_pub_catalog_span",
                    [
                        (
                            f"inicio := {ev2_pub['inicio']}, fim := {ev2_pub['fim']}, linhaInicio := {ev2_pub['linha_inicio']}, linhaFim := {ev2_pub['linha_fim']}",
                            f"inicio := {ev2_pub['inicio']}, fim := {ev2_pub['fim']}, linhaInicio := {ev2_pub['linha_inicio']}, linhaFim := 2",
                        )
                    ],
                ),
                (
                    "mismatched_source_id",
                    [("sourceId := 9550", "sourceId := 9999")],
                ),
                (
                    "corrupted_sha256",
                    [(claims[0]["evidencias"][0]["sha256"], "0" * 64)],
                ),
            ):
                with self.subTest(mutation=mut_name):
                    lean = content
                    for old_tok, new_tok in repls:
                        self.assertIn(old_tok, lean, f"Token {old_tok!r} not found")
                        lean = lean.replace(old_tok, new_tok, 1)
                    fixture.write_text(lean, encoding="utf-8")
                    result = subprocess.run(
                        [lake, "env", "lean", str(fixture)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    output = result.stdout + result.stderr
                    if not repls:
                        self.assertEqual(result.returncode, 0, output)
                    else:
                        self.assertNotEqual(result.returncode, 0, output)
                        self.assertIn("decide", output)

    def test_lrf_art26_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel proofs and tampering for LRF art. 26",
        )
        header = "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
        fixtures = [
            # LDO for FY 2025 with for-profit prohibition, purpose prohibition, and cap
            (
                _make_meta(9800, "LO", "9800", "2024-06-20"),
                header
                + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                + "Art. 18. É vedada a concessão de subvenção social ou auxílio financeiro a entidades privadas com fins lucrativos.\n"
                + "Art. 19. Fica proibida a concessão de subvenção social a entidades privadas para eventos festivos.\n"
                + "Art. 20. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
            ),
            # LOA for FY 2025 with exclusive beneficiary earmark
            (
                _make_meta(9801, "LO", "9801", "2024-12-10"),
                header
                + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                + "Art. 8º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Comunitária Alfa, CNPJ 11.222.333/0001-44.\n",
            ),
            # Additional credit for FY 2025 with exclusive purpose earmark
            (
                _make_meta(9802, "LO", "9802", "2025-02-15"),
                header
                + "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial no orçamento vigente de 2025.\n"
                + "Art. 2º A dotação 06.01.28.846.0603.0002 é restrita à aplicação exclusivamente em ações de saúde hospitalar.\n",
            ),
            # Grant 1: for-profit entity violating LDO art. 18
            (
                _make_meta(9810, "LO", "9810", "2025-03-10"),
                header
                + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
            ),
            # Grant 2: prohibited purpose (eventos festivos) violating LDO art. 19
            (
                _make_meta(9811, "LO", "9811", "2025-04-02"),
                header
                + "Art. 1º Fica o Prefeito Municipal autorizado a conceder auxílio financeiro no valor de R$ 80.000,00 à Associação Comunitária Beta, CNPJ 22.333.444/0001-10, para realização de rodeio e eventos festivos.\n",
            ),
            # Grant 3: exceeds LDO cap (R$\u202f150.000,00 > R$ 100.000,00; also exercises U+202F parity)
            (
                _make_meta(9812, "LO", "9812", "2025-05-05"),
                header
                + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$\u202f150.000,00 à Associação de Assistência Social Esperança, CNPJ 33.444.555/0001-20.\n",
            ),
            # Grant 4: beneficiary mismatch against LOA 9801
            (
                _make_meta(9813, "LO", "9813", "2025-06-12"),
                header
                + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Comunitária Gama, CNPJ 99.888.777/0001-55.\n"
                + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
            ),
            # Grant 5: purpose mismatch against additional credit 9802 (with explicit law citation)
            (
                _make_meta(9814, "LO", "9814", "2025-07-01"),
                header
                + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 35.000,00 à Associação Cultural Rondon, CNPJ 44.555.666/0001-88, para atividades de teatro e cultura.\n"
                + "Art. 2º As despesas previstas no art. 1º correrão à conta da dotação 06.01.28.846.0603.0002 da Lei nº 9802/2025.\n",
            ),
        ]
        achados, _ = _run_fixture(fixtures)
        claims = [asdict(a) for a in achados if a.categoria == "subvencao_lrf_art26"]
        self.assertEqual(len(claims), 5)
        content, count = _render_module("LrfArt26KernelCheck", claims)
        self.assertEqual(count, 5)

        span_re = re.compile(
            r'trechoExato := "((?:[^"\\]|\\.)*)", inicio := (\d+), fim := (\d+)'
        )

        def _replace_span_sub(lean_src: str, old_sub: str, new_sub: str) -> str:
            replaced = False

            def _sub(match: re.Match[str]) -> str:
                nonlocal replaced
                raw = match.group(1)
                if replaced or old_sub not in raw:
                    return match.group(0)
                replaced = True
                new_raw = raw.replace(old_sub, new_sub, 1)
                ini = int(match.group(2))
                old_fim = int(match.group(3))
                delta = len(new_sub) - len(old_sub)
                return f'trechoExato := "{new_raw}", inicio := {ini}, fim := {old_fim + delta}'

            out = span_re.sub(_sub, lean_src)
            self.assertTrue(replaced, f"Span substring {old_sub!r} not found")
            return out

        with tempfile.TemporaryDirectory() as tmp:
            fixture = Path(tmp) / "LrfArt26.lean"
            for mut_name, span_repls, raw_repls in (
                ("valid_all_5", [], []),
                (
                    "pre_lrf_date",
                    [('\\"data\\":\\"2025-03-10\\"', '\\"data\\":\\"2000-05-04\\"')],
                    [("20250310 20240620", "20000504 20240620")],
                ),
                (
                    "post_grant_reference_date",
                    [('\\"data\\":\\"2024-06-20\\"', '\\"data\\":\\"2025-06-20\\"')],
                    [("20250310 20240620", "20250310 20250620")],
                ),
                (
                    "mismatched_ldo_year",
                    [
                        (
                            "diretrizes orçamentárias para o exercício de 2025.",
                            "diretrizes orçamentárias para o exercício de 2026.",
                        )
                    ],
                    [
                        (
                            "(.vedacaoExpressaLdo 2025 .entidadeComFinsLucrativos .entidadeComFinsLucrativos)",
                            "(.vedacaoExpressaLdo 2026 .entidadeComFinsLucrativos .entidadeComFinsLucrativos)",
                        )
                    ],
                ),
                (
                    "ldo_with_exception_proviso",
                    [
                        (
                            "entidades privadas com fins lucrativos.",
                            "entidades privadas com fins lucrativos, salvo lei específica.",
                        )
                    ],
                    [],
                ),
                (
                    "grant_equal_to_cap",
                    [("R$\u202f150.000,00", "R$\u202f100.000,00")],
                    [
                        (
                            "15000000 (.tetoValorLdoExcedido 2025 10000000)",
                            "10000000 (.tetoValorLdoExcedido 2025 10000000)",
                        )
                    ],
                ),
                (
                    "periodic_award_vs_cap",
                    [
                        (
                            "R$\u202f150.000,00 à Associação",
                            "R$\u202f150.000,00 mensais à Associação",
                        )
                    ],
                    [],
                ),
                (
                    "same_cnpj_root",
                    [("99.888.777/0001-55", "11.222.333/0002-25")],
                    [('"99888777" "11222333"', '"11222333" "11222333"')],
                ),
                (
                    "non_exclusive_loa_earmark",
                    [
                        (
                            "destina-se exclusivamente à Associação Comunitária Alfa",
                            "destina-se à Associação Comunitária Alfa",
                        )
                    ],
                    [],
                ),
                (
                    "negated_exclusivity",
                    [
                        (
                            "destina-se exclusivamente à Associação Comunitária Alfa",
                            "destina-se não exclusivamente à Associação Comunitária Alfa",
                        )
                    ],
                    [],
                ),
                (
                    "bare_nature_of_expense_code",
                    [
                        ("02.017.08.241.0065.2091", "3.1.50.43.0000"),
                        ("02.017.08.241.0065.2091", "3.1.50.43.0000"),
                    ],
                    [
                        (
                            '"02.017.08.241.0065.2091" "02.017.08.241.0065.2091"',
                            '"3.1.50.43.0000" "3.1.50.43.0000"',
                        )
                    ],
                ),
                (
                    "wrong_cited_municipal_law",
                    [("da Lei nº 9802/2025.", "da Lei nº 9999/2025.")],
                    [],
                ),
                (
                    "uncited_additional_credit",
                    [
                        (
                            "06.01.28.846.0603.0002 da Lei nº 9802/2025.",
                            "06.01.28.846.0603.0002.",
                        )
                    ],
                    [],
                ),
                (
                    "procurement_exclusion",
                    [
                        (
                            "conceder subvenção social no valor de R$ 50.000,00",
                            "celebrar contrato administrativo por licitação de R$ 50.000,00",
                        )
                    ],
                    [],
                ),
                (
                    "corrupted_sha256",
                    [],
                    [(claims[0]["evidencias"][0]["sha256"], "0" * 64)],
                ),
            ):
                with self.subTest(mutation=mut_name):
                    lean = content
                    for old_sub, new_sub in span_repls:
                        lean = _replace_span_sub(lean, old_sub, new_sub)
                    for old_tok, new_tok in raw_repls:
                        self.assertIn(old_tok, lean, f"Token {old_tok!r} not found")
                        lean = lean.replace(old_tok, new_tok, 1)
                    fixture.write_text(lean, encoding="utf-8")
                    result = subprocess.run(
                        [lake, "env", "lean", str(fixture)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    output = result.stdout + result.stderr
                    if not span_repls and not raw_repls:
                        self.assertEqual(result.returncode, 0, output)
                    else:
                        self.assertNotEqual(result.returncode, 0, output)
                        self.assertIn("decide", output)

    def test_delegacao_decreto_reserva_legal_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel proofs and tampering for delegacao_decreto_reserva_legal",
        )
        meta = _make_meta(
            9310, "LO", "9310", "2023-10-05", data_publicacao="2023-10-10"
        )
        text = (
            "Art. 1º Obrigação.\n"
            "Art. 2º A fixação do valor da multa será definida pelo Poder Executivo através de Decreto.\n"
        )
        achados, _ = _run_fixture([(meta, text)])
        deleg = next(
            a for a in achados if a.categoria == "delegacao_decreto_reserva_legal"
        )
        deleg.id = "DD-00001"
        deleg.teorema = "dd_00001"
        dd_content, _ = _render_module("DelegCheck", [asdict(deleg)])
        with tempfile.TemporaryDirectory() as tmp:
            dd_good = Path(tmp) / "deleg_good.lean"
            dd_good.write_text(dd_content, encoding="utf-8")
            dd_ok = subprocess.run(
                [lake, "env", "lean", str(dd_good)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(dd_ok.returncode, 0, dd_ok.stdout + "\n" + dd_ok.stderr)

            for mut_name, repls in (
                (
                    "procedural_regulation",
                    [
                        (
                            "Art. 2º A fixação do valor da multa será definida pelo Poder Executivo através de Decreto.",
                            "Art. 2º O Poder Executivo regulamentará esta Lei por Decreto no prazo de 90 dias.",
                        )
                    ],
                ),
                (
                    "prohibited_delegation",
                    [
                        (
                            "Art. 2º A fixação do valor da multa será definida pelo Poder Executivo através de Decreto.",
                            "Art. 2º É vedado ao Poder Executivo fixar por Decreto o valor da multa.",
                        )
                    ],
                ),
                (
                    "with_legal_range",
                    [
                        (
                            "Art. 2º A fixação do valor da multa será definida pelo Poder Executivo através de Decreto.",
                            "Art. 2º A fixação do valor da multa será definida por Decreto entre o mínimo de 10 e máximo de 100 UFM.",
                        )
                    ],
                ),
                (
                    "fractional_percent_range",
                    [
                        (
                            "Art. 2º A fixação do valor da multa será definida pelo Poder Executivo através de Decreto.",
                            "Art. 2º O valor da multa será fixado por Decreto entre 0,5% e 2,5% do valor da operação.",
                        )
                    ],
                ),
                (
                    "wrong_materia",
                    [
                        (
                            "materia := .fixacaoMultaSemFaixa",
                            "materia := .reducaoTributaria",
                        )
                    ],
                ),
                (
                    "limite_true",
                    [
                        (
                            "possuiLimiteInflacaoOuFaixaLegal := false",
                            "possuiLimiteInflacaoOuFaixaLegal := true",
                        )
                    ],
                ),
            ):
                with self.subTest(delegation_mutation=mut_name):
                    mut_code = dd_content
                    for old_tok, new_tok in repls:
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"deleg_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered DelegacaoDecretoReservaLegalConfere ({mut_name}) unexpectedly compiled",
                    )

    def test_comando_alterador_divergente_tampering_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel proofs and tampering for comando_alterador_divergente",
        )
        with tempfile.TemporaryDirectory() as tmp:
            # Divergent amending command positive + negative tampering controls under Lean kernel.
            cmd_meta = _make_meta(
                9203, "LC", "9203", "2025-05-10", data_publicacao="2025-05-11"
            )
            cmd_text = (
                "Art. 1º O Art. 122 da Lei Complementar nº 154/2024 passa a vigorar com a seguinte alteração:\n"
                "“Art. 88. Ao ocupante do cargo fica assegurada a vantagem.”\n"
                "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
            )
            cmd_achados, _ = _run_fixture([(cmd_meta, cmd_text)])
            cmd_f = next(
                a for a in cmd_achados if a.categoria == "comando_alterador_divergente"
            )
            cmd_f.id = "CD-00001"
            cmd_f.teorema = "cd_00001"
            cd_content, _ = _render_module("CmdDivCheck", [asdict(cmd_f)])
            cd_good = Path(tmp) / "cmd_div_good.lean"
            cd_good.write_text(cd_content, encoding="utf-8")
            cd_ok = subprocess.run(
                [lake, "env", "lean", str(cd_good)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(cd_ok.returncode, 0, cd_ok.stdout + "\n" + cd_ok.stderr)

            for mut_name, repls in (
                (
                    "equal_articles",
                    [
                        ("“Art. 88.", "“Art. 122."),
                        ("artTranscrito := 8800", "artTranscrito := 12200"),
                    ],
                ),
                ("plural_command", [("O Art. 122", "Os Arts. 122")]),
                (
                    "insertion_anchor",
                    [("O Art. 122", "Fica acrescido, após o Art. 122")],
                ),
                ("missing_art_prefix", [("“Art. 88.", "“Art 88.")]),
                (
                    "mismatched_art_transcrito",
                    [("artTranscrito := 8800", "artTranscrito := 9900")],
                ),
                (
                    "intervening_unquoted_art",
                    [
                        (
                            "alteração:\\n“Art. 88.",
                            "alteração:\\nArt. 2º Outro.\\n“Art. 88.",
                        )
                    ],
                ),
            ):
                with self.subTest(comando_alterador_mutation=mut_name):
                    mut_code = cd_content
                    for old_tok, new_tok in repls:
                        updated = mut_code.replace(old_tok, new_tok, 1)
                        self.assertNotEqual(
                            updated, mut_code, f"Token {old_tok!r} not found"
                        )
                        mut_code = updated
                    mut_file = Path(tmp) / f"cmd_div_{mut_name}.lean"
                    mut_file.write_text(mut_code, encoding="utf-8")
                    mut_res = subprocess.run(
                        [lake, "env", "lean", str(mut_file)],
                        cwd=REPO_ROOT,
                        capture_output=True,
                        text=True,
                    )
                    self.assertNotEqual(
                        mut_res.returncode,
                        0,
                        f"Tampered ComandoAlteradorDivergenteConfere ({mut_name}) unexpectedly compiled",
                    )

            # Real suffix mismatch with coupled en-dash compiles cleanly under Lean kernel.
            dash_meta = _make_meta(
                9204, "LC", "9204", "2025-05-12", data_publicacao="2025-05-13"
            )
            dash_text = (
                "Art. 1º O art. 10-A da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 10–B. Novo texto.”\n"
            )
            dash_achados, _ = _run_fixture([(dash_meta, dash_text)])
            dash_f = next(
                a for a in dash_achados if a.categoria == "comando_alterador_divergente"
            )
            dash_f.id = "CD-00002"
            dash_f.teorema = "cd_00002"
            dash_content, _ = _render_module("CmdDivDashCheck", [asdict(dash_f)])
            dash_good = Path(tmp) / "cmd_div_dash_good.lean"
            dash_good.write_text(dash_content, encoding="utf-8")
            dash_ok = subprocess.run(
                [lake, "env", "lean", str(dash_good)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                dash_ok.returncode, 0, dash_ok.stdout + "\n" + dash_ok.stderr
            )

    def test_colisao_normativa_simultanea_lean_kernel_check(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify colisao_normativa_simultanea under Lean"
        )
        base = _make_meta(42, "LC", "26", "2002-12-19", data_publicacao="2002-12-20")
        m_lo = _make_meta(
            10352, "LO", "5251", "2021-06-29", data_publicacao="2021-06-29"
        )
        m_lc = _make_meta(
            10353, "LC", "129", "2021-06-29", data_publicacao="2021-06-29"
        )
        m_leap_a = _make_meta(
            10355, "LO", "5300", "2024-01-30", data_publicacao="2024-02-01"
        )
        m_leap_b = _make_meta(
            10356, "LC", "140", "2024-02-10", data_publicacao="2024-02-12"
        )
        m_self = _make_meta(
            10354, "LC", "130", "2021-07-05", data_publicacao="2021-07-06"
        )
        achados, _ = _run_fixture(
            [
                (base, "Art. 10. Base.\n"),
                (
                    m_lo,
                    "Art. 1º Fica alterado o Capítulo III da Lei Complementar nº 26/2002.\n"
                    "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                ),
                (
                    m_lc,
                    "Art. 1º Fica alterado o Capítulo III da Lei Complementar nº 26/2002.\n"
                    "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n",
                ),
                (
                    m_leap_a,
                    "Art. 1º Fica alterado o inciso II do § 1º do art. 10 da Lei Complementar nº 26/2002.\n"
                    "Art. 2º Esta Lei entra em vigor decorridos 45 (quarenta e cinco) dias após a sua publicação.\n",
                ),
                (
                    m_leap_b,
                    "Art. 1º Fica revogado o inciso II do § 1º do art. 10 da Lei Complementar nº 26/2002.\n"
                    "Art. 2º Esta Lei Complementar entra em vigor em 17/03/2024.\n",
                ),
                (
                    m_self,
                    "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 26/2002.\n"
                    "Art. 2º Fica revogado o art. 10 da Lei Complementar nº 26/2002.\n",
                ),
            ]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits), 3)
        self.assertTrue(all(h.extracao == "verificada_no_kernel" for h in hits))
        items = [asdict(h) for h in hits]
        content, count = _render_module("ColisaoFixture", items)
        self.assertEqual(count, 3)
        self.assertIn("BrLaw.Evidencia.ColisaoMesmaDataConfere", content)
        self.assertIn("BrLaw.Evidencia.AutocontradicaoMesmoAtoConfere", content)
        self.assertIn(":= by decide +kernel", content)

        with tempfile.TemporaryDirectory() as tmp:
            shard = Path(tmp) / "ColisaoFixture.lean"
            shard.write_text(content, encoding="utf-8")
            res = subprocess.run(
                [lake, "env", "lean", str(shard)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stdout + "\n" + res.stderr)

            # Explicit Lean kernel counterexamples proving ¬ ColisaoMesmaDataConfere and
            # ¬ AutocontradicaoMesmoAtoConfere via decide +kernel
            neg_lean = """import BrLaw.Evidencia.Remissoes

namespace BrLaw.TestNegColisao

private def mkCatField (papel urn : String) (sid : Nat) (ptr txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := papel, tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := "catalogo.json",
  sha256 := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
  trechoExato := txt, inicio := 0, fim := 0, linhaInicio := 0, linhaFim := 0, ponteiroJson := ptr
}

private def mkCat (urn : String) (sid : Nat) (tipo num ano data : String) (pub : Option String := none) :
    BrLaw.Evidencia.EvidenciaCatalogo := {
  evSourceId := mkCatField "cat_source_id" urn sid "/source_id" s!"\\"source_id\\":{sid}",
  evUrn := mkCatField "cat_urn" urn sid "/urn" s!"\\"urn\\":\\"{urn}\\"",
  evTipoSigla := mkCatField "cat_tipo_sigla" urn sid "/tipo_sigla" s!"\\"tipo_sigla\\":\\"{tipo}\\"",
  evNumero := mkCatField "cat_numero" urn sid "/numero" s!"\\"numero\\":\\"{num}\\"",
  evAno := mkCatField "cat_ano" urn sid "/ano" s!"\\"ano\\":{ano}",
  evData := mkCatField "cat_data" urn sid "/data" s!"\\"data\\":\\"{data}\\"",
  evDataPublicacao := pub.map (fun p => mkCatField "cat_data_publicacao" urn sid "/data_publicacao" s!"\\"data_publicacao\\":\\"{p}\\"")
}

private def mkSpan (papel urn : String) (sid : Nat) (sha txt : String) (ini : Nat) : BrLaw.Evidencia.FonteTrecho := {
  papel := papel, tipoFonte := .textoExtraido, urn := urn, sourceId := sid, snapshot := s!"txt/{sid}.txt",
  sha256 := sha, trechoExato := txt, inicio := ini, fim := ini + txt.length,
  linhaInicio := 1, linhaFim := 1, ponteiroJson := ""
}

private def shaA : String := "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
private def shaB : String := "cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc"
private def urnT : String := "urn:lex:br;pr;mcr:municipal:lei.complementar:2002-12-19;26"
private def urnA : String := "urn:lex:br;pr;mcr:municipal:lei:2021-06-29;5251"
private def urnB : String := "urn:lex:br;pr;mcr:municipal:lei.complementar:2021-06-29;129"

private def catT : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnT 42 "LC" "26" "2002" "2002-12-19" (some "2002-12-20")
private def catA : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnA 10352 "LO" "5251" "2021" "2021-06-29" (some "2021-06-29")
private def catANoPub : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnA 10352 "LO" "5251" "2021" "2021-06-29" none
private def catB : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnB 10353 "LC" "129" "2021" "2021-06-29" (some "2021-06-29")
private def catBNextDay : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnB 10353 "LC" "129" "2021" "2021-06-29" (some "2021-06-30")

private def acaoA : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_a" urnA 10352 shaA "Fica alterado o art. 10 da Lei Complementar nº 26/2002." 0
private def vigA : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "clausula_vigencia_a" urnA 10352 shaA "Esta Lei entra em vigor na data de sua publicação." 100
private def acaoB : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_b" urnB 10353 shaB "Fica alterado o art. 10 da Lei Complementar nº 26/2002." 0
private def vigB : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "clausula_vigencia_b" urnB 10353 shaB "Esta Lei Complementar entra em vigor na data de sua publicação." 100

-- 1) Different effective dates (2021-06-29 vs 2021-06-30)
theorem neg_different_dates :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoA vigA catA acaoB vigB catBNextDay catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 2) Same act on both sides (catA == catA)
theorem neg_same_act_as_both_sides :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoA vigA catA acaoA vigA catA catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 3) Different target devices (art.10 vs art.11)
private def acaoBArt11 : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_b" urnB 10353 shaB "Fica alterado o art. 11 da Lei Complementar nº 26/2002." 0
theorem neg_different_devices :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoA vigA catA acaoBArt11 vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 4) Both repeal (.revoga + .revoga, neither .altera)
private def revA : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_a" urnA 10352 shaA "Fica revogado o art. 10 da Lei Complementar nº 26/2002." 0
private def revB : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_b" urnB 10353 shaB "Fica revogado o art. 10 da Lei Complementar nº 26/2002." 0
theorem neg_both_repeal :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        revA vigA catA revB vigB catB catT .revoga .revoga "art.10" 20210629 := by
  decide +kernel

-- 5) Non-operative passive mention
private def acaoPassive : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_a" urnA 10352 shaA "nos termos do art. 10 da Lei Complementar nº 26/2002." 0
theorem neg_passive_mention :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoPassive vigA catA acaoB vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 6) Quoted mention
private def acaoQuoted : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_a" urnA 10352 shaA "“Fica alterado o art. 10 da Lei Complementar nº 26/2002.”" 0
theorem neg_quoted_clause :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoQuoted vigA catA acaoB vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 7) Qualified commencement clause
private def vigQual : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "clausula_vigencia_a" urnA 10352 shaA "Esta Lei entra em vigor na data de sua publicação, salvo o art. 1º." 100
theorem neg_qualified_vigencia :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoA vigQual catA acaoB vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 8) OCR Roman noise (`Capítulo Ill`)
private def acaoOcr : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_a" urnA 10352 shaA "Fica alterado o Capítulo Ill da Lei Complementar nº 26/2002." 0
private def acaoCapClean : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_b" urnB 10353 shaB "Fica alterado o Capítulo III da Lei Complementar nº 26/2002." 0
theorem neg_ocr_roman :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoOcr vigA catA acaoCapClean vigB catB catT .altera .altera "capitulo.III" 20210629 := by
  decide +kernel

-- 9) Written-date mismatch (20 de dezembro vs catalog 2002-12-19)
private def acaoWrongDate : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_norma_a" urnA 10352 shaA "Fica alterado o art. 10 da Lei Complementar nº 26, de 20 de dezembro de 2002." 0
theorem neg_written_date_mismatch :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoWrongDate vigA catA acaoB vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 10) Overlapping action and commencement spans inside act A
private def vigAOverlap : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "clausula_vigencia_a" urnA 10352 shaA "Esta Lei entra em vigor na data de sua publicação." 10
theorem neg_overlapping_spans :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoA vigAOverlap catA acaoB vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 11) Missing dataPublicacao when commencement is naPublicacao
theorem neg_missing_pub_date :
    ¬ BrLaw.Evidencia.ColisaoMesmaDataConfere
        acaoA vigA catANoPub acaoB vigB catB catT .altera .altera "art.10" 20210629 := by
  decide +kernel

-- 12) Mode 2 (mesmo_ato): overlapping spans
private def revAOverlap : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_revoga" urnA 10352 shaA "Fica revogado o art. 10 da Lei Complementar nº 26/2002." 5
theorem neg_mesmo_ato_overlap :
    ¬ BrLaw.Evidencia.AutocontradicaoMesmoAtoConfere acaoA revAOverlap catA catT "art.10" := by
  decide +kernel

-- 13) Mode 2 (mesmo_ato): both alter (no repeal)
private def altA2 : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_revoga" urnA 10352 shaA "Fica alterado o art. 10 da Lei Complementar nº 26/2002." 100
theorem neg_mesmo_ato_both_alter :
    ¬ BrLaw.Evidencia.AutocontradicaoMesmoAtoConfere acaoA altA2 catA catT "art.10" := by
  decide +kernel

-- 14) Mode 2 (mesmo_ato): distinct devices (caput vs inciso III)
private def altACaput : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_altera" urnA 10352 shaA "Fica alterado o caput do art. 10 da Lei Complementar nº 26/2002." 0
private def revAInc3 : BrLaw.Evidencia.FonteTrecho :=
  mkSpan "acao_revoga" urnA 10352 shaA "Fica revogado o inciso III do art. 10 da Lei Complementar nº 26/2002." 100
theorem neg_mesmo_ato_distinct_devices :
    ¬ BrLaw.Evidencia.AutocontradicaoMesmoAtoConfere altACaput revAInc3 catA catT "art.10:caput" := by
  decide +kernel

end BrLaw.TestNegColisao
"""
            neg_file = Path(tmp) / "ColisaoNeg.lean"
            neg_file.write_text(neg_lean, encoding="utf-8")
            neg_res = subprocess.run(
                [lake, "env", "lean", str(neg_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                neg_res.returncode, 0, neg_res.stdout + "\n" + neg_res.stderr
            )

    def test_remissao_dispositivo_duplicado_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Lean kernel proofs for remissao_dispositivo_duplicado"
        )

        # 1) Short internal explicit
        m_int = _make_meta(
            8401, "LO", "401", "2024-06-15", data_publicacao="2024-06-16"
        )
        t_int = (
            "Art. 1º Aplica-se o art. 2º desta Lei.\n"
            "Art. 2º Primeira regra.\n"
            "Art. 2º Segunda regra.\n"
        )
        # 2) External cross-law
        m_ext_tgt = _make_meta(
            8402, "LO", "402", "2010-05-10", data_publicacao="2010-05-11"
        )
        t_ext_tgt = (
            "Art. 1º Base.\n"
            "Art. 2º Caput:\n"
            "I - primeiro inciso A;\n"
            "I - primeiro inciso B.\n"
        )
        m_ext_src = _make_meta(
            8403, "LO", "403", "2024-06-15", data_publicacao="2024-06-16"
        )
        t_ext_src = "Art. 1º Aplica-se o inciso I do art. 2º da Lei nº 402/2010.\n"
        # 3) Chunked (> 192 UTF-8 bytes) target recorte
        filler = (
            "Texto administrativo extenso para forçar divisão em partes no recorte estrutural. "
            * 4
        )
        m_chunk = _make_meta(
            8404, "LO", "404", "2024-06-15", data_publicacao="2024-06-16"
        )
        t_chunk = (
            "Art. 1º Aplica-se o § 1º do art. 2º desta Lei.\n"
            f"Art. 2º {filler}\n"
            f"§ 1º {filler}\n"
            f"§ 1º {filler}\n"
        )

        achados, _ = _run_fixture(
            [
                (m_int, t_int),
                (m_ext_tgt, t_ext_tgt),
                (m_ext_src, t_ext_src),
                (m_chunk, t_chunk),
            ]
        )
        items = [
            asdict(a)
            for a in achados
            if a.categoria == "remissao_dispositivo_duplicado"
        ]
        self.assertEqual(len(items), 3)
        for idx, it in enumerate(items, 1):
            it["id"] = f"RD-{idx:05d}"
            it["teorema"] = f"rd_{idx:05d}"

        content, count = _render_module("RemissaoDupKernelCheck", items)
        self.assertEqual(count, 3)
        self.assertIn("remissaoDispositivoDuplicadoConfere_of_partes", content)

        with tempfile.TemporaryDirectory() as tmp:
            good_file = Path(tmp) / "remissao_dup_good.lean"
            good_file.write_text(content, encoding="utf-8")
            ok = subprocess.run(
                [lake, "env", "lean", str(good_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

            # Prove negations directly with `decide +kernel` for mutated witnesses.
            neg_lean = """import BrLaw.Evidencia

namespace BrLaw.TestNegRemissaoDup

private def citOk : BrLaw.Evidencia.FonteTrecho := {
  papel := "remissao_origem"
  tipoFonte := .textoExtraido
  urn := "urn:lex:br;pr;mcr:lei:2024;401"
  sourceId := 8401
  snapshot := "txt/8401.txt"
  sha256 := "abc"
  trechoExato := "art. 2º desta Lei"
  inicio := 0
  fim := 17
  linhaInicio := 1
  linhaFim := 1
  ponteiroJson := ""
}

private def alvoOk : BrLaw.Evidencia.FonteTrecho := {
  papel := "recorte_estrutural"
  tipoFonte := .textoExtraido
  urn := "urn:lex:br;pr;mcr:lei:2024;401"
  sourceId := 8401
  snapshot := "txt/8401.txt"
  sha256 := "abc"
  trechoExato := "Art. 2º Primeira regra.\\nArt. 2º Segunda regra."
  inicio := 0
  fim := 47
  linhaInicio := 2
  linhaFim := 3
  ponteiroJson := ""
}

private def alvoCrossParent : BrLaw.Evidencia.FonteTrecho := {
  alvoOk with
  trechoExato := "Art. 2º Um.\\n§ 1º A.\\nArt. 3º Dois.\\n§ 1º B."
}

private def citPar : BrLaw.Evidencia.FonteTrecho := {
  citOk with
  trechoExato := "§ 1º do art. 2º desta Lei"
}

private def alvoWrongSid : BrLaw.Evidencia.FonteTrecho := {
  alvoOk with sourceId := 9999
}

-- 1) Wrong target designator / suffix (200 -> 201 = Art. 2º-A)
theorem neg_wrong_designator :
    ¬ BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere
        citOk alvoOk .internaExplicita { artigo := 201, paragrafo := 0, inciso := 0, alinea := 0 } 0 1 := by
  decide +kernel

-- 2) Wrong second head position
theorem neg_wrong_pos2 :
    ¬ BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere
        citOk alvoOk .internaExplicita { artigo := 200, paragrafo := 0, inciso := 0, alinea := 0 } 0 2 := by
  decide +kernel

-- 3) Mismatched source identity
theorem neg_wrong_source_id :
    ¬ BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere
        citOk alvoWrongSid .internaExplicita { artigo := 200, paragrafo := 0, inciso := 0, alinea := 0 } 0 1 := by
  decide +kernel

-- 4) Target occurrence crossing parent boundary (Art. 2º § 1º vs Art. 3º § 1º)
theorem neg_cross_parent :
    ¬ BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere
        citPar alvoCrossParent .internaExplicita { artigo := 200, paragrafo := 100, inciso := 0, alinea := 0 } 1 3 := by
  decide +kernel

-- 5) Form-feed page break inside citation fails Lean whitespace decoding
private def citFormFeed : BrLaw.Evidencia.FonteTrecho := {
  citOk with trechoExato := "art. 2º\\x0c\\n desta Lei"
}

theorem neg_form_feed :
    ¬ BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere
        citFormFeed alvoOk .internaExplicita { artigo := 200, paragrafo := 0, inciso := 0, alinea := 0 } 0 1 := by
  decide +kernel

-- 6) Ambiguous anaphoric `da mesma Lei` is not accepted as explicit self-reference
private def citMesmaLei : BrLaw.Evidencia.FonteTrecho := {
  citOk with trechoExato := "art. 2º da mesma Lei"
}

theorem neg_da_mesma_lei :
    ¬ BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere
        citMesmaLei alvoOk .internaExplicita { artigo := 200, paragrafo := 0, inciso := 0, alinea := 0 } 0 1 := by
  decide +kernel

end BrLaw.TestNegRemissaoDup
"""
            neg_file = Path(tmp) / "remissao_dup_neg.lean"
            neg_file.write_text(neg_lean, encoding="utf-8")
            neg_res = subprocess.run(
                [lake, "env", "lean", str(neg_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                neg_res.returncode, 0, neg_res.stdout + "\n" + neg_res.stderr
            )

    def test_hierarquia_normativa_verified_and_counterexamples_under_lean(
        self,
    ) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel positive proofs and counterexamples for hierarquia_normativa",
        )
        lc_t = _make_meta(710, "LC", "10", "2010-05-10", data_publicacao="2010-05-11")
        lom_t = _make_meta(711, "LOM", "1", "1990-04-05", data_publicacao="1990-04-06")
        elo_t = _make_meta(712, "ELO", "4", "2015-03-10", data_publicacao="2015-03-11")
        fixtures = [
            (lc_t, "Art. 1º Norma complementar.\nArt. 5º Disposição.\n"),
            (lom_t, "Art. 1º Lei Orgânica.\nArt. 5º Disposição.\n"),
            (elo_t, "Art. 1º Emenda.\nArt. 12. Disposição.\n"),
            (
                _make_meta(720, "LO", "200", "2020-01-10"),
                "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n",
            ),
            (
                _make_meta(721, "LO", "201", "2020-02-10"),
                "Art. 1º Fica revogado o art. 5º da Lei Complementar nº 10/2010.\n",
            ),
            (
                _make_meta(722, "LO", "202", "2020-03-10"),
                "Art. 1º O art. 5º da Lei Complementar nº 10/2010 passa a vigorar com a seguinte redação:\n"
                "“Art. 5º Novo texto.”\n",
            ),
            (
                _make_meta(723, "LO", "203", "2020-04-10"),
                "Art. 1º Dá nova redação ao art. 5º, parágrafo único, da Lei Orgânica Municipal nº 1/1990:\n"
                "“Parágrafo único. Texto.”\n",
            ),
            (
                _make_meta(724, "LC", "204", "2020-05-10"),
                "Art. 1º Acrescenta o § 3º ao art. 12 da Emenda à Lei Orgânica nº 4/2015:\n"
                "“§ 3º Texto.”\n",
            ),
        ]
        achados, _ = _run_fixture(fixtures)
        claims = [asdict(a) for a in achados if a.categoria == "hierarquia_normativa"]
        self.assertEqual(len(claims), 5)
        for idx, c in enumerate(claims, start=1):
            self.assertEqual(c["extracao"], "verificada_no_kernel")
            c["id"] = f"HIER-0000{idx}"
            c["teorema"] = f"hier_pos_{idx}"

        content, count = _render_module("HierarquiaKernelCheck", claims)
        self.assertEqual(count, 5)
        self.assertIn("BrLaw.Evidencia.HierarquiaNormativaConfere", content)

        with tempfile.TemporaryDirectory() as tmp:
            pos_file = Path(tmp) / "hier_pos.lean"
            pos_file.write_text(content, encoding="utf-8")
            pos_res = subprocess.run(
                [lake, "env", "lean", str(pos_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                pos_res.returncode, 0, pos_res.stdout + "\n" + pos_res.stderr
            )

            # Explicit Lean kernel counterexamples proving ¬ HierarquiaNormativaConfere
            neg_lean = """import BrLaw.Evidencia.Remissoes

namespace BrLaw.TestNegHierarquia

private def mkCatField (papel urn : String) (sid : Nat) (ptr txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := papel, tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := "catalogo.json",
  sha256 := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
  trechoExato := txt, inicio := 0, fim := 0, linhaInicio := 0, linhaFim := 0, ponteiroJson := ptr
}

private def mkCat (urn : String) (sid : Nat) (tipo num ano data : String) : BrLaw.Evidencia.EvidenciaCatalogo := {
  evSourceId := mkCatField "cat_source_id" urn sid "/source_id" s!"\\"source_id\\":{sid}",
  evUrn := mkCatField "cat_urn" urn sid "/urn" s!"\\"urn\\":\\"{urn}\\"",
  evTipoSigla := mkCatField "cat_tipo_sigla" urn sid "/tipo_sigla" s!"\\"tipo_sigla\\":\\"{tipo}\\"",
  evNumero := mkCatField "cat_numero" urn sid "/numero" s!"\\"numero\\":\\"{num}\\"",
  evAno := mkCatField "cat_ano" urn sid "/ano" s!"\\"ano\\":{ano}",
  evData := mkCatField "cat_data" urn sid "/data" s!"\\"data\\":\\"{data}\\""
}

private def mkClause (urn : String) (sid : Nat) (txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := "clausula_revogacao", tipoFonte := .textoExtraido, urn := urn, sourceId := sid, snapshot := s!"txt/{sid}.txt",
  sha256 := "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
  trechoExato := txt, inicio := 0, fim := txt.length, linhaInicio := 1, linhaFim := 1, ponteiroJson := ""
}

private def urnLo : String := "urn:lex:br;pr;mcr:municipal:lei:2020-01-10;200"
private def urnLc : String := "urn:lex:br;pr;mcr:municipal:lei.complementar:2010-05-10;10"
private def urnLc2 : String := "urn:lex:br;pr;mcr:municipal:lei.complementar:2020-01-10;201"
private def urnLom : String := "urn:lex:br;pr;mcr:municipal:lei.organica:1990-04-05;1"
private def urnDec : String := "urn:lex:br;pr;mcr:municipal:decreto:2020-01-10;300"

private def catLo : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnLo 720 "LO" "200" "2020" "2020-01-10"
private def catLc : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnLc 710 "LC" "10" "2010" "2010-05-10"
private def catLc2 : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnLc2 721 "LC" "201" "2020" "2020-01-10"
private def catLom : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnLom 711 "LOM" "1" "1990" "1990-04-05"
private def catDec : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnDec 730 "DEC" "300" "2020" "2020-01-10"
private def catLoAs10 : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnLc 710 "LO" "10" "2010" "2010-05-10"
private def catLcSameSid : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnLc 720 "LC" "10" "2010" "2010-05-10"

private def clRevLc : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLo 720 "Fica revogada a Lei Complementar nº 10/2010."
private def clRevLcFromLc2 : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLc2 721 "Fica revogada a Lei Complementar nº 10/2010."
private def clRevLcFromLom : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLom 711 "Fica revogada a Lei Complementar nº 10/2010."
private def clRevLcFromDec : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnDec 730 "Fica revogada a Lei Complementar nº 10/2010."
private def clWrongSid : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLo 999 "Fica revogada a Lei Complementar nº 10/2010."
private def clWrongDate : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLo 720 "Fica revogada a Lei Complementar nº 10, de 15 de maio de 2010."
private def clPassive : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLo 720 "nos termos da Lei Complementar nº 10/2010."
private def clQuoted : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLo 720 "“Fica revogada a Lei Complementar nº 10/2010.”"
private def clQualifier : BrLaw.Evidencia.FonteTrecho :=
  mkClause urnLo 720 "Fica revogada a Lei Complementar nº 10/2010 no que couber."

-- 1) Allowed same-level (LC -> LC) and higher-level (LOM -> LC)
theorem neg_same_level_lc_lc :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLcFromLc2 catLc2 catLc .revoga 0 0 .leiComplementar .leiComplementar := by
  decide +kernel

theorem neg_higher_level_lom_lc :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLcFromLom catLom catLc .revoga 0 0 .leiOrganica .leiComplementar := by
  decide +kernel

-- 2) Non-hierarchy catalog type (DEC)
theorem neg_non_hierarchy_dec :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLcFromDec catDec catLc .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

-- 3) Mismatched catalog type (clause cites LC 10/2010, catalog is LO 10/2010)
theorem neg_mismatched_catalog_type :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLc catLo catLoAs10 .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

-- 4) Written-date conflict (15 de maio vs 2010-05-10)
theorem neg_written_date_conflict :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clWrongDate catLo catLc .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

-- 5) Surrogate / mismatched sourceId on text evidence
theorem neg_surrogate_source_id :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clWrongSid catLo catLc .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

-- 6) Same sourceId across origin and target catalog records
theorem neg_same_source_id :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLc catLo catLcSameSid .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

-- 7) Non-operative passive, quoted, and qualified mentions
theorem neg_passive_mention :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clPassive catLo catLc .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

theorem neg_quoted_mention :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clQuoted catLo catLc .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

theorem neg_qualified_mention :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clQualifier catLo catLc .revoga 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

-- 8) Mismatched operation (.altera on repeal clause) and mismatched article
theorem neg_wrong_operation :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLc catLo catLc .altera 0 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

theorem neg_wrong_article :
    ¬ BrLaw.Evidencia.HierarquiaNormativaConfere
        clRevLc catLo catLc .revoga 500 0 .leiOrdinaria .leiComplementar := by
  decide +kernel

end BrLaw.TestNegHierarquia
"""
            neg_file = Path(tmp) / "hier_neg.lean"
            neg_file.write_text(neg_lean, encoding="utf-8")
            neg_res = subprocess.run(
                [lake, "env", "lean", str(neg_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                neg_res.returncode, 0, neg_res.stdout + "\n" + neg_res.stderr
            )

    def test_multa_faixas_incompativeis_kernel_witness_and_counterexamples(
        self,
    ) -> None:
        lake = _require_lean_fixture_lake(
            self,
            "verify Lean kernel proofs and counterexamples for multa_faixas_incompativeis",
        )
        # Positive synthetic corpus:
        # 1) Cross-norm UFM (self-ref + external ref)
        # 2) Cross-norm BRL with m²/m2 + reincidência + lettered art/par/inc + long >192-byte chunked clause
        # 3) Same-norm VR with por animal qualifier
        lc_ufm_1 = _make_meta(9601, "LC", "9601", "2020-05-10")
        lc_ufm_2 = _make_meta(9602, "LO", "9602", "2021-06-15")
        lc_brl_1 = _make_meta(9603, "LC", "9603", "2020-07-01")
        lc_brl_2 = _make_meta(9604, "LO", "9604", "2021-08-20")
        lo_vr = _make_meta(9605, "LO", "9605", "2022-03-01")
        long_prefix = (
            "Art. 2º Em caso de constatação pela fiscalização sanitária e de obras "
            "municipais do descumprimento reiterado das normas urbanísticas, ambientais "
            "e edilícias vigentes no território municipal, "
        )
        fixtures = [
            (
                lc_ufm_1,
                "Art. 5º Proibição.\n"
                "Parágrafo único. Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM.\n",
            ),
            (
                lc_ufm_2,
                "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 9601/2020, aplicável ao proprietário, multa de 30 a 60 UFM.\n",
            ),
            (
                lc_brl_1,
                "Art. 5º-A Proibição.\n"
                "§ 1º-B Regra detalhada.\n"
                + long_prefix
                + "pela infração ao art. 5º-A, § 1º-B, inciso II-A desta Lei Complementar, "
                "aplicável ao proprietário, em caso de reincidência, multa de R$ 100,00 a R$ 200,00 por m².\n",
            ),
            (
                lc_brl_2,
                "Art. 3º Pela infração ao art. 5º-A, § 1º-B, inciso II-A da Lei Complementar nº 9603/2020, "
                "aplicável ao proprietário, em caso de reincidência, multa de R$ 500,00 a R$ 900,00 por m2.\n",
            ),
            (
                lo_vr,
                "Art. 10. Obrigação.\n"
                "§ 1º Pela infração ao art. 10 desta Lei, aplicável ao infrator, multa de 5 a 10 VR por animal.\n"
                "§ 2º Pela infração ao art. 10 desta Lei, aplicável ao infrator, multa de 20 a 40 VR por animal.\n",
            ),
        ]
        achados, _ = _run_fixture(fixtures)
        incompat = [a for a in achados if a.categoria == "multa_faixas_incompativeis"]
        self.assertEqual(len(incompat), 3)
        for idx, item in enumerate(incompat, start=1):
            self.assertEqual(item.extracao, "verificada_no_kernel")
            item.id = f"MFI-0000{idx}"
            item.teorema = f"mfi_0000{idx}"

        pos_content, pos_count = _render_module(
            "MultaFaixasKernelCheck", [asdict(a) for a in incompat]
        )
        self.assertEqual(pos_count, 3)
        self.assertIn(
            "BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere", pos_content
        )
        self.assertIn("trechoPartes :=", pos_content)

        with tempfile.TemporaryDirectory() as tmp:
            pos_file = Path(tmp) / "multa_faixas_pos.lean"
            pos_file.write_text(pos_content, encoding="utf-8")
            pos_res = subprocess.run(
                [lake, "env", "lean", str(pos_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                pos_res.returncode, 0, pos_res.stdout + "\n" + pos_res.stderr
            )

            # Adversarial counterexamples proved strictly false (¬ P) in the Lean kernel
            neg_lean = r"""import BrLaw.Evidencia

namespace BrLaw.TestNegMultaFaixas

private def mkCat (pref : String) (sid : Nat) (tipo num ano dataStr urn : String) : BrLaw.Evidencia.EvidenciaCatalogo :=
  let snap := "catalog.json?source_id=" ++ toString sid
  let sha := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  { evSourceId := { papel := pref ++ "_source_id", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := sha, trechoExato := "\"source_id\":" ++ toString sid, inicio := 0, fim := 15, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/source_id" }
    evUrn := { papel := pref ++ "_urn", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := sha, trechoExato := "\"urn\":\"" ++ urn ++ "\"", inicio := 0, fim := 20, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/urn" }
    evTipoSigla := { papel := pref ++ "_tipo_sigla", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := sha, trechoExato := "\"tipo_sigla\":\"" ++ tipo ++ "\"", inicio := 0, fim := 17, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/tipo_sigla" }
    evNumero := { papel := pref ++ "_numero", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := sha, trechoExato := "\"numero\":\"" ++ num ++ "\"", inicio := 0, fim := 15, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/numero" }
    evAno := { papel := pref ++ "_ano", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := sha, trechoExato := "\"ano\":" ++ ano, inicio := 0, fim := 10, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/ano" }
    evData := { papel := pref ++ "_data", tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := snap, sha256 := sha, trechoExato := "\"data\":\"" ++ dataStr ++ "\"", inicio := 0, fim := 19, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
    evDataPublicacao := none
    evMateriaId := none }

private def mkTxt (papel urn : String) (sid : Nat) (txt : String) (ini fim : Nat) : BrLaw.Evidencia.FonteTrecho :=
  { papel := papel
    tipoFonte := .textoExtraido
    urn := urn
    sourceId := sid
    snapshot := "txt/" ++ toString sid ++ ".txt"
    sha256 := "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    trechoExato := txt
    inicio := ini
    fim := fim
    linhaInicio := 1
    linhaFim := 1 }

private def urn1 : String := "urn:lex:br;pr;mcr:municipal:lc:2020-05-10;9601"
private def urn2 : String := "urn:lex:br;pr;mcr:municipal:lo:2021-06-15;9602"

private def cat1 : BrLaw.Evidencia.EvidenciaCatalogo :=
  mkCat "cat_norma_1" 9601 "LC" "9601" "2020" "2020-05-10" urn1

private def cat2 : BrLaw.Evidencia.EvidenciaCatalogo :=
  mkCat "cat_norma_2" 9602 "LO" "9602" "2021" "2021-06-15" urn2

private def ofensaBase : BrLaw.Evidencia.ChaveOfensaMulta :=
  { norma := { tipo := .lc, numero := 9601, ano := 2020 }, artigo := 500, paragrafo := 0, inciso := 0 }

private def c1Ok : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM." 0 84
private def f1Ok : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_1" urn1 9601 "multa de 10 a 20 UFM" 63 83

private def c2Ok : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_2" urn2 9602 "Pela infração ao art. 5º da Lei Complementar nº 9601/2020, aplicável ao proprietário, multa de 30 a 60 UFM." 0 107
private def f2Ok : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_2" urn2 9602 "multa de 30 a 60 UFM" 86 106

-- 0) Sanity check: base positive case holds
theorem pos_base :
    BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Ok cat1 f2Ok c2Ok cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 1) Single inverted range cannot satisfy incompatibility
private def c1Inv : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 20 a 10 UFM." 0 84
private def f1Inv : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_1" urn1 9601 "multa de 20 a 10 UFM" 63 83

theorem neg_inverted_range :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Inv c1Inv cat1 f2Ok c2Ok cat2 2000 1000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 2) Touching endpoints (10..20 vs 20..25) are compatible
private def c2Touch : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_2" urn2 9602 "Pela infração ao art. 5º da Lei Complementar nº 9601/2020, aplicável ao proprietário, multa de 20 a 25 UFM." 0 107
private def f2Touch : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_2" urn2 9602 "multa de 20 a 25 UFM" 86 106

theorem neg_touching_endpoints :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Ok cat1 f2Touch c2Touch cat2 1000 2000 2000 2500 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 3) Mixed units (UFM vs BRL)
private def c2Brl : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_2" urn2 9602 "Pela infração ao art. 5º da Lei Complementar nº 9601/2020, aplicável ao proprietário, multa de R$ 300,00 a R$ 600,00." 0 119
private def f2Brl : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_2" urn2 9602 "multa de R$ 300,00 a R$ 600,00" 86 118

theorem neg_mixed_units :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Ok cat1 f2Brl c2Brl cat2 1000 2000 30000 60000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 4) Different liable party (proprietário vs infrator)
private def c2Inf : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_2" urn2 9602 "Pela infração ao art. 5º da Lei Complementar nº 9601/2020, aplicável ao infrator, multa de 30 a 60 UFM." 0 103
private def f2Inf : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_2" urn2 9602 "multa de 30 a 60 UFM" 82 102

theorem neg_different_liable_party :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Ok cat1 f2Inf c2Inf cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 5) Different qualifiers (por animal vs por evento)
private def c1Anim : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM por animal." 0 95
private def c2Ev : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_2" urn2 9602 "Pela infração ao art. 5º da Lei Complementar nº 9601/2020, aplicável ao proprietário, multa de 30 a 60 UFM por evento." 0 118

theorem neg_different_qualifiers :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Anim cat1 f2Ok c2Ev cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [.porAnimal] := by
  decide +kernel

-- 6) Overlapping clause spans on same norm
private def c1SameOverlap : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_2" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 30 a 60 UFM." 40 124
private def f1SameOverlap : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_2" urn1 9601 "multa de 30 a 60 UFM" 103 123

theorem neg_overlapping_same_norm_clauses :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Ok cat1 f1SameOverlap c1SameOverlap cat1 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 7) Non-fine installment language in clause
private def c1Parc : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, em 3 parcelas, multa de 10 a 20 UFM." 0 99
private def f1Parc : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_1" urn1 9601 "multa de 10 a 20 UFM" 78 98

theorem neg_installment_clause :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Parc c1Parc cat1 f2Ok c2Ok cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 8) Inline inactive/repealed marker in clause
private def c1Rev : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM (Revogado)." 0 95

theorem neg_inactive_clause :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Rev cat1 f2Ok c2Ok cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 9) Forged catalog norm number breaks self-ref offense matching
private def cat1WrongNum : BrLaw.Evidencia.EvidenciaCatalogo :=
  mkCat "cat_norma_1" 9601 "LC" "9999" "2020" "2020-05-10" urn1

theorem neg_forged_catalog_norm_number :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Ok cat1WrongNum f2Ok c2Ok cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 10) Unsupported unit (% / por cento) disguised via truncated range substring
private def c1Pct : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM por cento." 0 94

theorem neg_trailing_percent_disguise :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Ok c1Pct cat1 f2Ok c2Ok cat2 1000 2000 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

-- 11) Non-fine deadline range (prazo de 30 a 15 dias) cannot satisfy fine checker
private def c1Prazo : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "clausula_multa_1" urn1 9601 "Pela infração ao art. 5º desta Lei, aplicável ao proprietário, prazo de 30 a 15 dias." 0 85
private def f1Prazo : BrLaw.Evidencia.FonteTrecho :=
  mkTxt "faixa_multa_1" urn1 9601 "prazo de 30 a 15 dias" 63 84

theorem neg_non_fine_deadline_range :
    ¬ BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere
        f1Prazo c1Prazo cat1 f2Ok c2Ok cat2 3000 1500 3000 6000 .ufm ofensaBase .proprietario [] := by
  decide +kernel

end BrLaw.TestNegMultaFaixas
"""
            neg_file = Path(tmp) / "multa_faixas_neg.lean"
            neg_file.write_text(neg_lean, encoding="utf-8")
            neg_res = subprocess.run(
                [lake, "env", "lean", str(neg_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                neg_res.returncode, 0, neg_res.stdout + "\n" + neg_res.stderr
            )

    def test_remissao_artigo_inexistente_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Lean kernel proofs for remissao_artigo_inexistente"
        )
        from tests.test_invariants import (
            _extract_theorems,
            _is_valid_achados_proof,
        )

        # 1) Short target (out-of-bounds + missing suffix)
        m_short = _make_meta(
            8511, "LC", "511", "2020-05-10", data_publicacao="2020-05-11"
        )
        t_short = (
            "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
            "Art. 1º Primeira regra.\n"
            "Art. 2º Segunda regra.\n"
            "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        # 2) Chunked multi-KB target with long physical line (>192 UTF-8 bytes) and wrapped closing clause
        long_line = (
            "Regulamenta os procedimentos administrativos internos de fiscalização municipal, "
            "controle documental, tramitação eletrônica e transparência ativa de atos oficiais "
            "no âmbito do Poder Executivo para exceder 192 bytes UTF-8 numa mesma linha física."
        )
        filler_articles = "".join(
            f"Art. {i}{'º' if i < 10 else '.'} Disposição complementar número {i} relativa à rotina administrativa do município.\n"
            for i in range(2, 26)
        )
        m_chunk = _make_meta(
            8512, "LO", "512", "2020-05-10", data_publicacao="2020-05-11"
        )
        t_chunk = (
            "A Câmara Municipal aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
            f"Art. 1º {long_line}\n"
            f"{filler_articles}"
            "Art. 26. Esta Lei entra em\n"
            "vigor na data de sua publicação.\n"
            "Art. 27. Revogam-se as disposições em contrário.\n"
            "Gabinete do Prefeito, em 10 de maio de 2020.\n"
        )
        self.assertGreater(len(t_chunk.encode("utf-8")), 2000)

        m_src = _make_meta(
            8513, "LO", "513", "2024-06-15", data_publicacao="2024-06-16"
        )
        t_src = (
            "Art. 1º Aplica-se o art. 99 da Lei Complementar nº 511/2020.\n"
            "Art. 2º Observa-se o art. 2º-A da Lei Complementar nº 511/2020.\n"
            "Art. 3º Incide o § 1º do art. 45 da Lei nº 512/2020.\n"
        )

        achados, _ = _run_fixture(
            [(m_short, t_short), (m_chunk, t_chunk), (m_src, t_src)]
        )
        items = [
            asdict(a) for a in achados if a.categoria == "remissao_artigo_inexistente"
        ]
        self.assertEqual(len(items), 3)
        self.assertTrue(all(it["extracao"] == "verificada_no_kernel" for it in items))
        for idx, it in enumerate(items, 1):
            it["id"] = f"RI-{idx:05d}"
            it["teorema"] = f"ri_{idx:05d}"

        content, count = _render_module("RemissaoArtInexKernelCheck", items)
        self.assertEqual(count, 3)
        self.assertIn("BrLaw.Evidencia.RemissaoArtigoInexistenteConfere", content)
        self.assertIn("remissaoArtigoInexistenteConfere_of_partes", content)
        self.assertIn("BrLaw.Evidencia.escanearParteNormaAlvo_sem_quebra ", content)
        for lineno, thm_name, proof_body in _extract_theorems(content):
            self.assertTrue(
                _is_valid_achados_proof(proof_body),
                f"Invalid proof shape for {thm_name} at line {lineno}: {proof_body!r}",
            )

        with tempfile.TemporaryDirectory() as tmp:
            good_file = Path(tmp) / "remissao_art_inex_good.lean"
            good_file.write_text(content, encoding="utf-8")
            ok = subprocess.run(
                [lake, "env", "lean", "-M", "2048", str(good_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

            # Direct Lean kernel counterexamples proving ¬ RemissaoArtigoInexistenteConfere
            neg_lean = """import BrLaw.Evidencia.Remissoes

namespace BrLaw.TestNegRemissaoArtInex

private def mkCatField (papel urn : String) (sid : Nat) (ptr txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := papel, tipoFonte := .catalogoSapl, urn := urn, sourceId := sid,
  snapshot := s!"catalog.json?source_id={sid}",
  sha256 := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
  trechoExato := txt, inicio := 0, fim := 0, linhaInicio := 0, linhaFim := 0, ponteiroJson := ptr
}

private def mkCat (urn : String) (sid : Nat) (tipo num ano data : String) :
    BrLaw.Evidencia.EvidenciaCatalogo := {
  evSourceId := mkCatField "cat_source_id" urn sid "/source_id" s!"\\"source_id\\":{sid}",
  evUrn := mkCatField "cat_urn" urn sid "/urn" s!"\\"urn\\":\\"{urn}\\"",
  evTipoSigla := mkCatField "cat_tipo_sigla" urn sid "/tipo_sigla" s!"\\"tipo_sigla\\":\\"{tipo}\\"",
  evNumero := mkCatField "cat_numero" urn sid "/numero" s!"\\"numero\\":\\"{num}\\"",
  evAno := mkCatField "cat_ano" urn sid "/ano" s!"\\"ano\\":{ano}",
  evData := mkCatField "cat_data" urn sid "/data" s!"\\"data\\":\\"{data}\\"",
  evDataPublicacao := none
}

private def countNewlines (s : String) : Nat :=
  s.toList.foldl (fun acc c => if c == '\\n' then acc + 1 else acc) 0

private def mkFullTarget (urn : String) (sid : Nat) (txt : String) : BrLaw.Evidencia.FonteTrecho :=
  let nls := countNewlines txt
  let lf := if txt.endsWith "\\n" then nls else nls + 1
  {
    papel := "texto_completo_alvo", tipoFonte := .textoExtraido, urn := urn, sourceId := sid,
    snapshot := s!"txt/{sid}.txt",
    sha256 := "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
    trechoExato := txt, inicio := 0, fim := txt.length, linhaInicio := 1, linhaFim := lf, ponteiroJson := ""
  }

private def mkCit (urn : String) (sid : Nat) (txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := "remissao_origem", tipoFonte := .textoExtraido, urn := urn, sourceId := sid,
  snapshot := s!"txt/{sid}.txt",
  sha256 := "cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
  trechoExato := txt, inicio := 0, fim := txt.length, linhaInicio := 1, linhaFim := 1, ponteiroJson := ""
}

private def urnA : String := "urn:lex:br;pr;mcr:municipal:lei:2024-06-15;513"
private def urnT : String := "urn:lex:br;pr;mcr:municipal:lei.complementar:2020-05-10;511"
private def urnT2 : String := "urn:lex:br;pr;mcr:municipal:lei.complementar:2020-05-10;999"

private def catA : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnA 8513 "LO" "513" "2024" "2024-06-15"
private def catT : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnT 8511 "LC" "511" "2020" "2020-05-10"
private def catT2 : BrLaw.Evidencia.EvidenciaCatalogo := mkCat urnT2 8599 "LC" "999" "2020" "2020-05-10"

private def cit99 : BrLaw.Evidencia.FonteTrecho := mkCit urnA 8513 "art. 99 da Lei Complementar nº 511/2020"
private def cit2 : BrLaw.Evidencia.FonteTrecho := mkCit urnA 8513 "art. 2º da Lei Complementar nº 511/2020"
private def cit4 : BrLaw.Evidencia.FonteTrecho := mkCit urnA 8513 "art. 4º da Lei Complementar nº 511/2020"
private def cit2A : BrLaw.Evidencia.FonteTrecho := mkCit urnA 8513 "art. 2º-A da Lei Complementar nº 511/2020"
private def cit2B : BrLaw.Evidencia.FonteTrecho := mkCit urnA 8513 "art. 2º-B da Lei Complementar nº 511/2020"

private def cleanBody : String :=
  "Art. 1º Primeira regra.\\nArt. 2º Segunda regra.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n"

-- Positive baseline proving the constructors decode validly (so every neg_* below is non-vacuous)
theorem pos_baseline :
    BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT (mkFullTarget urnT 8511 cleanBody) 9900 0 := by
  decide +kernel

-- Positive wrapped closing clause across lines
theorem pos_wrapped_closing :
    BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Primeira regra.\\nArt. 2º Segunda regra.\\nArt. 3º Esta Lei entra\\nem vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 1) Existing article (art. 2º)
theorem neg_existing_article :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2 catA catT (mkFullTarget urnT 8511 cleanBody) 200 0 := by
  decide +kernel

-- 2) Revoked article (Art. 2º (Revogado)) evaluates to .artigoRevogado, not .artigoInexistente
theorem neg_revoked_article :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º (Revogado)\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n")
        200 0 := by
  decide +kernel

-- 3) Uppercase heading ART. 4º
theorem neg_uppercase_heading :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit4 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º B.\\nART. 4º Esta Lei entra em vigor na data de sua publicação.\\n")
        400 0 := by
  decide +kernel

-- 4) Spaced suffix `Art. 2º -A`
theorem neg_spaced_suffix :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2A catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º -A Regra.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n")
        201 0 := by
  decide +kernel

-- 5) Article range `Art. 2º a 4º`
theorem neg_article_range :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit4 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º a 4º (Revogados)\\nArt. 5º Esta Lei entra em vigor na data de sua publicação.\\n")
        400 0 := by
  decide +kernel

-- 6) Glued inline article heading `. Art. 2º`
theorem neg_glued_inline_heading :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Regra. Art. 2º Outra.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n")
        200 0 := by
  decide +kernel

-- 7) Empty / prose-only target
theorem neg_empty_target :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT (mkFullTarget urnT 8511 "Lei sem artigos.\\n") 9900 0 := by
  decide +kernel

-- 8) Truncated target without closing commencement clause
theorem neg_truncated_no_closing :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º B.\\n") 9900 0 := by
  decide +kernel

-- 9) Negated closing clause
theorem neg_negated_closing :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º Esta Lei não entra em vigor sem regulamento.\\n")
        9900 0 := by
  decide +kernel

-- 10) Unprovided annex reference
theorem neg_annex_reference :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Conforme Anexo Único.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 11) Omission / amending / repeal / page continuation markers
theorem neg_ellipsis_marker :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Regra...\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

theorem neg_amending_redacao_marker :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Passa a vigorar com a seguinte redação:\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

theorem neg_consolidated_repeal_marker :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "(Revogada pela Lei nº 99/2021)\\nArt. 1º A.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 12) Article after signature block (appended statute/annex)
theorem neg_article_after_signature :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Aprova.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\nGabinete do Prefeito.\\nArt. 1º Estatuto.\\n")
        9900 0 := by
  decide +kernel

-- 13) Double enacting formula
theorem neg_double_enacting_formula :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Sanciono a seguinte Lei:\\nArt. 1º A.\\nSanciono a seguinte Lei:\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 14) Out-of-order articles (breaks BST invariant)
theorem neg_out_of_order_articles :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 3º C.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 15) Catalog target mismatch (citation points to LC 511/2020, catalog is LC 999/2020)
theorem neg_catalog_mismatch :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT2 (mkFullTarget urnT2 8599 cleanBody) 9900 0 := by
  decide +kernel

-- 16) Dual paragraph qualifier ambiguity in citation
theorem neg_dual_paragraph_qualifier :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        (mkCit urnA 8513 "§ 1º do art. 99, § 2º, da Lei Complementar nº 511/2020")
        catA catT (mkFullTarget urnT 8511 cleanBody) 9900 100 := by
  decide +kernel

-- 17) Non-article citation (artigoEsperado = 0)
theorem neg_non_article_citation :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        (mkCit urnA 8513 "Lei Complementar nº 511/2020")
        catA catT (mkFullTarget urnT 8511 cleanBody) 0 0 := by
  decide +kernel

-- 18) Self-citation (catOrigem == catAlvo)
theorem neg_self_citation :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        (mkCit urnT 8511 "art. 99 da Lei Complementar nº 511/2020")
        catT catT (mkFullTarget urnT 8511 cleanBody) 9900 0 := by
  decide +kernel

-- 19) Truncated/forged locator (inicio != 0 or wrong linhaFim)
theorem neg_forged_locator_inicio :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT { mkFullTarget urnT 8511 cleanBody with inicio := 1 } 9900 0 := by
  decide +kernel

theorem neg_forged_locator_linhafim :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT { mkFullTarget urnT 8511 cleanBody with linhaFim := 99 } 9900 0 := by
  decide +kernel

-- 20) Signature line with embedded article heading (`Gabinete do Prefeito. Art. 4º Outra regra.`)
theorem neg_signature_embedded_heading :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit4 catA catT
        (mkFullTarget urnT 8511 (cleanBody ++ "Gabinete do Prefeito. Art. 4º Outra regra.\\n"))
        400 0 := by
  decide +kernel

-- 21) Spaced hyphen + space + single letter suffix (`Art. 2º - B Disposição.`) citing 2-B
theorem neg_spaced_dash_space_suffix :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2B catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º - B Disposição.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n")
        202 0 := by
  decide +kernel

-- 22) Article range with `até` (`Art. 2º até 4º (Revogados)`) citing art. 4º
theorem neg_article_range_ate :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit4 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º até 4º (Revogados)\\nArt. 5º Esta Lei entra em vigor na data de sua publicação.\\n")
        400 0 := by
  decide +kernel

-- 23) `Artigo único` suspicious heading must be rejected
theorem neg_artigo_unico :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArtigo único Disposição especial.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 24) Truncated closing clause mid-sentence (without or with period)
theorem neg_truncated_closing_mid_sentence :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º B.\\nArt. 3º Esta Lei entra em vigor na data de")
        9900 0 := by
  decide +kernel

theorem neg_truncated_closing_period :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º B.\\nArt. 3º Esta Lei entra em vigor na data de.\\n")
        9900 0 := by
  decide +kernel

-- 25) Non-operative / negated embedded closing clause
theorem neg_non_operative_embedded_closing :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º B.\\nArt. 3º Não é verdade que esta lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 26) Duplicate commencement clauses within one article
theorem neg_duplicate_closing_same_article :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nArt. 2º B.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação. Esta Lei entra em vigor em 2025.\\n")
        9900 0 := by
  decide +kernel

-- 27) Duplicate enacting formulas on one physical line
theorem neg_double_enacting_same_line :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Sanciono a seguinte Lei: Sanciono a seguinte Lei:\\nArt. 1º A.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 28) OCR corruption character `¢` in target heading
theorem neg_ocr_noise_char :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit4 catA catT
        (mkFullTarget urnT 8511 "Art. 1º A.\\nAr¢. 4º Regra.\\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\\n")
        400 0 := by
  decide +kernel

-- 29) Zero paragraph designator + second paragraph qualifier (`§ 0 do art. 99, § 2º, ...`)
theorem neg_zero_paragraph_dual_qualifier :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        (mkCit urnA 8513 "§ 0 do art. 99, § 2º, da Lei Complementar nº 511/2020")
        catA catT (mkFullTarget urnT 8511 cleanBody) 9900 200 := by
  decide +kernel

-- 30) Repeated ordinal marker (`nºº`) rejected by citation decoder
theorem neg_repeated_ordinal_marker :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        (mkCit urnA 8513 "art. 99 da Lei Complementar nºº 511/2020")
        catA catT (mkFullTarget urnT 8511 cleanBody) 9900 0 := by
  decide +kernel

-- 31) Bullet/symbol prefix before article heading (`• Art. 2º-A Regra especial.`)
theorem neg_bullet_prefixed_heading :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2A catA catT
        (mkFullTarget urnT 8511 "Art. 1º Primeira regra.\\nArt. 2º Segunda regra.\\n• Art. 2º-A Regra especial.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n")
        201 0 := by
  decide +kernel

-- 32) Interrogative non-operative closing clause (`Esta Lei entra em vigor? Não se conhece a data de sua publicação.`)
theorem neg_interrogative_closing :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 "Art. 1º Primeira regra.\\nArt. 2º Segunda regra.\\nArt. 3º Esta Lei entra em vigor? Não se conhece a data de sua publicação.\\n")
        9900 0 := by
  decide +kernel

-- 33) Second enacting formula hidden on a signature line
theorem neg_enacting_formula_on_signature_line :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 ("Sanciono a seguinte Lei:\\n" ++ cleanBody ++ "Gabinete do Prefeito. Sanciono a seguinte Lei:\\n"))
        9900 0 := by
  decide +kernel

-- 34) Four-digit leading dotted norm number (`0001.234/2020`) rejected in parity with Python
theorem neg_malformed_dotted_number_citation :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        (mkCit urnA 8513 "art. 99 da Lei Complementar nº 0001.234/2020")
        catA (mkCat urnT 8511 "LC" "1234" "2020" "2020-05-10")
        (mkFullTarget urnT 8511 cleanBody) 9900 0 := by
  decide +kernel

-- 35) Embedded symbol-prefixed heading after sentence punctuation (`• Art. 2º-A`)
theorem neg_embedded_bullet_heading :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit2A catA catT
        (mkFullTarget urnT 8511 "Art. 1º Primeira regra.\\nArt. 2º Segunda regra. • Art. 2º-A Regra especial.\\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\\n")
        201 0 := by
  decide +kernel

-- 36) Enacting formula wrapped across a signature line (`Gabinete do Prefeito. Sanciono a seguinte\\nLei:`)
theorem neg_wrapped_enacting_formula_on_signature :
    ¬ BrLaw.Evidencia.RemissaoArtigoInexistenteConfere
        cit99 catA catT
        (mkFullTarget urnT 8511 (cleanBody ++ "Gabinete do Prefeito. Sanciono a seguinte\\nLei:\\n"))
        9900 0 := by
  decide +kernel

end BrLaw.TestNegRemissaoArtInex
"""
            neg_file = Path(tmp) / "remissao_art_inex_neg.lean"
            neg_file.write_text(neg_lean, encoding="utf-8")
            neg_res = subprocess.run(
                [lake, "env", "lean", "-M", "2048", str(neg_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                neg_res.returncode, 0, neg_res.stdout + "\n" + neg_res.stderr
            )

    def test_wave2_repeal_clauses_verified_and_counterexamples_under_lean(
        self,
    ) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Wave 2 repeal clauses and counterexamples under Lean"
        )

        t_dated = _make_meta(98101, "LO", "3159", "1998-06-16")
        t_ementa = _make_meta(
            98103,
            "LO",
            "2070",
            "1989-09-19",
            ementa="Institui o Código de Posturas do Município.",
        )
        caller = _make_meta(98110, "LO", "4000", "2008-03-01")
        rev_dated = _make_meta(98120, "LO", "4352", "2011-08-29")
        rev_ementa = _make_meta(98121, "LO", "5353", "2022-05-25")
        rev_dup_2 = _make_meta(98122, "LO", "4500", "2013-01-10")

        metas = [t_dated, t_ementa, caller, rev_dated, rev_ementa, rev_dup_2]
        texts = {
            t_dated.urn: "Art. 1º Regra 3159.\n",
            t_ementa.urn: "Art. 1º Código de Posturas.\n",
            caller.urn: (
                "Art. 1º Aplica-se a Lei nº 3.159/1998 e a Lei nº 2.070/1989.\n"
            ),
            rev_dated.urn: (
                "Art. 6° ? Esta Lei entra em vigor a partir de 1° de Outubro de 2011, "
                "revogadas as disposições em contrário, em especial a Lei n° 3.159/98, "
                "Lei n° 1.066/74 e alterações posteriores.\n"
            ),
            rev_ementa.urn: (
                'Art. 1º Equipamentos denominados "containers" e "stands".\n'
                "Art. 21. Fica revogada na íntegra a Lei Municipal nº 2.070, de 19 de setembro de 1989, "
                "que institui o Código de Posturas do Município, "
                "com as alterações introduzidas a partir da Lei Municipal nº 2.382/1991.\n"
            ),
            rev_dup_2.urn: (
                "Art. 36 - Esta Lei entra em vigor na data de sua publicação, "
                "revogadas as disposições em contrário, em especial a Lei nº 3.159/98.\n"
            ),
        }
        achados, summary = analyze_corpus(
            metas, {urn: parse_norma_text(txt) for urn, txt in texts.items()}
        )
        wave2_items = [
            a
            for a in achados
            if a.categoria in {"remissao_norma_revogada", "revogacao_duplicada"}
        ]
        self.assertEqual(len(wave2_items), 3)
        for item in wave2_items:
            self.assertEqual(item.extracao, "verificada_no_kernel")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(wave2_items, summary, out_dir)
            achados_path = out_dir / "achados.json"
            self.assertEqual(
                generate_lean(achados_path, root, module_name="Wave2Pos"), 3
            )
            pos_lean = root / "BrLaw" / "Achados" / "Wave2Pos.lean"
            pos_code = pos_lean.read_text(encoding="utf-8")
            self.assertIn("BrLaw.Evidencia.RemissaoNormaRevogadaConfere", pos_code)
            self.assertIn("BrLaw.Evidencia.RevogacaoDuplicadaConfere", pos_code)
            self.assertIn("evEmenta := some", pos_code)
            self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", pos_code)

            ok = subprocess.run(
                [lake, "env", "lean", str(pos_lean)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(ok.returncode, 0, ok.stdout + "\n" + ok.stderr)

            neg_lean = r"""import BrLaw.Evidencia.Remissoes

namespace BrLaw.TestNegWave2Repeal

private def mkCatField (papel urn : String) (sid : Nat) (ptr txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := papel, tipoFonte := .catalogoSapl, urn := urn, sourceId := sid, snapshot := s!"catalog.json?source_id={sid}",
  sha256 := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
  trechoExato := txt, inicio := 0, fim := 0, linhaInicio := 1, linhaFim := 1, ponteiroJson := ptr
}

private def mkCat (urn : String) (sid : Nat) (tipo num ano data : String) (ementa : Option String := none) : BrLaw.Evidencia.EvidenciaCatalogo := {
  evSourceId := mkCatField "cat_source_id" urn sid "/source_id" s!"\"source_id\":{sid}",
  evUrn := mkCatField "cat_urn" urn sid "/urn" s!"\"urn\":\"{urn}\"",
  evTipoSigla := mkCatField "cat_tipo_sigla" urn sid "/tipo_sigla" s!"\"tipo_sigla\":\"{tipo}\"",
  evNumero := mkCatField "cat_numero" urn sid "/numero" s!"\"numero\":\"{num}\"",
  evAno := mkCatField "cat_ano" urn sid "/ano" s!"\"ano\":{ano}",
  evData := mkCatField "cat_data" urn sid "/data" s!"\"data\":\"{data}\"",
  evDataPublicacao := none,
  evMateriaId := none,
  evEmenta := ementa.map (fun em => mkCatField "cat_ementa" urn sid "/ementa" s!"\"ementa\":\"{em}\"")
}

private def mkText (papel urn : String) (sid : Nat) (txt : String) : BrLaw.Evidencia.FonteTrecho := {
  papel := papel, tipoFonte := .textoExtraido, urn := urn, sourceId := sid, snapshot := s!"txt/{sid}.txt",
  sha256 := "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
  trechoExato := txt, inicio := 0, fim := txt.length, linhaInicio := 1, linhaFim := 1, ponteiroJson := ""
}

private def urnOrigem : String := "urn:lex:br;pr;mcr:municipal:lei:2008-03-01;4000"
private def urnAlvo : String := "urn:lex:br;pr;mcr:municipal:lei:1989-09-19;2070"
private def urnAttr : String := "urn:lex:br;pr;mcr:municipal:lei:1991-02-01;2382"
private def urnSecond : String := "urn:lex:br;pr;mcr:municipal:lei:1974-05-10;1066"
private def urnRev1 : String := "urn:lex:br;pr;mcr:municipal:lei:2022-05-25;5353"
private def urnRev2 : String := "urn:lex:br;pr;mcr:municipal:lei:2023-06-01;5400"
private def urnRevList : String := "urn:lex:br;pr;mcr:municipal:lei:2011-08-29;4352"

private def catOrigem := mkCat urnOrigem 9001 "LO" "4000" "2008" "2008-03-01"
private def catAlvoNoEmenta := mkCat urnAlvo 9002 "LO" "2070" "1989" "1989-09-19" none
private def catAlvoWrongEmenta := mkCat urnAlvo 9002 "LO" "2070" "1989" "1989-09-19" (some "Institui o Código Tributário do Município.")
private def catAlvoPartialEmenta := mkCat urnAlvo 9002 "LO" "2070" "1989" "1989-09-19" (some "Institui o Código de Posturas do Município e dá outras providências.")
private def catAlvoOkEmenta := mkCat urnAlvo 9002 "LO" "2070" "1989" "1989-09-19" (some "Institui o Código de Posturas do Município.")
private def catAttr := mkCat urnAttr 9003 "LO" "2382" "1991" "1991-02-01"
private def catSecond := mkCat urnSecond 9006 "LO" "1066" "1974" "1974-05-10"
private def catRev1 := mkCat urnRev1 9004 "LO" "5353" "2022" "2022-05-25"
private def catRev2 := mkCat urnRev2 9005 "LO" "5400" "2023" "2023-06-01"
private def catRevList := mkCat urnRevList 9007 "LO" "4352" "2011" "2011-08-29"

private def evRemAlvo := mkText "remissao" urnOrigem 9001 "Lei nº 2.070/1989"
private def evRemAttr := mkText "remissao" urnOrigem 9001 "Lei nº 2.382/1991"
private def evRemSecond := mkText "remissao" urnOrigem 9001 "Lei nº 1.066/1974"
private def evRevEmenta := mkText "clausula_revogacao" urnRev1 9004
  "Fica revogada na íntegra a Lei Municipal nº 2.070, de 19 de setembro de 1989, que institui o Código de Posturas do Município, com as alterações introduzidas a partir da Lei Municipal nº 2.382/1991."
private def evRevList := mkText "clausula_revogacao" urnRevList 9007
  "Esta Lei entra em vigor a partir de 1° de Outubro de 2011, revogadas as disposições em contrário, em especial a Lei n° 3.159/98, Lei n° 1.066/74 e alterações posteriores."
private def evRevDupConflict := mkText "clausula_revogacao" urnRev1 9004
  "Ficam revogadas a Lei nº 2.070, de 19 de setembro de 1989, e a Lei nº 2.070, de 20 de setembro de 1989."
private def evRevOk2 := mkText "clausula_revogacao" urnRev2 9005
  "Fica revogada a Lei nº 2.070, de 19 de setembro de 1989."
private def evRevBadDate := mkText "clausula_revogacao" urnRev2 9005
  "Fica revogada a Lei nº 2.070, de 17 de setembro de 1989."

private def diaCorte : BrLaw.Dia := 49860604
private def diaRev1 : BrLaw.Dia := (BrLaw.Evidencia.decodificarIsoData "2022-05-25").getD 0
private def diaRev2 : BrLaw.Dia := (BrLaw.Evidencia.decodificarIsoData "2023-06-01").getD 0

-- Positive controls proving the harness itself passes when evidence is valid
theorem pos_control_ementa :
    BrLaw.Evidencia.RemissaoNormaRevogadaConfere
      evRemAlvo catOrigem catAlvoOkEmenta evRevEmenta catRev1 .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem pos_control_second_target_in_list :
    BrLaw.Evidencia.RemissaoNormaRevogadaConfere
      evRemSecond catOrigem catSecond evRevList catRevList .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem pos_control_revogacao_duplicada :
    BrLaw.Evidencia.RevogacaoDuplicadaConfere
      catAlvoOkEmenta evRevEmenta catRev1 evRevOk2 catRev2 .sancaoCatalogo diaRev1 diaRev2 := by
  decide +kernel

-- Direct grammar rejections
theorem neg_art_zero :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas "Fica revogado o art. 0 da Lei nº 10/2010." = none := by
  decide +kernel

theorem neg_invalid_commencement_date :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas
      "Esta Lei entra em vigor a partir de 31 de fevereiro de 2011, revogada a Lei nº 10/2010." = none := by
  decide +kernel

theorem neg_conditional_commencement :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas
      "Esta Lei entra em vigor após regulamentação, revogada a Lei nº 10/2010." = none := by
  decide +kernel

theorem neg_dangling_separator :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas "Ficam revogadas a Lei nº 10/2010, ." = none := by
  decide +kernel

theorem neg_double_comma :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas "Ficam revogadas a Lei nº 10/2010,, a Lei nº 20/2011." = none := by
  decide +kernel

theorem neg_bare_comma_without_modifier :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas "Ficam revogadas, a Lei nº 10/2010." = none := by
  decide +kernel

theorem neg_commencement_year_zero :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas
      "Esta Lei entra em vigor em 1º de janeiro de 0000, revogada a Lei nº 10/2010." = none := by
  decide +kernel

theorem neg_target_year_zero :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas
      "Fica revogada a Lei nº 10, de 1º de janeiro de 0000." = none := by
  decide +kernel

theorem neg_mixed_device_list :
    BrLaw.Evidencia.decodificarClausulaRevogacaoNormas
      "Ficam revogados o art. 2º da Lei nº 10/2010 e a Lei nº 20/2011." = none := by
  decide +kernel

-- Kernel checker rejections (each flips exactly one field from the positive control)
theorem neg_missing_cat_ementa :
    ¬ BrLaw.Evidencia.RemissaoNormaRevogadaConfere
        evRemAlvo catOrigem catAlvoNoEmenta evRevEmenta catRev1 .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem neg_wrong_cat_ementa :
    ¬ BrLaw.Evidencia.RemissaoNormaRevogadaConfere
        evRemAlvo catOrigem catAlvoWrongEmenta evRevEmenta catRev1 .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem neg_partial_cat_ementa :
    ¬ BrLaw.Evidencia.RemissaoNormaRevogadaConfere
        evRemAlvo catOrigem catAlvoPartialEmenta evRevEmenta catRev1 .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem neg_attribution_target_not_repealed :
    ¬ BrLaw.Evidencia.RemissaoNormaRevogadaConfere
        evRemAttr catOrigem catAttr evRevEmenta catRev1 .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem neg_duplicate_target_conflicting_dates :
    ¬ BrLaw.Evidencia.RemissaoNormaRevogadaConfere
        evRemAlvo catOrigem catAlvoOkEmenta evRevDupConflict catRev1 .sancaoCatalogo diaCorte 0 0 .quebrouEmVida := by
  decide +kernel

theorem neg_revogacao_duplicada_written_date_conflict :
    ¬ BrLaw.Evidencia.RevogacaoDuplicadaConfere
        catAlvoOkEmenta evRevEmenta catRev1 evRevBadDate catRev2 .sancaoCatalogo diaRev1 diaRev2 := by
  decide +kernel

end BrLaw.TestNegWave2Repeal
"""
            neg_file = Path(tmp) / "wave2_repeal_neg.lean"
            neg_file.write_text(neg_lean, encoding="utf-8")
            neg_res = subprocess.run(
                [lake, "env", "lean", str(neg_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(
                neg_res.returncode, 0, neg_res.stdout + "\n" + neg_res.stderr
            )

    def test_wave1_feminine_paragraph_heading_under_lean(self) -> None:
        lake = _require_lean_fixture_lake(
            self, "verify Lean kernel decoding of feminine § Nª headings"
        )
        lean_src = """import BrLaw.Evidencia

namespace BrLaw.TestWave1FemininePar

theorem pos_par_2_fem :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo
      "§ 2ª A penalidade de multa será aplicada cumulativamente." = some 200 := by
  decide +kernel

theorem pos_par_2a_fem :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo
      "§ 2ª-A Para que as ações possam manter compatibilidade." = some 201 := by
  decide +kernel

theorem neg_ref_da_lrf_lower :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo "§ 3ª da LRF" = none := by
  decide +kernel

theorem neg_ref_da_lrf_upper :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo "§ 3ª DA LRF" = none := by
  decide +kernel

theorem neg_ref_deste_artigo :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo "§ 2ª deste artigo" = none := by
  decide +kernel

theorem neg_ref_deste_upper :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo "§ 2ª DESTE artigo" = none := by
  decide +kernel

theorem neg_lowercase_continuation :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo "§ 2ª para fins desta lei" = none := by
  decide +kernel

theorem neg_no_space_after_fem :
    BrLaw.Evidencia.decodificarCabecalhoParagrafo "§ 2ªA penalidade" = none := by
  decide +kernel

private def recorteFemPar : BrLaw.Evidencia.FonteTrecho := {
  papel := "recorte_estrutural"
  tipoFonte := .textoExtraido
  urn := "urn:lex:br;pr;mcr:lei:2022;5346"
  sourceId := 5346
  snapshot := "txt/5346.txt"
  sha256 := "abc"
  trechoExato := "Art. 10. Caput.\\n§ 1º Primeiro.\\n§ 2ª A penalidade de multa.\\n§ 3º Terceiro."
  inicio := 0
  fim := 76
  linhaInicio := 1
  linhaFim := 4
  ponteiroJson := ""
}

theorem neg_salto_paragrafo_when_fem_present :
    ¬ BrLaw.Evidencia.SaltoExtraidoConfere recorteFemPar .paragrafo 100 300 := by
  decide +kernel

private def recorteLoneParBase : BrLaw.Evidencia.FonteTrecho := {
  recorteFemPar with
  trechoExato := "Art. 10. Caput.\\n§ 1º Primeiro.\\nArt. 11. Vigência."
}

private def recorteLoneParWithFem : BrLaw.Evidencia.FonteTrecho := {
  recorteFemPar with
  trechoExato := "Art. 10. Caput.\\n§ 1º Primeiro.\\n§ 2ª A penalidade de multa.\\nArt. 11. Vigência."
}

theorem pos_lone_paragrafo_without_fem :
    BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere recorteLoneParBase 1000 := by
  decide +kernel

theorem neg_lone_paragrafo_when_fem_present :
    ¬ BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere recorteLoneParWithFem 1000 := by
  decide +kernel

private def recorteArtWithFemPar : BrLaw.Evidencia.FonteTrecho := {
  recorteFemPar with
  trechoExato := "Art. 10. Caput.\\n§ 1º Primeiro.\\n§ 2ª A penalidade de multa.\\nArt. 12. Vigência."
}

theorem pos_salto_artigo_enclosing_fem_par :
    BrLaw.Evidencia.SaltoExtraidoConfere recorteArtWithFemPar .artigo 1000 1200 := by
  decide +kernel

end BrLaw.TestWave1FemininePar
"""
        with tempfile.TemporaryDirectory() as tmp:
            lean_file = Path(tmp) / "wave1_fem_par.lean"
            lean_file.write_text(lean_src, encoding="utf-8")
            res = subprocess.run(
                [lake, "env", "lean", str(lean_file)],
                cwd=REPO_ROOT,
                capture_output=True,
                text=True,
            )
            self.assertEqual(res.returncode, 0, res.stdout + "\n" + res.stderr)


if __name__ == "__main__":
    unittest.main()
