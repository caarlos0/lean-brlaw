"""Unit tests for opt-in heuristic AI-drafting triage on enacted norm texts."""

from __future__ import annotations

import contextlib
import hashlib
import io
import json
import os
import re
import shutil
import subprocess
import tempfile
import unittest
import urllib.error
from pathlib import Path
from unittest import mock

from scripts import screen_ai_drafting as sad
from scripts.city_config import load_city
from scripts.extract_text import (
    decode_published_norma_text,
    published_norma_text_sha256,
)
from scripts.sources.sapl import NormaMeta

REPO_ROOT = Path(__file__).resolve().parent.parent


class _FakeHTTPResponse:
    def __init__(
        self, body: bytes, headers: dict[str, str] | None = None, status: int = 200
    ):
        self._buf = io.BytesIO(body)
        self.headers = headers or {}
        self.status = status

    def read(self, n: int = -1) -> bytes:
        return self._buf.read(n)

    def __enter__(self) -> _FakeHTTPResponse:
        return self

    def __exit__(self, *args: object) -> None:
        self._buf.close()


def _sample_typesafe_response(
    *,
    ai_drafted: float = 0.82,
    ai_likelihood: float = 3.2,
    llm_prose_style: float = 0.78,
    federal_or_model_template: float = 0.15,
    ocr_artifacts: float = 0.04,
    input_tokens: int = 620,
    output_tokens: int = 40,
) -> dict:
    return {
        "model": sad.DEFAULT_MODEL,
        "answers": {
            "ai_drafted": {"type": "noul", "noul": ai_drafted},
            "ai_likelihood": {
                "type": "score",
                "score": ai_likelihood,
                "confidence": 0.91,
                "probabilities": {"0": 0.01, "1": 0.04, "2": 0.1, "3": 0.55, "4": 0.3},
            },
            "llm_prose_style": {"type": "noul", "noul": llm_prose_style},
            "federal_or_model_template": {
                "type": "noul",
                "noul": federal_or_model_template,
            },
            "ocr_artifacts": {"type": "noul", "noul": ocr_artifacts},
        },
        "usage": {
            "input_tokens": input_tokens,
            "output_tokens": output_tokens,
        },
    }


def _make_norma(
    source_id: int,
    *,
    ano: int = 2025,
    tipo_sigla: str = "LO",
    tipo_descricao: str = "Lei Ordinária",
    numero: str = "5707",
    materia_id: int | None = None,
) -> NormaMeta:
    return NormaMeta(
        urn=f"urn:lex:br;parana;marechal.candido.rondon:municipal:lei:{ano}-03-12;{numero}",
        source_id=source_id,
        tipo_id=1,
        tipo_sigla=tipo_sigla,
        tipo_descricao=tipo_descricao,
        numero=numero,
        ano=ano,
        data=f"{ano}-03-12",
        data_publicacao=None,
        ementa=f"Dispõe sobre norma {numero}/{ano}.",
        url_norma=f"https://sapl.example.org/norma/{source_id}",
        url_pdf=f"https://sapl.example.org/media/{source_id}.pdf",
        materia_id=materia_id,
    )


class TestYearsAndCatalogSelection(unittest.TestCase):
    def test_parse_years_spec(self) -> None:
        self.assertEqual(sad.parse_years_spec("2023-2026"), [2023, 2024, 2025, 2026])
        self.assertEqual(sad.parse_years_spec("2025"), [2025])
        self.assertEqual(sad.parse_years_spec("2020, 2023-2024"), [2020, 2023, 2024])
        with self.assertRaises(ValueError):
            sad.parse_years_spec("2026-2023")
        with self.assertRaises(ValueError):
            sad.parse_years_spec(" , ")

    def test_collect_normas_selects_all_types_without_materia_id_or_network(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            catalog_path = Path(tmp) / "catalog.json"
            catalog_rows = [
                {
                    "urn": "urn:lex:br;parana;mcr:municipal:decreto:2025-02-01;40",
                    "source_id": 2002,
                    "tipo_id": 3,
                    "tipo_sigla": "DEC",
                    "tipo_descricao": "Decreto",
                    "numero": "40",
                    "ano": 2025,
                    "data": "2025-02-01",
                    "data_publicacao": None,
                    "ementa": "Decreto sem materia_id.",
                    "url_norma": "https://sapl.example.org/norma/2002",
                    "url_pdf": "https://sapl.example.org/media/2002.pdf",
                    "materia_id": None,
                },
                {
                    "urn": "urn:lex:br;parana;mcr:municipal:lei.complementar:2024-05-01;160",
                    "source_id": 2001,
                    "tipo_id": 2,
                    "tipo_sigla": "LC",
                    "tipo_descricao": "Lei Complementar",
                    "numero": "160",
                    "ano": 2024,
                    "data": "2024-05-01",
                    "data_publicacao": None,
                    "ementa": "Lei Complementar sem materia_id.",
                    "url_norma": "https://sapl.example.org/norma/2001",
                    "url_pdf": "https://sapl.example.org/media/2001.pdf",
                    "materia_id": None,
                },
                {
                    "urn": "urn:lex:br;parana;mcr:municipal:lei:2025-03-01;5700",
                    "source_id": 2003,
                    "tipo_id": 1,
                    "tipo_sigla": "LO",
                    "tipo_descricao": "Lei Ordinária",
                    "numero": "5700",
                    "ano": 2025,
                    "data": "2025-03-01",
                    "data_publicacao": None,
                    "ementa": "Lei Ordinária com materia_id.",
                    "url_norma": "https://sapl.example.org/norma/2003",
                    "url_pdf": "https://sapl.example.org/media/2003.pdf",
                    "materia_id": 999,
                },
                {
                    "urn": "urn:lex:br;parana;mcr:municipal:lei:2025-03-01;5700",
                    "source_id": 2003,
                    "tipo_id": 1,
                    "tipo_sigla": "LO",
                    "tipo_descricao": "Lei Ordinária",
                    "numero": "5700",
                    "ano": 2025,
                    "data": "2025-03-01",
                    "data_publicacao": None,
                    "ementa": "Duplicata ignorada.",
                    "url_norma": "https://sapl.example.org/norma/2003",
                    "url_pdf": "https://sapl.example.org/media/2003.pdf",
                    "materia_id": 999,
                },
                {
                    "urn": "urn:lex:br;parana;mcr:municipal:lei:2020-01-01;5000",
                    "source_id": 1999,
                    "tipo_id": 1,
                    "tipo_sigla": "LO",
                    "tipo_descricao": "Lei Ordinária",
                    "numero": "5000",
                    "ano": 2020,
                    "data": "2020-01-01",
                    "data_publicacao": None,
                    "ementa": "Fora do intervalo.",
                    "url_norma": "https://sapl.example.org/norma/1999",
                    "url_pdf": None,
                    "materia_id": None,
                },
            ]
            catalog_path.write_text(json.dumps(catalog_rows), encoding="utf-8")

            with mock.patch(
                "urllib.request.urlopen",
                side_effect=AssertionError(
                    "collect_normas_for_years must not call network"
                ),
            ):
                selected = sad.collect_normas_for_years(
                    [2024, 2025], catalog_path=catalog_path
                )
            self.assertEqual(
                [(n.ano, n.source_id, n.tipo_sigla) for n in selected],
                [(2024, 2001, "LC"), (2025, 2002, "DEC"), (2025, 2003, "LO")],
            )
            limited = sad.collect_normas_for_years(
                [2024, 2025], catalog_path=catalog_path, limit=2
            )
            self.assertEqual([n.source_id for n in limited], [2001, 2002])
            self.assertEqual(
                sad.collect_normas_for_years(
                    [2024, 2025], catalog_path=catalog_path, limit=0
                ),
                [],
            )


class TestSkippingCacheApiAndDryRun(unittest.TestCase):
    def test_cache_key_depends_on_target_sha256_model_and_prompt_version(self) -> None:
        sha_a = published_norma_text_sha256("texto a")
        sha_b = published_norma_text_sha256("texto b")
        k1 = sad.compute_cache_key(sha_a, "jev-1.14.0", "v3", target="norma_text")
        k2 = sad.compute_cache_key(sha_a, "jev-1.14.0", "v3", target="norma_text")
        k3 = sad.compute_cache_key(sha_b, "jev-1.14.0", "v3", target="norma_text")
        k4 = sad.compute_cache_key(sha_a, "jev-1.13.0", "v3", target="norma_text")
        k5 = sad.compute_cache_key(sha_a, "jev-1.14.0", "v2", target="norma_text")
        k6 = sad.compute_cache_key(sha_a, "jev-1.14.0", "v3", target="justificativa")
        self.assertEqual(k1, k2)
        self.assertEqual(len({k1, k3, k4, k5, k6}), 5)

    def test_skips_missing_blank_placeholder_and_oversized_without_truncating(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp) / "txt"
            txt_dir.mkdir()
            cache_dir = Path(tmp) / "cache"

            (txt_dir / "102.txt").write_text("   \n\t\r\n  ", encoding="utf-8")
            (txt_dir / "103.txt").write_text(
                "Lei proveniente do(a) Projeto de Lei nº 10/2025", encoding="utf-8"
            )
            oversized_text = "LEI ORDINÁRIA Nº 5.707/2025\nArt. 1º " + ("x" * 200)
            (txt_dir / "104.txt").write_text(oversized_text, encoding="utf-8")

            # Even if a cached response exists for oversized_text (from a higher limit),
            # max_chars enforcement must skip before reading cache.
            oversized_sha = published_norma_text_sha256(oversized_text)
            oversized_key = sad.compute_cache_key(
                oversized_sha, sad.DEFAULT_MODEL, sad.PROMPT_VERSION
            )
            sad.save_cached_response(
                cache_dir, oversized_key, _sample_typesafe_response(ai_drafted=0.91)
            )

            def forbid_urlopen(_req: object, timeout: int = 60) -> _FakeHTTPResponse:
                raise AssertionError("Skipped norms must never call TypeSafe API")

            cases = [
                (_make_norma(101), "missing_text"),
                (_make_norma(102), "empty_text"),
                (_make_norma(103), "placeholder_text"),
                (_make_norma(104), "oversized"),
            ]
            rows = []
            for norma, expected_err in cases:
                row = sad.score_item(
                    norma,
                    txt_dir=txt_dir,
                    cache_dir=cache_dir,
                    model=sad.DEFAULT_MODEL,
                    api_key="ts-secret",
                    max_chars=120,
                    urlopen=forbid_urlopen,
                )
                self.assertEqual(row["status"], "skipped")
                self.assertEqual(row["error"], expected_err)
                self.assertEqual(row["target"], "norma_text")
                self.assertNotIn("scores", row)
                rows.append(row)

            self.assertEqual(rows[-1]["text_chars"], len(oversized_text))
            self.assertEqual(rows[-1]["text_sha256"], oversized_sha)
            self.assertEqual(rows[-1]["max_chars"], 120)

            summary = sad.summarize_results(rows)
            self.assertEqual(summary["scored"], 0)
            self.assertEqual(summary["skipped"], 4)
            self.assertEqual(summary["total_state_chars"], 0)
            self.assertEqual(
                summary["skipped_by_reason"],
                {
                    "empty_text": 1,
                    "missing_text": 1,
                    "oversized": 1,
                    "placeholder_text": 1,
                },
            )

    def test_mocked_typesafe_api_call_and_disk_cache_hit(self) -> None:
        secret_key = "ts-secret-test-key-never-persist"
        captured_requests: list[tuple[str, dict[str, str], dict]] = []
        raw_bytes = (
            b"  LEI ORDIN\xc3\x81RIA N\xc2\xba 5.707/2026\r\n"
            b"Art. 1\xc2\xba Fica institu\xc3\xaddo o programa.\r"
            b"Art. 2\xc2\xba Texto com byte inv\xc3\xa1lido \xff.\n  "
        )
        expected_state = decode_published_norma_text(raw_bytes)
        expected_sha = published_norma_text_sha256(expected_state)

        def fake_urlopen(req: object, timeout: int = 60) -> _FakeHTTPResponse:
            url = req.full_url  # type: ignore[attr-defined]
            headers = dict(req.header_items())  # type: ignore[attr-defined]
            body = json.loads(req.data.decode("utf-8"))  # type: ignore[attr-defined]
            captured_requests.append((url, headers, body))
            return _FakeHTTPResponse(
                json.dumps(_sample_typesafe_response()).encode("utf-8")
            )

        item = _make_norma(1001, ano=2026, tipo_sigla="DEC", tipo_descricao="Decreto")

        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp) / "txt"
            txt_dir.mkdir()
            (txt_dir / "1001.txt").write_bytes(raw_bytes)
            cache_dir = Path(tmp) / "cache"

            # Legacy v2 cache entry must NOT be hit by v3 norma_text scoring.
            legacy_key = sad.compute_cache_key(
                expected_sha, sad.DEFAULT_MODEL, "v2", target="norma_text"
            )
            sad.save_cached_response(
                cache_dir, legacy_key, _sample_typesafe_response(ai_drafted=0.1)
            )

            first = sad.score_item(
                item,
                txt_dir=txt_dir,
                cache_dir=cache_dir,
                model=sad.DEFAULT_MODEL,
                api_key=secret_key,
                urlopen=fake_urlopen,
            )
            self.assertEqual(first["status"], "ok")
            self.assertEqual(first["evidencia"], "heuristic_unverified")
            self.assertEqual(first["target"], "norma_text")
            self.assertEqual(first["tipo_sigla"], "DEC")
            self.assertFalse(first["cached"])
            self.assertTrue(first["flagged"])
            self.assertEqual(first["scores"]["ai_drafted"], 0.82)
            self.assertEqual(first["scores"]["ai_likelihood"], 3.2)
            self.assertEqual(first["usage"]["input_tokens"], 620)
            self.assertEqual(len(captured_requests), 1)

            url, headers, payload = captured_requests[0]
            self.assertEqual(url, sad.TYPESAFE_API_URL)
            self.assertEqual(headers.get("Authorization"), f"Bearer {secret_key}")
            self.assertEqual(payload["model"], "jev-1.14.0")
            self.assertEqual(
                set(payload["questions"].keys()),
                {
                    "ai_drafted",
                    "ai_likelihood",
                    "llm_prose_style",
                    "federal_or_model_template",
                    "ocr_artifacts",
                },
            )
            self.assertIn(
                "boilerplate", payload["questions"]["ai_drafted"]["instructions"]
            )
            self.assertIn("OCR", payload["questions"]["ai_drafted"]["instructions"])
            self.assertEqual(payload["state"], expected_state)
            self.assertEqual(first["text_chars"], len(expected_state))
            self.assertEqual(first["text_sha256"], expected_sha)
            self.assertEqual(
                first["cache_key"],
                sad.compute_cache_key(
                    expected_sha, sad.DEFAULT_MODEL, "v3", target="norma_text"
                ),
            )
            self.assertEqual(
                sad.summarize_results([first])["total_state_chars"], len(expected_state)
            )

            # Second call must hit disk cache and not invoke the API again.
            second = sad.score_item(
                item,
                txt_dir=txt_dir,
                cache_dir=cache_dir,
                model=sad.DEFAULT_MODEL,
                api_key=secret_key,
                urlopen=fake_urlopen,
            )
            self.assertEqual(second["status"], "ok")
            self.assertTrue(second["cached"])
            self.assertEqual(second["scores"], first["scores"])
            self.assertEqual(len(captured_requests), 1)

            # Secret API key must never appear in cache files or serialized result.
            self.assertNotIn(secret_key, json.dumps(first))
            for cached_file in (cache_dir / "responses").glob("*.json"):
                self.assertNotIn(secret_key, cached_file.read_text(encoding="utf-8"))

    def test_dry_run_estimates_cost_and_excludes_oversized_chars(self) -> None:
        expected_state = "LEI ORDINÁRIA Nº 7/2025\n" + (
            "Art. 1º Dispõe sobre a Lei nº 4.321/2024 de 10 de maio de 2024. " * 10
        )

        def fake_urlopen(_req: object, timeout: int = 60) -> _FakeHTTPResponse:
            raise AssertionError("Dry-run must not call TypeSafe API")

        with tempfile.TemporaryDirectory() as tmp:
            txt_dir = Path(tmp) / "txt"
            txt_dir.mkdir()
            (txt_dir / "7.txt").write_text(expected_state, encoding="utf-8")
            (txt_dir / "8.txt").write_text("Art. 1º " + ("A" * 2000), encoding="utf-8")

            ok_row = sad.score_item(
                _make_norma(7),
                txt_dir=txt_dir,
                cache_dir=Path(tmp) / "cache",
                model=sad.DEFAULT_MODEL,
                api_key=None,
                max_chars=1500,
                dry_run=True,
                urlopen=fake_urlopen,
            )
            over_row = sad.score_item(
                _make_norma(8),
                txt_dir=txt_dir,
                cache_dir=Path(tmp) / "cache",
                model=sad.DEFAULT_MODEL,
                api_key=None,
                max_chars=1500,
                dry_run=True,
                urlopen=fake_urlopen,
            )
            self.assertEqual(ok_row["status"], "dry_run")
            self.assertFalse(ok_row["cached"])
            self.assertEqual(ok_row["text_chars"], len(expected_state))
            self.assertEqual(
                ok_row["estimated_input_tokens"],
                sad.estimate_tokens(len(expected_state)),
            )
            self.assertGreater(ok_row["estimated_cost_usd"], 0.0)
            self.assertEqual(over_row["status"], "skipped")
            self.assertEqual(over_row["error"], "oversized")

            summary = sad.summarize_results([ok_row, over_row], dry_run=True)
            self.assertEqual(summary["total"], 2)
            self.assertEqual(summary["eligible"], 1)
            self.assertEqual(summary["uncached"], 1)
            self.assertEqual(summary["skipped"], 1)
            self.assertEqual(summary["skipped_by_reason"], {"oversized": 1})
            self.assertEqual(summary["total_state_chars"], len(expected_state))
            self.assertEqual(
                summary["estimated_cost_usd"], ok_row["estimated_cost_usd"]
            )

    def test_api_retries_on_429_without_leaking_key(self) -> None:
        attempts = 0
        secret_key = "ts-retry-secret-xyz"

        def flaky_urlopen(req: object, timeout: int = 60) -> _FakeHTTPResponse:
            nonlocal attempts
            attempts += 1
            if attempts == 1:
                raise urllib.error.HTTPError(
                    sad.TYPESAFE_API_URL,
                    429,
                    "Too Many Requests",
                    {},
                    io.BytesIO(b"rate limit"),
                )
            return _FakeHTTPResponse(
                json.dumps(_sample_typesafe_response()).encode("utf-8")
            )

        with mock.patch.object(sad.time, "sleep", return_value=None):
            resp = sad.call_typesafe_api(
                "texto extraído", api_key=secret_key, urlopen=flaky_urlopen
            )
        self.assertEqual(attempts, 2)
        self.assertIn("answers", resp)


class TestCalibrationAndIsolation(unittest.TestCase):
    def test_select_calibration_normas_skips_unscoreable_before_limit(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            txt_dir = root / "txt"
            txt_dir.mkdir()
            catalog_path = root / "catalog.json"
            entries = []
            for sid in range(1, 6):
                entries.append(
                    {
                        "urn": f"urn:lex:br;parana;mcr:municipal:lei:2020-01-0{sid};{sid}",
                        "source_id": sid,
                        "tipo_id": 1,
                        "tipo_sigla": "LO",
                        "tipo_descricao": "Lei Ordinária",
                        "numero": str(sid),
                        "ano": 2020,
                        "data": f"2020-01-0{sid}",
                        "data_publicacao": None,
                        "ementa": f"Lei {sid}",
                        "url_norma": f"https://sapl.example.org/norma/{sid}",
                        "url_pdf": None,
                        "materia_id": None,
                    }
                )
            catalog_path.write_text(json.dumps(entries), encoding="utf-8")
            # 1: missing, 2: blank, 3: oversized, 4 & 5: valid
            (txt_dir / "2.txt").write_text("  \n ", encoding="utf-8")
            (txt_dir / "3.txt").write_text("Art. 1º " + ("x" * 200), encoding="utf-8")
            (txt_dir / "4.txt").write_text(
                "LEI Nº 4/2020\nArt. 1º Norma válida quatro.", encoding="utf-8"
            )
            (txt_dir / "5.txt").write_text(
                "LEI Nº 5/2020\nArt. 1º Norma válida cinco.", encoding="utf-8"
            )

            picked = sad.select_calibration_normas(
                [2020],
                catalog_path=catalog_path,
                txt_dir=txt_dir,
                max_chars=120,
                limit=2,
            )
            self.assertEqual([n.source_id for n in picked], [4, 5])

    def test_calibration_confusion_matrix_fpr_and_zero_denominator(self) -> None:
        pre = [
            {"status": "ok", "scores": {"ai_drafted": 0.1, "ai_likelihood": 0.5}}
            for _ in range(9)
        ] + [
            {"status": "ok", "scores": {"ai_drafted": 0.7, "ai_likelihood": 3.0}},
            {"status": "skipped", "error": "oversized"},
        ]
        recent = [
            {"status": "ok", "scores": {"ai_drafted": 0.85, "ai_likelihood": 3.5}}
            for _ in range(6)
        ] + [
            {"status": "ok", "scores": {"ai_drafted": 0.2, "ai_likelihood": 1.0}}
            for _ in range(4)
        ]
        metrics = sad.compute_calibration_metrics(pre, recent, threshold=0.5)
        self.assertEqual(metrics["pre_2022_total"], 10)
        self.assertEqual(metrics["recent_total"], 10)
        self.assertEqual(metrics["pre_2022_skipped"], 1)
        self.assertEqual(metrics["recent_skipped"], 0)
        self.assertEqual(metrics["confusion_matrix"]["pre_2022_flagged_fp"], 1)
        self.assertEqual(metrics["confusion_matrix"]["pre_2022_unflagged_tn"], 9)
        self.assertEqual(metrics["confusion_matrix"]["recent_flagged"], 6)
        self.assertEqual(metrics["confusion_matrix"]["recent_unflagged"], 4)
        self.assertAlmostEqual(metrics["false_positive_rate"], 0.1)
        self.assertAlmostEqual(metrics["recent_flag_rate"], 0.6)
        self.assertAlmostEqual(metrics["mean_ai_drafted_pre_2022"], 0.16)
        self.assertAlmostEqual(metrics["mean_ai_drafted_recent"], 0.59)

        empty_metrics = sad.compute_calibration_metrics(
            [{"status": "skipped", "error": "missing_text"}],
            [{"status": "error", "error": "timeout"}],
        )
        self.assertEqual(empty_metrics["pre_2022_total"], 0)
        self.assertEqual(empty_metrics["recent_total"], 0)
        self.assertEqual(empty_metrics["pre_2022_skipped"], 1)
        self.assertEqual(empty_metrics["recent_errors"], 1)
        self.assertIsNone(empty_metrics["false_positive_rate"])
        self.assertIsNone(empty_metrics["recent_flag_rate"])

    def test_cli_requires_api_key_unless_dry_run(self) -> None:
        buf = io.StringIO()
        with (
            mock.patch.dict(os.environ, {}, clear=True),
            contextlib.redirect_stderr(buf),
        ):
            rc = sad.main(["--years", "2025", "--limit", "1"])
        self.assertEqual(rc, 2)
        self.assertIn("TYPESAFE_AI_API_KEY", buf.getvalue())

    def test_cli_rejects_protected_lean_output_paths_without_overwriting(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            protected = Path(tmp) / "resultados" / "mcr" / "extra" / "achados.json"
            protected.parent.mkdir(parents=True, exist_ok=True)
            sentinel = '{"achados": ["preserved"]}\n'
            protected.write_text(sentinel, encoding="utf-8")

            buf = io.StringIO()
            with (
                mock.patch.dict(
                    os.environ, {"TYPESAFE_AI_API_KEY": "ts-dummy"}, clear=True
                ),
                mock.patch.object(
                    sad,
                    "collect_normas_for_years",
                    side_effect=AssertionError("must not read catalog"),
                ),
                contextlib.redirect_stderr(buf),
            ):
                rc = sad.main(["--years", "2025", "--out", str(protected)])

            self.assertEqual(rc, 2)
            self.assertIn("protected", buf.getvalue().lower())
            self.assertEqual(protected.read_text(encoding="utf-8"), sentinel)

        for bad in (
            Path("resultados/achados.json"),
            REPO_ROOT / "resultados/mcr/achados.csv",
            REPO_ROOT / "resultados/mcr/resumo.json",
            REPO_ROOT / "resultados/mer/ai_drafting.json",
            REPO_ROOT / "BrLaw" / "Achados.lean",
        ):
            with self.assertRaises(ValueError):
                sad.validate_output_path(bad, load_city(), REPO_ROOT)
        city = load_city()
        sad.validate_output_path(
            city.resultados_dir(REPO_ROOT) / "ai_drafting.json", city, REPO_ROOT
        )

    def test_isolated_from_lean_pipeline(self) -> None:
        for rel in ("scripts/analyze.py", "scripts/gen_lean.py", "scripts/run_mcr.py"):
            content = (REPO_ROOT / rel).read_text(encoding="utf-8")
            self.assertNotIn(
                "screen_ai_drafting",
                content,
                f"{rel} must not import screen_ai_drafting",
            )
            self.assertNotIn(
                "ai_drafting.json",
                content,
                f"{rel} must not couple to ai_drafting.json",
            )
        gen_site_content = (REPO_ROOT / "scripts/gen_site.py").read_text(
            encoding="utf-8"
        )
        self.assertNotIn(
            "screen_ai_drafting",
            gen_site_content,
            "scripts/gen_site.py must not import screen_ai_drafting",
        )


class TestSiteAiDraftingScores(unittest.TestCase):
    def _write_minimal_site_inputs(
        self, root: Path, *, with_ai: bool = True
    ) -> tuple[Path, Path, Path, str]:
        data_dir = root / "data" / "mcr"
        txt_dir = data_dir / "txt"
        txt_dir.mkdir(parents=True)
        res_dir = root / "resultados"
        res_dir.mkdir(parents=True)
        docs_dir = root / "docs"

        sample_text = (
            "LEI ORDINÁRIA Nº 5.500/2025\n"
            "Art. 1º Fica instituído o programa municipal.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        sample_sha = published_norma_text_sha256(sample_text)
        for sid in (1001, 1002, 1003, 1004):
            (txt_dir / f"{sid}.txt").write_text(sample_text, encoding="utf-8")

        catalog = [
            {
                "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-05-10;5501",
                "source_id": 1001,
                "tipo_sigla": "LO",
                "numero": "5501",
                "ano": 2025,
                "data": "2025-05-10",
                "ementa": "Lei com sinal alto de IA.",
                "url_norma": "https://sapl.example.org/norma/1001",
                "url_pdf": "https://sapl.example.org/media/1001.pdf",
            },
            {
                "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:decreto:2025-04-10;120",
                "source_id": 1002,
                "tipo_sigla": "DEC",
                "numero": "120",
                "ano": 2025,
                "data": "2025-04-10",
                "ementa": "Decreto com sinal moderado de IA.",
                "url_norma": "https://sapl.example.org/norma/1002",
                "url_pdf": "https://sapl.example.org/media/1002.pdf",
            },
            {
                "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-03-10;150",
                "source_id": 1003,
                "tipo_sigla": "LC",
                "numero": "150",
                "ano": 2024,
                "data": "2024-03-10",
                "ementa": "Lei complementar com sinal baixo de IA.",
                "url_norma": "https://sapl.example.org/norma/1003",
                "url_pdf": "",
            },
            {
                "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;5100",
                "source_id": 1004,
                "tipo_sigla": "LO",
                "numero": "5100",
                "ano": 2020,
                "data": "2020-02-10",
                "ementa": "Lei anterior sem avaliação de IA.",
                "url_norma": "https://sapl.example.org/norma/1004",
                "url_pdf": "https://sapl.example.org/media/1004.pdf",
            },
        ]
        (data_dir / "catalog.json").write_text(json.dumps(catalog), encoding="utf-8")
        (res_dir / "achados.json").write_text("[]", encoding="utf-8")
        (res_dir / "resumo.json").write_text(
            json.dumps(
                {
                    "normas_no_catalogo": 4,
                    "normas_com_texto": 4,
                    "normas_revogadas_detectadas": 0,
                    "total_achados": 0,
                    "revogadas": {},
                }
            ),
            encoding="utf-8",
        )
        if with_ai:
            ai_payload = {
                "evidencia": "heuristic_unverified",
                "schema_version": "v3",
                "prompt_version": "v3",
                "target": "norma_text",
                "model": "jev-1.14.0",
                "threshold": 0.5,
                "items": [
                    {
                        "evidencia": "heuristic_unverified",
                        "target": "norma_text",
                        "status": "ok",
                        "norma_source_id": 1001,
                        "text_sha256": sample_sha,
                        "scores": {
                            "ai_drafted": 0.76,
                            "ai_likelihood": 2.85,
                            "llm_prose_style": 0.81,
                            "federal_or_model_template": 0.22,
                            "ocr_artifacts": 0.05,
                        },
                    },
                    {
                        "evidencia": "heuristic_unverified",
                        "target": "norma_text",
                        "status": "ok",
                        "norma_source_id": 1002,
                        "text_sha256": sample_sha,
                        "scores": {
                            "ai_drafted": 0.58,
                            "ai_likelihood": 1.9,
                            "llm_prose_style": 0.62,
                            "federal_or_model_template": 0.44,
                            "ocr_artifacts": 0.12,
                        },
                    },
                    {
                        "evidencia": "heuristic_unverified",
                        "target": "norma_text",
                        "status": "ok",
                        "norma_source_id": 1003,
                        "text_sha256": sample_sha,
                        "scores": {
                            "ai_drafted": 0.35,
                            "ai_likelihood": 0.8,
                            "llm_prose_style": 0.3,
                            "federal_or_model_template": 0.85,
                            "ocr_artifacts": 0.9,
                        },
                    },
                    {
                        "evidencia": "heuristic_unverified",
                        "target": "norma_text",
                        "status": "skipped",
                        "norma_source_id": 1004,
                        "error": "oversized",
                    },
                ],
            }
            (res_dir / "ai_drafting.json").write_text(
                json.dumps(ai_payload), encoding="utf-8"
            )
        return data_dir, res_dir, docs_dir, sample_sha

    def test_submitted_text_matches_published_shard_across_cache_modes_and_invalidates(
        self,
    ) -> None:
        from scripts.gen_site import generate_site

        raw_bytes = (
            b"  LEI ORDIN\xc3\x81RIA N\xc2\xba 5.501/2025\r\n"
            b"Art. 1\xc2\xba Fica institu\xc3\xaddo o programa com CR.\r"
            b"Art. 2\xc2\xba Byte inv\xc3\xa1lido \xff\xfe e espa\xc3\xa7o final.\n  "
        )
        captured_states: list[str] = []

        def fake_urlopen(req: object, timeout: int = 60) -> _FakeHTTPResponse:
            body = json.loads(req.data.decode("utf-8"))  # type: ignore[attr-defined]
            captured_states.append(body["state"])
            return _FakeHTTPResponse(
                json.dumps(_sample_typesafe_response(ai_drafted=0.77)).encode("utf-8")
            )

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir, res_dir, docs_dir, _ = self._write_minimal_site_inputs(
                root, with_ai=False
            )
            txt_path = data_dir / "txt" / "1001.txt"
            txt_path.write_bytes(raw_bytes)
            # Also plant a non-canonical leading-zero file to confirm _scan_txt_stats ignores it.
            (data_dir / "txt" / "01001.txt").write_text("LEI ERRADA", encoding="utf-8")
            aged = os.path.getmtime(txt_path) - 60.0
            os.utime(txt_path, (aged, aged))

            scored = sad.score_item(
                _make_norma(1001, ano=2025, numero="5501"),
                txt_dir=data_dir / "txt",
                cache_dir=data_dir / "ai_drafting",
                model=sad.DEFAULT_MODEL,
                api_key="ts-test",
                urlopen=fake_urlopen,
            )
            self.assertEqual(scored["status"], "ok")
            self.assertEqual(len(captured_states), 1)

            def _write_ai(item: dict) -> None:
                payload = {
                    "evidencia": "heuristic_unverified",
                    "schema_version": "v3",
                    "prompt_version": "v3",
                    "target": "norma_text",
                    "model": "jev-1.14.0",
                    "threshold": 0.5,
                    "items": [item],
                }
                (res_dir / "ai_drafting.json").write_text(
                    json.dumps(payload), encoding="utf-8"
                )

            _write_ai(scored)

            def _extract_assets(docs: Path) -> tuple[dict, dict | None]:
                index_html = (docs / "index.html").read_text(encoding="utf-8")
                m_assets = re.search(
                    r'<script id="site-assets" type="application/json">\s*(\{.*?\})\s*</script>',
                    index_html,
                    re.S,
                )
                assert m_assets is not None
                data_js = (docs / "assets" / "data.js").read_text(encoding="utf-8")
                m_data = re.search(
                    r"globalThis\.LAW_AUDIT_SITE_DATA = JSON\.parse\((.*)\);\n$",
                    data_js,
                )
                assert m_data is not None
                site_data = json.loads(json.loads(m_data.group(1)))
                return json.loads(m_assets.group(1)), site_data["ai_drafting_meta"]

            # 1) --no-cache path
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=False
            )
            shard_str = json.loads(
                (docs_dir / "txt" / "2025.json").read_text(encoding="utf-8")
            )["1001"]
            self.assertEqual(captured_states[0], shard_str)
            independent_sha = hashlib.sha256(shard_str.encode("utf-8")).hexdigest()
            self.assertEqual(scored["text_sha256"], independent_sha)
            laws_nocache = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertEqual(laws_nocache[1001]["ai"]["s"], 77)

            # 2) Cold SQLite cache path
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=True
            )
            shard_cold = json.loads(
                (docs_dir / "txt" / "2025.json").read_text(encoding="utf-8")
            )["1001"]
            self.assertEqual(captured_states[0], shard_cold)
            assets_cold, meta_cold = _extract_assets(docs_dir)
            self.assertIsNotNone(meta_cold)
            assert meta_cold is not None
            self.assertEqual(meta_cold["model"], "jev-1.14.0")
            laws_cold = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertEqual(laws_cold[1001]["ai"]["s"], 77)

            # 3) Aged-mtime warm SQLite stat-only hit
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=True
            )
            shard_warm = json.loads(
                (docs_dir / "txt" / "2025.json").read_text(encoding="utf-8")
            )["1001"]
            self.assertEqual(captured_states[0], shard_warm)
            laws_warm = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertEqual(laws_warm[1001]["ai"]["s"], 77)

            # 4) Updating only ai_drafting.json updates laws.json without rebuilding txt/search shards
            updated_item = {
                **scored,
                "scores": {**scored["scores"], "ai_drafted": 0.42},
            }
            _write_ai(updated_item)
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=True
            )
            assets_updated, _ = _extract_assets(docs_dir)
            self.assertNotEqual(assets_updated["laws"], assets_cold["laws"])
            self.assertEqual(assets_updated["txt"], assets_cold["txt"])
            self.assertEqual(assets_updated["search"], assets_cold["search"])
            laws_updated = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertEqual(laws_updated[1001]["ai"]["s"], 42)

            # 5) Changing the law text without re-scoring suppresses stale score & meta
            txt_path.write_text(
                "LEI ORDINÁRIA Nº 5.501/2025\nArt. 1º Texto alterado após a triagem.\n",
                encoding="utf-8",
            )
            for use_cache in (True, False):
                generate_site(
                    res_dir,
                    docs_dir / "index.html",
                    data_dir=data_dir,
                    use_cache=use_cache,
                )
                _, meta_stale = _extract_assets(docs_dir)
                self.assertIsNone(meta_stale)
                laws_stale = {
                    row["id"]: row
                    for row in json.loads(
                        (docs_dir / "laws.json").read_text(encoding="utf-8")
                    )
                }
                self.assertNotIn("ai", laws_stale[1001])

    def test_rejects_legacy_v1_v2_and_non_usable_text(self) -> None:
        from scripts.gen_site import _load_ai_drafting, generate_site

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir, res_dir, docs_dir, sample_sha = self._write_minimal_site_inputs(
                root, with_ai=False
            )

            # Legacy v1/v2 materia payloads must be ignored completely.
            for legacy_payload in (
                {
                    "evidencia": "heuristic_unverified",
                    "prompt_version": "v1",
                    "model": "jev-1.14.0",
                    "items": [
                        {
                            "status": "ok",
                            "norma_source_id": 1001,
                            "scores": {"ai_drafted": 0.9},
                        }
                    ],
                },
                {
                    "evidencia": "heuristic_unverified",
                    "schema_version": "v2",
                    "prompt_version": "v2",
                    "target": "justificativa",
                    "model": "jev-1.14.0",
                    "items": [
                        {
                            "evidencia": "heuristic_unverified",
                            "target": "justificativa",
                            "status": "ok",
                            "norma_source_id": 1001,
                            "text_sha256": sample_sha,
                            "scores": {"ai_drafted": 0.9},
                        }
                    ],
                },
            ):
                (res_dir / "ai_drafting.json").write_text(
                    json.dumps(legacy_payload), encoding="utf-8"
                )
                by_sid, meta = _load_ai_drafting(res_dir)
                self.assertEqual(by_sid, {})
                self.assertIsNone(meta)

            # Placeholder text with matching SHA-256 and truncated items must not attach.
            placeholder = "Lei proveniente do(a) Projeto de Lei nº 5/2025"
            placeholder_sha = published_norma_text_sha256(placeholder)
            (data_dir / "txt" / "1001.txt").write_text(placeholder, encoding="utf-8")
            v3_edge = {
                "evidencia": "heuristic_unverified",
                "schema_version": "v3",
                "prompt_version": "v3",
                "target": "norma_text",
                "model": "jev-1.14.0",
                "threshold": 0.5,
                "items": [
                    {
                        "evidencia": "heuristic_unverified",
                        "target": "norma_text",
                        "status": "ok",
                        "norma_source_id": 1001,
                        "text_sha256": placeholder_sha,
                        "scores": {"ai_drafted": 0.88},
                    },
                    {
                        "evidencia": "heuristic_unverified",
                        "target": "norma_text",
                        "status": "ok",
                        "norma_source_id": 1002,
                        "text_sha256": sample_sha,
                        "truncated": True,
                        "scores": {"ai_drafted": 0.72},
                    },
                ],
            }
            (res_dir / "ai_drafting.json").write_text(
                json.dumps(v3_edge), encoding="utf-8"
            )
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=False
            )
            laws = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertEqual(laws[1001]["x"], 0)
            self.assertNotIn("ai", laws[1001])
            self.assertNotIn("ai", laws[1002])

    def test_generate_site_optional_ai_drafting_json(self) -> None:
        from scripts.gen_site import generate_site

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir, res_dir, docs_dir, _ = self._write_minimal_site_inputs(
                root, with_ai=False
            )
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=False
            )
            laws = json.loads((docs_dir / "laws.json").read_text(encoding="utf-8"))
            self.assertEqual(len(laws), 4)
            self.assertTrue(all("ai" not in row for row in laws))

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir, res_dir, docs_dir, _ = self._write_minimal_site_inputs(
                root, with_ai=True
            )
            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=False
            )
            laws = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertEqual(laws[1001]["ai"]["s"], 76)
            self.assertEqual(laws[1001]["ai"]["p"], 81)
            self.assertEqual(laws[1001]["ai"]["t"], 22)
            self.assertEqual(laws[1001]["ai"]["o"], 5)
            self.assertNotIn("u", laws[1001]["ai"])
            self.assertNotIn("m", laws[1001]["ai"])
            self.assertNotIn("tr", laws[1001]["ai"])
            self.assertEqual(laws[1002]["ai"]["s"], 58)
            self.assertEqual(laws[1003]["ai"]["s"], 35)
            self.assertNotIn("ai", laws[1004])

    def test_generate_site_ai_drafting_handles_overflow_integers(self) -> None:
        from scripts.gen_site import _load_ai_drafting, generate_site

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir, res_dir, docs_dir, sample_sha = self._write_minimal_site_inputs(
                root, with_ai=False
            )
            huge_int = "1" + "0" * 309
            raw_json = (
                '{"evidencia":"heuristic_unverified","schema_version":"v3",'
                '"prompt_version":"v3","target":"norma_text","model":"jev-1.14.0",'
                f'"threshold":{huge_int},'
                '"items":['
                '{"evidencia":"heuristic_unverified","target":"norma_text",'
                f'"status":"ok","norma_source_id":1001,"text_sha256":"{sample_sha}",'
                f'"scores":{{"ai_drafted":{huge_int}}}}},'
                '{"evidencia":"heuristic_unverified","target":"norma_text",'
                f'"status":"ok","norma_source_id":1002,"text_sha256":"{sample_sha}",'
                f'"scores":{{"ai_drafted":0.64,"llm_prose_style":{huge_int}}}}}'
                "]}"
            )
            (res_dir / "ai_drafting.json").write_text(raw_json, encoding="utf-8")

            by_sid, meta = _load_ai_drafting(res_dir)
            self.assertIsNotNone(meta)
            assert meta is not None
            self.assertEqual(meta["threshold"], 0.5)
            self.assertNotIn(1001, by_sid)
            self.assertEqual(by_sid[1002][0], sample_sha)
            self.assertEqual(by_sid[1002][1]["s"], 64)
            self.assertNotIn("p", by_sid[1002][1])

            generate_site(
                res_dir, docs_dir / "index.html", data_dir=data_dir, use_cache=False
            )
            laws = {
                row["id"]: row
                for row in json.loads(
                    (docs_dir / "laws.json").read_text(encoding="utf-8")
                )
            }
            self.assertNotIn("ai", laws[1001])
            self.assertEqual(laws[1002]["ai"]["s"], 64)

    def test_site_ui_renders_catalog_ai_column_sorting_and_modal_section(self) -> None:
        from scripts.gen_site import generate_site

        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir, res_dir, docs_dir, _ = self._write_minimal_site_inputs(
                root, with_ai=True
            )
            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir, use_cache=False)

            html = out_html.read_text(encoding="utf-8")
            self.assertIn('id="cat-th-ia"', html)
            self.assertIn('id="cat-sort-ia"', html)
            self.assertIn(
                '<section class="modal-ai" id="modal-ai" hidden></section>', html
            )
            self.assertIn(
                "O TypeSafe Jev recebe o texto extraído das normas publicadas.", html
            )
            self.assertNotIn("justificativas de matérias", html)
            self.assertLess(
                html.index("Qualidade do texto</th>"), html.index('id="cat-th-ia"')
            )
            self.assertLess(
                html.index('id="cat-th-ia"'), html.index('id="cat-th-achados"')
            )
            self.assertLess(
                html.index('id="modal-quality"'), html.index('id="modal-ai"')
            )
            self.assertNotIn("↗", html)
            self.assertNotIn("→", html)

            data_js = (docs_dir / "assets" / "data.js").read_text(encoding="utf-8")
            app_js = (docs_dir / "assets" / "app.js").read_text(encoding="utf-8")
            laws_json = (docs_dir / "laws.json").read_text(encoding="utf-8")

            harness = root / "test_ai_ui.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import vm from "node:vm";

const dataSrc = {json.dumps(data_js)};
const scriptSrc = {json.dumps(app_js)};
const lawsData = {laws_json};

function makeEl(id, tag = "DIV") {{
  const listeners = new Map();
  const attrs = new Map();
  const classes = new Set();
  return {{
    id,
    tagName: tag,
    value: "",
    innerHTML: "",
    textContent: "",
    hidden: false,
    open: false,
    className: "",
    style: {{}},
    dataset: {{}},
    classList: {{
      add: (c) => classes.add(c),
      remove: (c) => classes.delete(c),
      toggle: (c, force) => (force === undefined ? (classes.has(c) ? classes.delete(c) : classes.add(c)) : (force ? classes.add(c) : classes.delete(c))),
      contains: (c) => classes.has(c),
    }},
    setAttribute: (k, v) => attrs.set(k, String(v)),
    getAttribute: (k) => (attrs.has(k) ? attrs.get(k) : null),
    removeAttribute: (k) => attrs.delete(k),
    addEventListener: (ev, fn) => {{
      if (!listeners.has(ev)) listeners.set(ev, []);
      listeners.get(ev).push(fn);
    }},
    dispatchEvent: (ev) => {{
      const name = typeof ev === "string" ? ev : ev.type;
      const evt = typeof ev === "string" ? {{ type: name, target: null, preventDefault() {{}} }} : ev;
      for (const fn of listeners.get(name) || []) fn(evt);
    }},
    querySelectorAll: () => [],
    querySelector: () => null,
    appendChild: () => {{}},
    focus: () => {{}},
    showModal() {{ this.open = true; }},
    close() {{ this.open = false; }},
  }};
}}

const els = new Map();
function getEl(id, tag = "DIV") {{
  if (!els.has(id)) els.set(id, makeEl(id, tag));
  return els.get(id);
}}

for (const id of [
  "law-tema", "law-tipo", "law-ano", "law-status", "law-qualidade", "law-sort",
  "audit-cat", "audit-sev", "audit-tipo", "audit-ano",
]) getEl(id, "SELECT");
for (const id of ["law-q", "audit-q"]) getEl(id, "INPUT");
for (const id of ["law-prev-btn", "law-next-btn", "modal-close", "cat-sort-norma", "cat-sort-data", "cat-sort-ia", "cat-sort-achados"]) getEl(id, "BUTTON");
getEl("law-modal", "DIALOG");
getEl("modal-quality", "SECTION").hidden = true;
getEl("modal-ai", "SECTION").hidden = true;
getEl("modal-findings", "SECTION").hidden = true;
getEl("modal-sidebar", "ASIDE").hidden = true;

const ctx = {{
  console,
  setTimeout,
  clearTimeout,
  URLSearchParams,
  Map,
  Set,
  Number,
  Math,
  Date,
  JSON,
  Array,
  Object,
  String,
  Boolean,
  RegExp,
  Promise,
  location: {{ hash: "#catalogo", pathname: "/", search: "" }},
  history: {{ replaceState: () => {{}}, pushState: () => {{}} }},
  matchMedia: () => ({{ matches: false, addEventListener: () => {{}} }}),
  localStorage: {{ getItem: () => null, setItem: () => {{}} }},
  addEventListener: () => {{}},
  fetch: async () => ({{ ok: true, json: async () => lawsData }}),
  document: {{
    documentElement: makeEl("html", "HTML"),
    body: makeEl("body", "BODY"),
    getElementById: (id) => getEl(id),
    querySelectorAll: () => [],
    querySelector: () => null,
    addEventListener: () => {{}},
    createElement: (t) => makeEl("dyn", t.toUpperCase()),
  }},
}};
ctx.window = ctx;
ctx.globalThis = ctx;

const context = vm.createContext(ctx);
vm.runInContext(dataSrc, context);
vm.runInContext(scriptSrc, context);

context.__lawsData = lawsData;
vm.runInContext("catState.laws = __lawsData.slice(); renderCatalog();", context);
const tbodyHtml = getEl("law-tbody").innerHTML;
assert.match(tbodyHtml, /data-ai-band="alto"[^>]*title="[^"]*Triagem heurística do texto extraído da norma \\(jev-1\\.14\\.0\\): Alto \\(76%\\)\\. Não constitui prova formal em Lean 4\\.[^"]*"[^>]*>Alto \\(76%\\)</);
assert.match(tbodyHtml, /data-ai-band="moderado"[^>]*title="[^"]*Triagem heurística do texto extraído da norma \\(jev-1\\.14\\.0\\): Moderado \\(58%\\)[^"]*"[^>]*>Moderado \\(58%\\)</);
assert.match(tbodyHtml, /data-ai-band="baixo"[^>]*title="[^"]*Triagem heurística do texto extraído da norma \\(jev-1\\.14\\.0\\): Baixo \\(35%\\)[^"]*"[^>]*>Baixo \\(35%\\)</);
assert.doesNotMatch(tbodyHtml, /justificativa|matéria/);
assert.match(tbodyHtml, /class="ai-unscored"[^>]*>—</);

// Sort descending: 76 -> 58 -> 35 -> unscored (1004)
vm.runInContext('catState.sort = "ia"; catState.dir = "desc"; renderCatalog();', context);
const idsDesc = [...getEl("law-tbody").innerHTML.matchAll(/data-open-id="(\\d+)"/g)]
  .map((m) => Number(m[1]))
  .filter((v, i, a) => a.indexOf(v) === i);
assert.deepEqual(idsDesc, [1001, 1002, 1003, 1004]);

// Sort ascending: 35 -> 58 -> 76 -> unscored (1004 still last)
vm.runInContext('catState.dir = "asc"; renderCatalog();', context);
const idsAsc = [...getEl("law-tbody").innerHTML.matchAll(/data-open-id="(\\d+)"/g)]
  .map((m) => Number(m[1]))
  .filter((v, i, a) => a.indexOf(v) === i);
assert.deepEqual(idsAsc, [1003, 1002, 1001, 1004]);

// Modal for scored law with PDF + SAPL URL shows official norma links, not materia PDF
vm.runInContext(`
  const scoredLaw = __lawsData.find((l) => l.id === 1001);
  renderModalQuality(scoredLaw);
  renderModalAi(scoredLaw);
`, context);
const aiEl = getEl("modal-ai");
assert.equal(aiEl.hidden, false);
assert.equal(aiEl.className, "modal-ai is-high");
assert.match(aiEl.innerHTML, /Sinais de IA \\(heurístico\\)/);
assert.match(aiEl.innerHTML, /Alto \\(76%\\)/);
assert.match(aiEl.innerHTML, /jev-1\\.14\\.0/);
assert.match(aiEl.innerHTML, /Lean 4/);
assert.match(aiEl.innerHTML, /Estilo de prosa LLM: 81%/);
assert.match(aiEl.innerHTML, /Modelo federal ou padrão institucional: 22%/);
assert.match(aiEl.innerHTML, /Artefatos de OCR\\/extração: 5%/);
assert.match(aiEl.innerHTML, /Triagem heurística do texto extraído da norma via TypeSafe jev-1\\.14\\.0/);
assert.match(aiEl.innerHTML, /https:\\/\\/sapl\\.example\\.org\\/media\\/1001\\.pdf/);
assert.match(aiEl.innerHTML, /Abrir PDF oficial da norma/);
assert.match(aiEl.innerHTML, /https:\\/\\/sapl\\.example\\.org\\/norma\\/1001/);
assert.match(aiEl.innerHTML, /Consultar norma no SAPL/);
assert.doesNotMatch(aiEl.innerHTML, /PDF da matéria|justificativa/);
assert.doesNotMatch(aiEl.innerHTML, /[↗→]/);

// Modal for scored law without PDF URL still renders official SAPL norma link
vm.runInContext(`
  const noPdfLaw = __lawsData.find((l) => l.id === 1003);
  renderModalQuality(noPdfLaw);
  renderModalAi(noPdfLaw);
`, context);
assert.equal(aiEl.hidden, false);
assert.equal(aiEl.className, "modal-ai");
assert.doesNotMatch(aiEl.innerHTML, /Abrir PDF oficial da norma/);
assert.match(aiEl.innerHTML, /https:\\/\\/sapl\\.example\\.org\\/norma\\/1003/);
assert.match(aiEl.innerHTML, /Consultar norma no SAPL/);

// Modal for unscored law hides #modal-ai
vm.runInContext(`
  const unscoredLaw = __lawsData.find((l) => l.id === 1004);
  renderModalQuality(unscoredLaw);
  renderModalAi(unscoredLaw);
`, context);
assert.equal(getEl("modal-ai").hidden, true);
assert.equal(getEl("modal-quality").hidden, false);
assert.equal(getEl("modal-sidebar").hidden, false);
""",
                encoding="utf-8",
            )
            proc = subprocess.run(
                [node, str(harness)], capture_output=True, text=True, check=False
            )
            self.assertEqual(
                proc.returncode,
                0,
                f"Node test failed:\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}",
            )


if __name__ == "__main__":
    unittest.main()
