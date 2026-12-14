"""Unit tests for the BrLaw Python pipeline."""

from __future__ import annotations

import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET
from dataclasses import asdict
from html import unescape as html_unescape
from pathlib import Path
from unittest import mock

from scripts.analyze import (
    analyze_corpus,
    canonical_catalog_record,
    decode_repeated_word_pair_strict,
    resolve_catalog_evidence,
    resolve_vote_evidence,
    verify_coexistencia_paragrafo_unico_strict,
    verify_duplicado_recorte_strict,
    verify_paragrafo_unico_numerado_strict,
    verify_salto_recorte_strict,
    write_results,
)
from scripts.analyzers.estrutura import _has_displaced_dash_inciso_run
from scripts.categorize import categorize_law
from scripts.extract_text import has_ocr_noise, looks_like_bad_ocr
from scripts.gen_lean import _render_module, generate_lean
from scripts.gen_site import (
    CATEGORY_META,
    _compact_evidence,
    _evidence_snapshot_fingerprint,
    _fnv1a32,
    _index_lean_theorems,
    generate_catalog_assets,
    generate_site,
)
from scripts.parse_norma import TextSpan, parse_norma_text
from scripts.sources.sapl import NormaMeta, save_catalog, save_votacoes_cache
from tests._fixtures import (
    _extract_css_block,
    _extract_element_by_id,
    _load_generated_site,
    _make_meta,
    _normalize_html_ws,
    _run_fixture,
)
from tests.test_multi_city_site_and_hub import (
    assert_shared_pipeline_css,
    assert_shared_pipeline_diagram,
)


class TestParseAnalyzeAndGenLean(unittest.TestCase):
    def test_end_to_end_fault_detection_and_lean_gen(self) -> None:
        lc_old = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2010-05-10;10",
            source_id=10,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="10",
            ano=2010,
            data="2010-05-10",
            data_publicacao="2010-05-11",
            ementa="Norma antiga",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/10",
            url_pdf=None,
        )
        lc_repealer = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2020-03-01;20",
            source_id=20,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="20",
            ano=2020,
            data="2020-03-01",
            data_publicacao="2020-03-02",
            ementa="Revoga norma antiga",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/20",
            url_pdf=None,
        )
        lc_active = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-06-15;30",
            source_id=30,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="30",
            ano=2024,
            data="2024-06-15",
            data_publicacao="2024-06-20",
            ementa="Norma vigente com erros",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/30",
            url_pdf=None,
        )

        text_old = """
Art. 1º Disposição inicial.
Parágrafo único. Detalhe.
Art. 2º (Revogado)
"""
        text_repealer = """
Art. 1º Fica revogada, na íntegra, a Lei Complementar nº 10/2010.
Art. 2º Disposição complementar.
Art. 3º Esta lei entra em vigor na data de sua publicação.
"""
        text_active = """
Art. 1º Aplica-se o disposto no art. 1º da Lei Complementar nº 10/2010.
Art. 2º O relatório será entregue até 31 de abril de 2024 e deverá apresentar até 10 de maio de 2024.
Art. 2º O conselho que que fiscalizará acompanhará o art. 99 da Lei Complementar nº 20/2020.
Parágrafo único. Em fun¢do do cargo vigente até 15 de dezembro de 1998.
"""

        # Target with an interior OCR gap (Art. 1, Art. 3 -> Art. 2 garbled to "Art. r")
        lc_ocr_gap = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2019-08-16;40",
            source_id=40,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="40",
            ano=2019,
            data="2019-08-16",
            data_publicacao="2019-08-20",
            ementa="Norma com OCR ruim",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/40",
            url_pdf=None,
        )
        text_ocr_gap = """
Art. 1º Disposição inicial.
Art. r Disposição com OCR corrompido.
Art. 3º Esta lei entra em vigor na data de sua publicação.
"""
        text_active += "\nArt. 3º Altera o art. 2º da Lei Complementar nº 40/2019.\n"

        parsed = {
            lc_old.urn: parse_norma_text(text_old),
            lc_repealer.urn: parse_norma_text(text_repealer),
            lc_active.urn: parse_norma_text(text_active),
            lc_ocr_gap.urn: parse_norma_text(text_ocr_gap),
        }

        achados, summary = analyze_corpus(
            [lc_old, lc_repealer, lc_active, lc_ocr_gap], parsed
        )
        cats = {a.categoria for a in achados}

        self.assertIn("remissao_norma_revogada", cats)
        self.assertIn("remissao_artigo_inexistente", cats)
        missing_targets = [
            a.norma_alvo
            for a in achados
            if a.categoria == "remissao_artigo_inexistente"
        ]
        self.assertEqual(missing_targets, ["LC 20/2020"])
        self.assertIn("numeracao_duplicada", cats)
        self.assertIn("data_impossivel", cats)
        self.assertIn("prazo_vencido_na_publicacao", cats)
        self.assertIn("palavra_repetida", cats)
        self.assertEqual(summary["total_achados"], len(achados))

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(achados, summary, out_dir)
            n = generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            self.assertEqual(n, len(achados))
            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("decide +kernel", lean_code)
            self.assertIn("BrLaw.Evidencia.DataExtraidaConfere", lean_code)
            self.assertIn("BrLaw.Evidencia.RemissaoNormaRevogadaConfere", lean_code)
            self.assertIn("BrLaw.Evidencia.RemissaoArtigoInexistenteConfere", lean_code)
            self.assertIn("RegraSobreDadosExtraidos", lean_code)

            out_html = root / "docs" / "index.html"
            site_rows = generate_site(out_dir, out_html)
            self.assertEqual(site_rows, len(achados))
            site = _load_generated_site(out_html)
            self.assertNotIn("law-data", site["html"])
            self.assertIn("BrLaw/Achados/Mcr.lean#L", site["data_js"])
            self.assertIn("remissao_norma_revogada", site["data_js"])
            self.assertIn("verificada_no_kernel", site["data_js"])
            self.assertIn("modal-excerpt-quote", site["app_js"])

            node = shutil.which("node")
            if node:
                for js_path in (site["data_path"], site["app_path"]):
                    res = subprocess.run(
                        [node, "--check", str(js_path)], capture_output=True, text=True
                    )
                    self.assertEqual(res.returncode, 0, res.stderr)

    def test_evidence_snapshot_fingerprint_ignores_invalid_or_missing_source_ids(
        self,
    ) -> None:
        valid_ev = {
            "tipo_fonte": "texto_extraido",
            "source_id": 42,
            "sha256": "abc123",
            "inicio": 10,
            "fim": 25,
        }
        invalid_evs = [
            {
                "tipo_fonte": "texto_extraido",
                "source_id": True,
                "sha256": "x",
                "inicio": 1,
                "fim": 2,
            },
            {
                "tipo_fonte": "texto_extraido",
                "source_id": 0,
                "sha256": "x",
                "inicio": 1,
                "fim": 2,
            },
            {
                "tipo_fonte": "texto_extraido",
                "source_id": -5,
                "sha256": "x",
                "inicio": 1,
                "fim": 2,
            },
            {
                "tipo_fonte": "texto_extraido",
                "source_id": "42",
                "sha256": "x",
                "inicio": 1,
                "fim": 2,
            },
            {"tipo_fonte": "texto_extraido", "sha256": "x", "inicio": 1, "fim": 2},
            {
                "tipo_fonte": "catalogo_sapl",
                "source_id": 42,
                "sha256": "x",
                "inicio": 1,
                "fim": 2,
            },
        ]
        row_only_valid = [{"id": "MCR-1", "evidencias": _compact_evidence([valid_ev])}]
        row_with_invalids = [
            {"id": "MCR-1", "evidencias": _compact_evidence([valid_ev, *invalid_evs])}
        ]
        self.assertEqual(
            _evidence_snapshot_fingerprint(row_with_invalids),
            _evidence_snapshot_fingerprint(row_only_valid),
        )
        expected = hashlib.sha256(b"MCR-1|0|42|abc123|10|25\n").hexdigest()[:12]
        self.assertEqual(_evidence_snapshot_fingerprint(row_only_valid), expected)

    def test_lean_files_have_no_sorry(self) -> None:
        repo_root = Path(__file__).resolve().parent.parent
        for lean_file in sorted((repo_root / "BrLaw").rglob("*.lean")):
            content = lean_file.read_text(encoding="utf-8")
            self.assertIsNone(
                re.search(r"\bsorry\b", content),
                f"Found `sorry` in {lean_file.relative_to(repo_root)}",
            )

    def test_new_rules_hierarchy_structure_graph_budget_timeline(self) -> None:
        lc_base = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2010-05-10;10",
            source_id=10,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="10",
            ano=2010,
            data="2010-05-10",
            data_publicacao="2010-05-11",
            ementa="Base LC",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/10",
            url_pdf=None,
        )
        lc_rep1 = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2015-03-01;20",
            source_id=20,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="20",
            ano=2015,
            data="2015-03-01",
            data_publicacao="2015-03-02",
            ementa="First repealer",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/20",
            url_pdf=None,
        )
        lo_bad = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-06-15;5000",
            source_id=5000,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="5000",
            ano=2018,
            data="2018-06-15",
            data_publicacao="2018-06-10",
            ementa="LO with multiple defects",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/5000",
            url_pdf=None,
        )
        lo_future = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2022-01-20;5400",
            source_id=5400,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="5400",
            ano=2022,
            data="2022-01-20",
            data_publicacao="2022-01-21",
            ementa="Future law",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/5400",
            url_pdf=None,
        )

        text_base = "Art. 1º Base.\n"
        text_rep1 = "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n"
        text_bad = """
Art. 1º Fica aberto crédito adicional suplementar no valor de R$ 100.000,00:
3.3.90.30.0000 - Material de Consumo R$ 40.000,00
3.3.90.39.0000 - Serviços R$ 50.000,00
TOTAL R$ 100.000,00
Parágrafo único. Detalhe único.
§ 1º Primeiro parágrafo conflitante.
Art. 2º Aplica-se a Lei nº 5400/2022.
Art. 3º Fica revogada a Lei Complementar nº 10/2010.
Art. 4º Revogam-se as disposições em contrário.
"""
        text_future = "Art. 1º Norma futura.\n"

        parsed = {
            lc_base.urn: parse_norma_text(text_base),
            lc_rep1.urn: parse_norma_text(text_rep1),
            lo_bad.urn: parse_norma_text(text_bad),
            lo_future.urn: parse_norma_text(text_future),
        }

        achados, summary = analyze_corpus([lc_base, lc_rep1, lo_bad, lo_future], parsed)
        cats = {a.categoria for a in achados}
        for expected in (
            "hierarquia_normativa",
            "paragrafo_unico_com_numerado",
            "revogacao_duplicada",
            "remissao_futura",
            "credito_adicional_soma_incorreta",
            "publicacao_anterior_sancao",
            "clausula_revogacao_generica",
        ):
            self.assertIn(expected, cats, f"Missing category {expected}")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(achados, summary, out_dir)
            n = generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            self.assertEqual(n, len(achados))
            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("BrLaw.Evidencia.HierarquiaNormativaConfere", lean_code)
            self.assertIn(
                "BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere", lean_code
            )
            self.assertIn("BrLaw.Evidencia.RevogacaoDuplicadaConfere", lean_code)
            self.assertIn("BrLaw.Evidencia.RemissaoFuturaConfere", lean_code)
            self.assertIn(
                "BrLaw.Evidencia.CreditoAdicionalSomaIncorretaExtraidaConfere",
                lean_code,
            )
            self.assertIn(
                "BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere", lean_code
            )
            self.assertIn("BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere", lean_code)

    def test_audit_false_positive_guards(self) -> None:
        # Attached Estatuto after Gabinete do Prefeito, hyphenated wrap, OCR table, "Art. 18 - O",
        # budget table header "Art. 2º, Par. 1º", mid-sentence "Parágrafo único dos Artigos", OCR splits.
        text = """
Art. 1º Fica declarada de utilidade pública.
§ 1º O cultivo nas áreas previstas no
Parágrafo único dos Artigos 2º e 3º desta Lei.
Art. 2º Esta Lei entra em vigor na data de sua publicação.
Art. 2º, Par. 1º, Alínea I da Lei 4.320/64
Esta-
do do Paraná. Esta do do Paraná. Rê de de Iluminação. 13 de de embro de 2019. 23 de de - sembro.
| Receita | Do do | = no no o
' Gabinete do Prefeito, em 10 de maio de 2020.
Art. 18 - O Conselho reunir-se-á anualmente.
§ 1º Primeiro.
Parágrafo único. Único.
31 cectereraere cera cera ererenen NCZ$ 7.689,00
"""
        parsed = parse_norma_text(text)
        self.assertEqual(parsed.artigos_ordem, [100, 200])
        self.assertEqual(parsed.repeticoes, [])
        self.assertEqual(parsed.artigos[0].paragrafos, [100])
        self.assertEqual(parsed.artigos[-1].paragrafos, [])

        # Unquoted/multi-line amendment block ("seguinte redação:") must not trigger duplicate article or paragraph conflict
        amend = """
Art. 1º O art. 1º da Lei nº 3.887/2008 passa a vigorar com a seguinte redação:
Art. 1º Novo texto.
Parágrafo único. Único do alvo.
§ 1º Primeiro do alvo.
Art. 2º Esta Lei entra em vigor na data de sua publicação.
"""
        p_amend = parse_norma_text(amend)
        self.assertEqual(p_amend.artigos_ordem, [100, 200])
        # Dotted-leader / separator-line OCR gibberish must be ignored
        leader = "Art. 1º cererrcercorcorercrreraro roca roca ra DZ 523,00.\nSOMA erre erre R$ 225.000,00\n"
        self.assertEqual(parse_norma_text(leader).repeticoes, [])

    def test_catalog_and_search_shards(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data"
            txt_dir = data_dir / "txt"
            txt_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            catalog = [
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;100",
                    "source_id": 101,
                    "tipo_sigla": "LO",
                    "numero": "100",
                    "ano": 2020,
                    "data": "2020-02-10",
                    "ementa": "Institui programa de arborização urbana.",
                    "url_norma": "https://example.org/101",
                    "url_pdf": "https://example.org/101.pdf",
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-08-15;50",
                    "source_id": 102,
                    "tipo_sigla": "LC",
                    "numero": "50",
                    "ano": 2024,
                    "data": "2024-08-15",
                    "ementa": "Altera o código tributário.",
                    "url_norma": "https://example.org/102",
                    "url_pdf": None,
                },
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )
            (txt_dir / "101.txt").write_text(
                "Art. 1º Fica instituído o programa de reciclagem municipal.",
                encoding="utf-8",
            )
            (txt_dir / "102.txt").write_text(
                "Lei proveniente do(a) PROJETO DE LEI 44/2009",
                encoding="utf-8",
            )

            count = generate_catalog_assets(
                data_dir,
                achados=[
                    {
                        "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;100",
                        "norma_origem": "LO 100/2020",
                        "url_origem": "https://example.org/101",
                    }
                ],
                resumo={"revogadas": {"101": "LO 200/2023"}},
                docs_dir=docs_dir,
            )
            self.assertEqual(count, 2)

            laws = json.loads((docs_dir / "laws.json").read_text(encoding="utf-8"))
            self.assertEqual([law["id"] for law in laws], [102, 101])
            self.assertEqual(laws[0]["x"], 0)  # placeholder skipped
            self.assertEqual(laws[1]["x"], 1)
            self.assertEqual(laws[1]["r"], "LO 200/2023")
            self.assertEqual(laws[1]["f"], 1)

            txt_2020 = json.loads(
                (docs_dir / "txt" / "2020.json").read_text(encoding="utf-8")
            )
            self.assertIn("reciclagem", txt_2020["101"])
            self.assertFalse((docs_dir / "txt" / "2024.json").exists())

            shard_idx = _fnv1a32("reciclagem") & 63
            shard = json.loads(
                (docs_dir / "search" / f"{shard_idx:02x}.json").read_text(
                    encoding="utf-8"
                )
            )
            self.assertEqual(shard.get("reciclagem"), [101])
            self.assertEqual(laws[0]["c"], "tributos")
            self.assertEqual(laws[1]["c"], "ambiente_rural")
            self.assertEqual(
                categorize_law(
                    "Altera dispositivos da Lei 100/2020.",
                    "Art. 1º Fica aberto crédito adicional suplementar no orçamento.",
                ),
                "orcamento",
            )

    def test_catalog_shards_preserve_untrimmed_newlines_and_compact_evidence_source_id(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            txt_dir = data_dir / "txt"
            txt_dir.mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            raw_bytes = b"\r\n\r\nArt. 1\xc2\xba Texto com \xf0\x9f\x93\x9c astral.\rArt. 2\xc2\xba Fim.\r\n  "
            expected_text = "\n\nArt. 1º Texto com 📜 astral.\nArt. 2º Fim.\n  "
            expected_sha = hashlib.sha256(expected_text.encode("utf-8")).hexdigest()
            (txt_dir / "201.txt").write_bytes(raw_bytes)
            (txt_dir / "202.txt").write_text(
                "\n\nArt. 1º Norma alvo compartilhada.\n", encoding="utf-8"
            )

            catalog = [
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;201",
                    "source_id": 201,
                    "tipo_sigla": "LO",
                    "numero": "201",
                    "ano": 2020,
                    "data": "2020-02-10",
                    "ementa": "Norma origem.",
                    "url_norma": "https://example.org/201",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2021-03-11;202",
                    "source_id": 202,
                    "tipo_sigla": "LO",
                    "numero": "202",
                    "ano": 2021,
                    "data": "2021-03-11",
                    "ementa": "Norma alvo.",
                    "url_norma": "https://example.org/202",
                    "url_pdf": None,
                },
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )

            target_slice = "astral."
            start = expected_text.index(target_slice)
            end = start + len(target_slice)

            achados = [
                {
                    "id": "MCR-00001",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 201/2020",
                    "url_origem": catalog[0]["url_norma"],
                    "norma_alvo": "LO 202/2021",
                    "url_alvo": catalog[1]["url_norma"],
                    "detalhe": "Teste de evidências.",
                    "trecho": target_slice,
                    "teorema": "thm_1",
                    "evidencias": [
                        {
                            "papel": "origem",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 201,
                            "snapshot": "txt/201.txt",
                            "sha256": expected_sha,
                            "trecho_exato": target_slice,
                            "inicio": start,
                            "fim": end,
                            "linha_inicio": 3,
                            "linha_fim": 3,
                            "ponteiro_json": "",
                        },
                        {
                            "papel": "alvo",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 202,
                            "snapshot": "txt/202.txt",
                            "sha256": hashlib.sha256(
                                "\n\nArt. 1º Norma alvo compartilhada.\n".encode()
                            ).hexdigest(),
                            "trecho_exato": "Norma alvo",
                            "inicio": 10,
                            "fim": 20,
                            "linha_inicio": 3,
                            "linha_fim": 3,
                            "ponteiro_json": "",
                        },
                        {
                            "papel": "catalogo",
                            "tipo_fonte": "catalogo_sapl",
                            "source_id": 201,
                            "snapshot": "catalog.json",
                            "sha256": "0" * 64,
                            "trecho_exato": "201",
                            "inicio": 0,
                            "fim": 3,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "ponteiro_json": "/source_id",
                        },
                        {
                            "papel": "sem_sid",
                            "tipo_fonte": "texto_extraido",
                            "snapshot": "txt/201.txt",
                            "sha256": expected_sha,
                            "trecho_exato": target_slice,
                            "inicio": start,
                            "fim": end,
                            "linha_inicio": 3,
                            "linha_fim": 3,
                            "ponteiro_json": "",
                        },
                    ],
                }
            ]
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 2,
                        "normas_com_texto": 2,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": 1,
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)

            txt_2020 = json.loads(
                (docs_dir / "txt" / "2020.json").read_text(encoding="utf-8")
            )
            self.assertEqual(txt_2020["201"], expected_text)
            self.assertEqual(
                hashlib.sha256(txt_2020["201"].encode("utf-8")).hexdigest(),
                expected_sha,
            )
            self.assertEqual(txt_2020["201"][start:end], target_slice)

            site = _load_generated_site(out_html)
            payload = site["payload"]
            self.assertRegex(payload.get("evidence_fingerprint", ""), r"^[0-9a-f]{12}$")

            evs = payload["rows"][0]["evidencias"]
            self.assertEqual(evs[0].get("source_id"), 201)
            self.assertEqual(evs[1].get("source_id"), 202)
            self.assertNotIn(
                "source_id", evs[2]
            )  # catalogo_sapl must not carry source_id
            self.assertNotIn(
                "source_id", evs[3]
            )  # missing source_id must not substitute origin_law_id or parse snapshot

    def test_quorum_integration_findings_lean_and_site(self) -> None:
        lc_fail_approved = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-04-12;151",
            source_id=1501,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="151",
            ano=2024,
            data="2024-04-12",
            data_publicacao="2024-04-13",
            ementa="LC aprovada abaixo do quórum.",
            url_norma="https://sapl.example.invalid/norma/1501",
            url_pdf=None,
            materia_id=9002,
        )
        lc_fail_rejected = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-04-15;152",
            source_id=1502,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="152",
            ano=2024,
            data="2024-04-15",
            data_publicacao="2024-04-16",
            ementa="LC rejeitada abaixo do quórum (não deve gerar achado).",
            url_norma="https://sapl.example.invalid/norma/1502",
            url_pdf=None,
            materia_id=9006,
        )
        lc_invalid = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-06-01;153",
            source_id=1503,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="153",
            ano=2024,
            data="2024-06-01",
            data_publicacao="2024-06-02",
            ementa="LC com contagem inválida (não deve gerar achado).",
            url_norma="https://sapl.example.invalid/norma/1503",
            url_pdf=None,
            materia_id=9004,
        )
        lc_missing = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2024-07-01;154",
            source_id=1504,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="154",
            ano=2024,
            data="2024-07-01",
            data_publicacao="2024-07-02",
            ementa="LC sem registro de votação (desconhecido, não gera achado).",
            url_norma="https://sapl.example.invalid/norma/1504",
            url_pdf=None,
            materia_id=9005,
        )

        quorum_config = {"membros": 13, "regras_por_tipo": {"LC": "maioriaAbsoluta"}}
        votacoes = [
            {
                "id": 7002,
                "materia": 9002,
                "numero_votos_sim": 6,
                "numero_votos_nao": 5,
                "numero_votos_abstencoes": 1,
                "resultado_nome": "Aprovado",
                "resultado_natureza": "A",
            },
            {
                "id": 7006,
                "materia": 9006,
                "numero_votos_sim": 4,
                "numero_votos_nao": 8,
                "numero_votos_abstencoes": 0,
                "resultado_nome": "Rejeitado",
                "resultado_natureza": "R",
            },
            {
                "id": 7005,
                "materia": 9004,
                "numero_votos_sim": 8,
                "numero_votos_nao": 4,
                "numero_votos_abstencoes": 2,
                "resultado_nome": "Aprovado",
                "resultado_natureza": "A",
            },
        ]

        achados, summary = analyze_corpus(
            [lc_fail_approved, lc_fail_rejected, lc_invalid, lc_missing],
            {},
            quorum_config=quorum_config,
            votacoes=votacoes,
        )
        quorum_achados = [a for a in achados if a.categoria == "quorum_insuficiente"]
        self.assertEqual(len(quorum_achados), 1)
        qa = quorum_achados[0]
        self.assertEqual(qa.norma_origem, "LC 151/2024")
        self.assertEqual(summary["quorum"]["insuficiente"], 2)
        self.assertEqual(summary["quorum"]["insuficiente_aprovado"], 1)
        self.assertEqual(summary["quorum"]["dadosInvalidos"], 1)
        self.assertEqual(summary["quorum"]["desconhecido"], 1)

        ev_by_papel = {ev.papel: ev for ev in qa.evidencias}
        self.assertEqual(
            set(ev_by_papel.keys()),
            {
                "cat_norma_source_id",
                "cat_norma_urn",
                "cat_norma_tipo_sigla",
                "cat_norma_numero",
                "cat_norma_ano",
                "cat_norma_data",
                "cat_norma_materia_id",
                "votacao_sapl",
                "config_quorum",
            },
        )
        self.assertEqual(qa.extracao, "verificada_no_kernel")
        vote_ev = ev_by_papel["votacao_sapl"]
        cfg_ev = ev_by_papel["config_quorum"]
        self.assertEqual(vote_ev.tipo_fonte, "votacao_sapl")
        self.assertEqual(vote_ev.snapshot, "votacoes.json?id=7002")
        self.assertEqual(cfg_ev.tipo_fonte, "config_quorum")
        self.assertEqual(cfg_ev.snapshot, "quorum_config.json")
        cfg_parsed = json.loads(cfg_ev.trecho_exato)
        self.assertEqual(cfg_parsed["membros"], 13)
        self.assertEqual(cfg_parsed["regras_por_tipo"]["LC"], "maioriaAbsoluta")

        # Changing the vote counts must change the cited vote evidence and its hash.
        votacoes_alt = json.loads(json.dumps(votacoes))
        votacoes_alt[0]["numero_votos_sim"] = 5
        votacoes_alt[0]["numero_votos_nao"] = 6
        achados_alt, _ = analyze_corpus(
            [lc_fail_approved],
            {},
            quorum_config=quorum_config,
            votacoes=votacoes_alt,
        )
        vote_ev_alt = next(
            ev
            for a in achados_alt
            if a.categoria == "quorum_insuficiente"
            for ev in a.evidencias
            if ev.papel == "votacao_sapl"
        )
        self.assertNotEqual(vote_ev.sha256, vote_ev_alt.sha256)
        self.assertNotEqual(vote_ev.trecho_exato, vote_ev_alt.trecho_exato)

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            votacoes_path = root / "votacoes.json"
            save_votacoes_cache(votacoes, votacoes_path)
            resolved_json, resolved_rec = resolve_vote_evidence(votacoes_path, vote_ev)
            self.assertEqual(resolved_json, vote_ev.trecho_exato)
            self.assertEqual(resolved_rec["id"], 7002)
            self.assertEqual(resolved_rec["numero_votos_sim"], qa.payload["sim"])
            self.assertEqual(resolved_rec["numero_votos_nao"], qa.payload["nao"])
            self.assertEqual(
                resolved_rec["numero_votos_abstencoes"], qa.payload["abstencoes"]
            )

            out_dir = root / "resultados"
            write_results(achados, summary, out_dir)
            n = generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            self.assertEqual(n, 1)
            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("import BrLaw.Quorum", lean_code)
            self.assertIn("tipoFonte := .votacaoSapl", lean_code)
            self.assertIn("tipoFonte := .configQuorum", lean_code)
            self.assertIn("votacoes.json?id=7002", lean_code)
            self.assertIn(
                "BrLaw.Quorum.QuorumInsuficienteConfere",
                lean_code,
            )

            out_html = root / "docs" / "index.html"
            site_rows = generate_site(out_dir, out_html)
            self.assertEqual(site_rows, 1)
            site = _load_generated_site(out_html)
            self.assertIn("quorum_insuficiente", site["payload"]["categories"])
            self.assertEqual(
                site["payload"]["categories"]["quorum_insuficiente"][0],
                "Quórum insuficiente",
            )

    def _mk_meta(
        self, sid: int, data: str = "2024-06-15", ano: int = 2024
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

    def test_lc95_article_formatting(self) -> None:
        cases = [
            (
                "valid_transition_and_suffixes",
                "Art. 1º Um.\nArt. 8° Oito.\nArt. 9º Nove.\nArt. 9º-A Nove A.\nArt. 10. Dez.\nArt. 10-A. Dez A.\n",
                "2024-06-15",
                [],
            ),
            (
                "invalid_art9_and_art10_and_prefix",
                "Artigo 1º Um.\nArt. 9. Nove sem ordinal.\nArt. 9-A. Nove A sem ordinal.\nArt. 10º Dez com ordinal.\nArt. 10º-A Dez A com ordinal.\n",
                "2024-06-15",
                [
                    (1, False, True),
                    (9, True, False),
                    (9, True, False),
                    (10, True, True),
                    (10, True, True),
                ],
            ),
            (
                "suspect_ocr_o_skipped",
                "Art. 1o Um OCR.\nArt. 9o Nove OCR.\nArt. 10o Dez OCR.\nArt. 11 O. Cento e dez OCR.\n",
                "2024-06-15",
                [],
            ),
            (
                "pre_lc95_skipped",
                "Artigo 1º Um.\nArt. 9. Nove.\nArt. 10º Dez.\n",
                "1995-05-10",
                [],
            ),
        ]
        for name, text, data, expected in cases:
            with self.subTest(name=name):
                meta = self._mk_meta(700, data=data, ano=int(data[:4]))
                achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
                fmt_findings = [
                    a for a in achados if a.categoria == "formatacao_artigo_lc95"
                ]
                fmts = [
                    (
                        a.payload["numero"],
                        a.payload["usa_prefixo_art"],
                        a.payload["usa_ordinal"],
                    )
                    for a in fmt_findings
                ]
                self.assertEqual(fmts, expected)
                for a in fmt_findings:
                    self.assertEqual(a.extracao, "verificada_no_kernel")
                    self.assertEqual(
                        a.payload["data_sancao"], int(data.replace("-", ""))
                    )
                    self.assertEqual(
                        [ev.papel for ev in a.evidencias],
                        ["artigo_formatacao", "metadado_sancao"],
                    )
                    self.assertEqual(a.evidencias[0].tipo_fonte, "texto_extraido")
                    self.assertEqual(a.evidencias[1].tipo_fonte, "catalogo_sapl")
                    self.assertEqual(a.evidencias[1].ponteiro_json, "/data")
                    self.assertEqual(a.evidencias[1].trecho_exato, f'"data":"{data}"')

        # Bare "Art " without dot is unsupported by the strict Lean grammar -> stays nao_verificada.
        meta_bare = self._mk_meta(701, data="2024-06-15", ano=2024)
        bare_text = "Art 9. Nove sem ponto no prefixo.\n"
        achados_bare, summary_bare = analyze_corpus(
            [meta_bare], {meta_bare.urn: parse_norma_text(bare_text)}
        )
        bare_fmts = [a for a in achados_bare if a.categoria == "formatacao_artigo_lc95"]
        self.assertEqual(len(bare_fmts), 1)
        self.assertEqual(bare_fmts[0].extracao, "nao_verificada")
        self.assertEqual(
            [ev.papel for ev in bare_fmts[0].evidencias],
            ["artigo_formatacao", "metadado_sancao"],
        )
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(bare_fmts, summary_bare, out_dir)
            self.assertEqual(
                generate_lean(
                    out_dir / "achados.json", root, module_name="BareFallback"
                ),
                1,
            )
            lean_code = (root / "BrLaw" / "Achados" / "BareFallback.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", lean_code)
            self.assertIn(
                "BrLaw.Regras.formatacaoArtigoLC95Valida 9 true false = false",
                lean_code,
            )
            self.assertNotIn("BrLaw.Evidencia.ArtigoFormatacaoLC95Confere", lean_code)

        # Duplicate URN across distinct source_ids cannot prove text/metadata come from the same record.
        shared_urn = (
            "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;940"
        )
        meta_940 = NormaMeta(
            urn=shared_urn,
            source_id=940,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="940",
            ano=2024,
            data="2024-06-15",
            data_publicacao="2024-06-20",
            ementa="Registro 940",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/940",
            url_pdf=None,
        )
        meta_941 = NormaMeta(
            urn=shared_urn,
            source_id=941,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="940",
            ano=2024,
            data="2024-06-15",
            data_publicacao="2024-06-20",
            ementa="Registro 941",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/941",
            url_pdf=None,
        )
        # Simulates extract_corpus_texts overwriting URN-keyed text from source 940 with source 941.
        parsed_by_urn_dup = {
            shared_urn: parse_norma_text("Art. 1º Um.\nArt. 10. Dez.\n")
        }
        parsed_by_urn_dup[shared_urn] = parse_norma_text("Art. 1º Um.\nArt. 10º Dez.\n")
        dup_achados, dup_summary = analyze_corpus(
            [meta_940, meta_941], parsed_by_urn_dup
        )
        dup_fmts = [a for a in dup_achados if a.categoria == "formatacao_artigo_lc95"]
        self.assertEqual(len(dup_fmts), 2)
        for a in dup_fmts:
            self.assertEqual(a.extracao, "nao_verificada")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(dup_fmts, dup_summary, out_dir)
            self.assertEqual(
                generate_lean(
                    out_dir / "achados.json", root, module_name="DupUrnFallback"
                ),
                2,
            )
            lean_code = (root / "BrLaw" / "Achados" / "DupUrnFallback.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", lean_code)
            self.assertNotIn("BrLaw.Evidencia.ArtigoFormatacaoLC95Confere", lean_code)

    def test_lc95_article_gaps_vetoed_suffixes_and_duplicates(self) -> None:
        cases = [
            (
                "gap_detected",
                "Art. 1º Um.\nArt. 2º Dois.\nArt. 4º Quatro.\n",
                [(200, 400)],
            ),
            (
                "vetoed_slot_no_gap",
                "Art. 1º Um.\nArt. 2º (Vetado).\nArt. 3º Três.\n",
                [],
            ),
            (
                "suffix_insertion_no_gap",
                "Art. 1º Um.\nArt. 2º Dois.\nArt. 2º-A Dois A.\nArt. 3º Três.\n",
                [],
            ),
            (
                "ocr_placeholder_and_ellipsis_suppress_gap",
                "Art. 1º Um.\n...\nArt. 4º Quatro.\n",
                [],
            ),
            (
                "ocr_noise_suppressed_while_clean_gap_kept",
                "Art. 1º Um.\nArt. r Dois corrompido.\nArt. 3º Três.\n",
                [],
            ),
            (
                "consolidated_history_suppresses_gap",
                "Art. 1º Um. (Redação dada pela Lei nº 100/2020)\nArt. 3º Três.\n",
                [],
            ),
        ]
        for name, text, expected_gaps in cases:
            with self.subTest(name=name):
                meta = self._mk_meta(710)
                achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
                gaps = [
                    (a.payload["anterior"], a.payload["posterior"])
                    for a in achados
                    if a.categoria == "salto_numeracao_artigo"
                ]
                self.assertEqual(gaps, expected_gaps)

        # Split OCR noise from absence: clean gap must NOT be treated as OCR noise
        clean_gap = "Art. 1º Um.\nArt. 2º Dois.\nArt. 3º Três.\nArt. 5º Cinco.\n"
        self.assertFalse(has_ocr_noise(clean_gap))
        self.assertTrue(looks_like_bad_ocr(clean_gap))

    def test_lc95_lone_numbered_paragraph(self) -> None:
        cases = [
            (
                "lone_par1_flagged",
                "Art. 1º Caput.\n§ 1º Único parágrafo numerado.\nArt. 2º Vigência.\n",
                [100],
            ),
            (
                "paragrafo_unico_ok",
                "Art. 1º Caput.\nParágrafo único. Correto.\nArt. 2º Vigência.\n",
                [],
            ),
            (
                "surviving_par2_with_par1_revoked_ok",
                "Art. 1º Caput.\n§ 1º (Revogado).\n§ 2º Sobrevivente.\nArt. 2º Vigência.\n",
                [],
            ),
            (
                "two_active_paragraphs_ok",
                "Art. 1º Caput.\n§ 1º Primeiro.\n§ 2º Segundo.\n",
                [],
            ),
        ]
        for name, text, expected_arts in cases:
            with self.subTest(name=name):
                meta = self._mk_meta(720)
                achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
                lone = [
                    a.artigo
                    for a in achados
                    if a.categoria == "paragrafo_unico_numerado"
                ]
                self.assertEqual(lone, expected_arts)

    def test_wave1_feminine_paragraph_heading_and_inline_article_citation(
        self,
    ) -> None:
        from scripts.analyze import _decode_paragraph_heading_strict

        # Positive feminine ordinal headings (§ Nª + horizontal space + ASCII uppercase)
        self.assertEqual(
            _decode_paragraph_heading_strict(
                "§ 2ª A penalidade de multa será aplicada cumulativamente."
            ),
            200,
        )
        self.assertEqual(
            _decode_paragraph_heading_strict(
                "§ 2ª-A Para que as ações possam manter compatibilidade."
            ),
            201,
        )
        # Negative controls: references and non-sentence continuations must fail closed
        for rejected in (
            "§ 3ª da LRF",
            "§ 3ª DA LRF",
            "§ 2ª deste artigo",
            "§ 2ª DESTE artigo",
            "§ 2ª para fins desta lei",
            "§ 2ªA penalidade",
        ):
            with self.subTest(rejected=rejected):
                self.assertIsNone(_decode_paragraph_heading_strict(rejected))

        # Parser + verifier parity on § 2ª: parser extracts [100, 200, 400], attaches child
        # inciso I to § 2ª (not § 1º), and emits the genuine § 2ª -> § 4º gap.
        fem_gap_text = (
            "Art. 1º Primeiro artigo.\n"
            "Art. 2º Caput.\n"
            "§ 1º Primeiro parágrafo.\n"
            "§ 2ª A penalidade de multa será aplicada cumulativamente:\n"
            "I - inciso vinculado ao parágrafo segundo.\n"
            "§ 4º Quarto parágrafo.\n"
            "Art. 4º Vigência.\n"
        )
        meta_fem = self._mk_meta(721)
        parsed_fem = parse_norma_text(fem_gap_text)
        art2_occ = parsed_fem.artigo_ocorrencias[1]
        self.assertEqual([p.desig for p in art2_occ.paragrafos], [100, 200, 400])
        self.assertEqual([inc.desig for inc in art2_occ.paragrafos[0].incisos], [])
        self.assertEqual([inc.desig for inc in art2_occ.paragrafos[1].incisos], [100])
        self.assertEqual(art2_occ.paragrafos[1].incisos[0].parent_paragrafo, 200)
        achados_fem, _ = analyze_corpus([meta_fem], {meta_fem.urn: parsed_fem})
        self.assertEqual(
            [a for a in achados_fem if a.categoria == "paragrafo_unico_numerado"],
            [],
        )
        par_gaps_fem = [
            (a.payload["anterior"], a.payload["posterior"], a.extracao)
            for a in achados_fem
            if a.categoria == "salto_numeracao_paragrafo"
        ]
        self.assertEqual(par_gaps_fem, [(200, 400, "verificada_no_kernel")])
        art_gaps_fem = [
            a for a in achados_fem if a.categoria == "salto_numeracao_artigo"
        ]
        self.assertEqual(len(art_gaps_fem), 1)
        self.assertEqual(
            (art_gaps_fem[0].payload["anterior"], art_gaps_fem[0].payload["posterior"]),
            (200, 400),
        )
        self.assertEqual(art_gaps_fem[0].extracao, "verificada_no_kernel")

        # Inline wrapped citation (LDO Art. 33 pattern) must not create a fake Art. 37,
        # truncate Art. 3º's body (subsequent § 2º must stay attached to Art. 3º),
        # or emit a false salto_numeracao_artigo.
        ldo_text = (
            "Art. 1º Primeiro artigo.\n"
            "Art. 2º Segundo artigo.\n"
            "Art. 3º A revisão geral anual observará o disposto no\n"
            "Art. 37, X, da Constituição Federal.\n"
            "§ 1º Primeiro parágrafo do Art. 3º.\n"
            "§ 2º Segundo parágrafo após citação embrulhada.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        meta_ldo = self._mk_meta(722)
        parsed_ldo = parse_norma_text(ldo_text)
        self.assertEqual([a.desig for a in parsed_ldo.artigos], [100, 200, 300, 400])
        self.assertEqual(
            [p.desig for p in parsed_ldo.artigo_ocorrencias[2].paragrafos],
            [100, 200],
        )
        achados_ldo, _ = analyze_corpus([meta_ldo], {meta_ldo.urn: parsed_ldo})
        self.assertEqual(
            [a for a in achados_ldo if a.categoria == "salto_numeracao_artigo"],
            [],
        )

    def test_wave1_fallback_counterevidence_gating_and_controls(self) -> None:
        # 1) Baseline-preservation gating: counterevidence screens only nao_verificada
        # fallbacks, leaving accepted physical-line structural slices (and frozen baseline
        # IDs) unchanged. An indented starting heading still sees same-line mid-line text.
        short_midline_art = (
            "    Art. 1º Primeiro artigo;  Art. 2º Segundo artigo.\n"
            "Art. 3º Terceiro artigo.\n"
            "Art. 4º Quarto artigo.\n"
        )
        meta_short = self._mk_meta(723)
        achados_short, _ = analyze_corpus(
            [meta_short], {meta_short.urn: parse_norma_text(short_midline_art)}
        )
        short_gaps = [
            a for a in achados_short if a.categoria == "salto_numeracao_artigo"
        ]
        self.assertEqual(len(short_gaps), 1)
        self.assertEqual(short_gaps[0].extracao, "verificada_no_kernel")

        filler = (
            "Texto administrativo extenso para exceder o limite do recorte estrutural. "
            * 130
        )
        long_midline_art = (
            f"    Art. 1º Primeiro artigo;  Art. 2º Segundo artigo {filler}\n"
            "Art. 3º Terceiro artigo.\n"
            "Art. 4º Quarto artigo.\n"
        )
        meta_long = self._mk_meta(724)
        achados_long, _ = analyze_corpus(
            [meta_long], {meta_long.urn: parse_norma_text(long_midline_art)}
        )
        self.assertEqual(
            [a for a in achados_long if a.categoria == "salto_numeracao_artigo"],
            [],
        )

        # 2) Clean over-budget fallback with NO counterevidence must stay live as nao_verificada.
        long_clean_art = (
            f"Art. 1º Primeiro artigo {filler}\n"
            "Art. 3º Terceiro artigo.\n"
            "Art. 4º Quarto artigo.\n"
        )
        meta_clean = self._mk_meta(725)
        achados_clean, _ = analyze_corpus(
            [meta_clean], {meta_clean.urn: parse_norma_text(long_clean_art)}
        )
        clean_gaps = [
            a for a in achados_clean if a.categoria == "salto_numeracao_artigo"
        ]
        self.assertEqual(len(clean_gaps), 1)
        self.assertEqual(clean_gaps[0].extracao, "nao_verificada")

        # 3) Negative controls: inline citations (including double-space mid-line "nos termos do  Art. 2º-A desta Lei")
        # and operative prose in the next article ("documento ilegível") must NOT suppress genuine fallbacks.
        negative_control_cases = [
            (
                "midline_inline_citation_with_double_space",
                "salto_numeracao_artigo",
                f"Art. 1º Primeiro artigo nos termos do  Art. 2º-A desta Lei {filler}\n"
                "Art. 3º Terceiro artigo.\n"
                "Art. 4º Quarto artigo.\n",
            ),
            (
                "closing_article_operative_prose_ilegivel",
                "paragrafo_unico_numerado",
                f"Art. 1º Caput {filler}\n"
                "§ 1º Único parágrafo.\n"
                "Art. 2º É vedada a apresentação de documento ilegível.\n",
            ),
            (
                "midline_paragraph_absent_control",
                "salto_numeracao_paragrafo",
                "Art. 1º Caput.\n"
                "§ 1º Primeiro.\n"
                "§ 2º Segundo.\n"
                f"§ 3º Terceiro {filler}\n"
                "§ 5º Quinto.\n",
            ),
        ]
        for idx, (name, cat, text) in enumerate(negative_control_cases, start=726):
            with self.subTest(control=name):
                meta_ctrl = self._mk_meta(idx)
                achados_ctrl, _ = analyze_corpus(
                    [meta_ctrl], {meta_ctrl.urn: parse_norma_text(text)}
                )
                matched = [a for a in achados_ctrl if a.categoria == cat]
                self.assertEqual(len(matched), 1)
                self.assertEqual(matched[0].extracao, "nao_verificada")

        # 4) Occurrence-local repeated sibling gap pair: two (II -> IV) pairs in one scope,
        # both over-budget (nao_verificada); first has OCR counterevidence ("Il -"), second
        # does not -> only the second stays live.
        repeated_pair_text = (
            "Art. 1º Caput:\n"
            "I - um;\n"
            f"II - dois A {filler};\n"
            "Il - três A com OCR;\n"
            "IV - quatro A;\n"
            "IV - quatro A bis;\n"
            "II - dois B pre;\n"
            f"II - dois B {filler};\n"
            "IV - quatro B.\n"
        )
        meta_rep = self._mk_meta(731)
        achados_rep, _ = analyze_corpus(
            [meta_rep], {meta_rep.urn: parse_norma_text(repeated_pair_text)}
        )
        rep_gaps = [a for a in achados_rep if a.categoria == "salto_numeracao_inciso"]
        self.assertEqual(len(rep_gaps), 1)
        self.assertEqual(
            (rep_gaps[0].payload["anterior"], rep_gaps[0].payload["posterior"]),
            (200, 400),
        )
        self.assertEqual(rep_gaps[0].extracao, "nao_verificada")
        self.assertIn("dois B", rep_gaps[0].evidencias[0].trecho_exato)

        # 5) Positive counterevidence patterns on nao_verificada fallbacks:
        suppressed_cases = [
            (
                "ocr_lowercase_l_inciso",
                "salto_numeracao_inciso",
                "Art. 1º Caput:\nI - primeiro;\nIl - segundo com OCR;\nIII - terceiro.\n",
            ),
            (
                "midline_paragraph_indented",
                "salto_numeracao_paragrafo",
                "Art. 1º Caput.\n"
                "§ 1º Primeiro.\n"
                "§ 2º Segundo.\n"
                f"    § 3º Terceiro;  § 4º Quarto parágrafo {filler}\n"
                "§ 5º Quinto.\n",
            ),
            (
                "inciso_stroke_merge_iii",
                "salto_numeracao_inciso",
                f"Art. 1º Caput:\nI - um;\nII - dois {filler};\nIl - três com fusão OCR;\nIV - quatro.\n",
            ),
            (
                "alinea_paren_dot",
                "salto_numeracao_alinea",
                f"Art. 1º Caput:\nI - inciso:\na) um;\nb) dois;\nc) três {filler};\nd). quatro com ponto;\ne) cinco.\n",
            ),
            (
                "closing_boundary_elided_heading_lone_par",
                "paragrafo_unico_numerado",
                f"Art. 76. Caput {filler}\n§ 1º Primeiro parágrafo.\nArt. 79 - ...\n",
            ),
        ]
        for idx, (name, cat, text) in enumerate(suppressed_cases, start=732):
            with self.subTest(name=name):
                meta_case = self._mk_meta(idx)
                achados_case, _ = analyze_corpus(
                    [meta_case], {meta_case.urn: parse_norma_text(text)}
                )
                self.assertEqual(
                    [a for a in achados_case if a.categoria == cat],
                    [],
                )

    def test_salto_numeracao_artigo_suppresses_ocr_corrupted_article_labels_but_keeps_genuine_gaps(
        self,
    ) -> None:
        text = (
            "Art. 1º O servidor terá direito ao vencimento básico mensal.\n"
            "Ап. 2\n"
            "O vencimento será pago até o quinto dia útil.\n"
            "Art. 3º Fica assegurado o adicional por tempo de serviço.\n"
            "Ar. 4º O adicional será calculado sobre o vencimento básico.\n"
            "Art. 5º O auxílio-transporte observará o regulamento vigente.\n"
            "An. 6\n"
            "A concessão dependerá de requerimento formal.\n"
            "Art. 7º As férias serão gozadas em período contínuo.\n"
            "Art, 8º O período aquisitivo corresponde a doze meses.\n"
            "Art. 9º Aplica-se o disposto no\n"
            "Ar. 10 desta Lei para fins de controle interno.\n"
            "Art. 11. Esta Lei entra em vigor na data de sua publicação.\n"
        )
        meta = self._mk_meta(740)
        achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
        art_gaps = [a for a in achados if a.categoria == "salto_numeracao_artigo"]
        self.assertEqual(len(art_gaps), 1)
        self.assertEqual(
            (art_gaps[0].payload["anterior"], art_gaps[0].payload["posterior"]),
            (900, 1100),
        )
        self.assertEqual(art_gaps[0].extracao, "verificada_no_kernel")

    def test_lc95_child_scopes_paragraphs_incisos_alineas_and_orphans(self) -> None:
        # Distinct parents reuse labels without colliding; orphan alíneas do not attach to prior inciso;
        # duplicate article occurrences stay separate; noncanonical Roman incisos rejected.
        text = """
Art. 1º Primeiro artigo:
I - inciso um;
a) alínea a;
b) alínea b;
b) alínea b duplicada;
d) alínea d com salto;
II - inciso dois;
II - inciso dois duplicado;
IV - inciso quatro com salto.
§ 1º Primeiro parágrafo:
a) alínea órfã antes de inciso não deve anexar ao inciso IV do caput;
I - inciso um do parágrafo;
II-A - inciso dois A (sufixo não gera salto);
III - inciso três do parágrafo.
§ 1º Primeiro parágrafo duplicado.
§ 3º Terceiro parágrafo com salto.
Art. 2º Primeiro Art. 2º:
I - inciso um;
II - inciso dois.
Art. 2º Segundo Art. 2º (não mesclar filhos com o primeiro):
I - inciso um do segundo Art. 2º;
II - inciso dois do segundo Art. 2º.
Art. 3º Inciso romano não canônico:
I - primeiro;
IIII - inválido;
III - terceiro.
"""
        meta = self._mk_meta(730)
        parsed = parse_norma_text(text)

        # Verify orphan alínea did NOT attach to Art. 1º caput inciso IV
        art1_occ = parsed.artigo_ocorrencias[0]
        self.assertEqual(art1_occ.incisos[-1].desig, 400)
        self.assertEqual(art1_occ.incisos[-1].alineas, [])

        # Verify Art. 3º rejected IIII and flagged unparsed inciso
        art3_occ = parsed.artigo_ocorrencias[-1]
        self.assertEqual([i.desig for i in art3_occ.incisos], [100, 300])
        self.assertTrue(art3_occ.has_unparsed_inciso)

        achados, summary = analyze_corpus([meta], {meta.urn: parsed})
        by_cat: dict[str, list] = {}
        for a in achados:
            by_cat.setdefault(a.categoria, []).append(a)

        self.assertIn("numeracao_duplicada", by_cat)
        self.assertEqual(len(by_cat.get("paragrafo_duplicado", [])), 1)
        self.assertEqual(len(by_cat.get("salto_numeracao_paragrafo", [])), 1)
        # Only Art. 1º caput has duplicate/gap incisos; Art. 1º § 1º (I, II-A, III), Art. 2º occurrences,
        # and Art. 3º (unparsed IIII) must not produce false findings.
        self.assertEqual(len(by_cat.get("inciso_duplicado", [])), 1)
        self.assertEqual(len(by_cat.get("salto_numeracao_inciso", [])), 1)
        self.assertEqual(len(by_cat.get("alinea_duplicada", [])), 1)
        self.assertEqual(len(by_cat.get("salto_numeracao_alinea", [])), 1)

        # End-to-end JSON -> Lean -> dashboard verification for all new categories,
        # including a wrapped article heading ("Artigo\n7º") that must stay on one Lean comment line.
        full_text = (
            text
            + "\nArt. 4. Artigo 4 sem ordinal.\n"
            + "§ 1º Único parágrafo numerado.\n"
            + "Art. 6º Salto de artigo.\n"
            + "Artigo\n7º Cabeçalho quebrado em duas linhas.\n"
        )
        meta_full = self._mk_meta(731)
        achados_full, summary_full = analyze_corpus(
            [meta_full], {meta_full.urn: parse_norma_text(full_text)}
        )
        expected_new_cats = {
            "formatacao_artigo_lc95",
            "salto_numeracao_artigo",
            "paragrafo_unico_numerado",
            "paragrafo_duplicado",
            "salto_numeracao_paragrafo",
            "inciso_duplicado",
            "salto_numeracao_inciso",
            "alinea_duplicada",
            "salto_numeracao_alinea",
        }
        found_cats = {a.categoria for a in achados_full}
        self.assertTrue(
            expected_new_cats.issubset(found_cats),
            f"Missing: {expected_new_cats - found_cats}",
        )
        for cat in expected_new_cats:
            self.assertIn(cat, CATEGORY_META)
        for a in achados_full:
            self.assertNotIn("\n", a.detalhe)
        wrapped_fmts = [
            a for a in achados_full if a.categoria == "formatacao_artigo_lc95"
        ]
        self.assertEqual(len(wrapped_fmts), 2)
        for a in wrapped_fmts:
            self.assertEqual(a.extracao, "verificada_no_kernel")
            self.assertEqual(
                [ev.papel for ev in a.evidencias],
                ["artigo_formatacao", "metadado_sancao"],
            )
            self.assertEqual(a.evidencias[1].trecho_exato, '"data":"2024-06-15"')
        self.assertTrue(
            any(
                a.evidencias[0].trecho_exato.startswith("Artigo\n7º")
                for a in wrapped_fmts
            )
        )

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(achados_full, summary_full, out_dir)
            n = generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            self.assertEqual(n, len(achados_full))
            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("BrLaw.Evidencia.ArtigoFormatacaoLC95Confere", lean_code)
            self.assertIn("BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere", lean_code)
            self.assertIn("BrLaw.Evidencia.DuplicadoExtraidoConfere", lean_code)
            self.assertIn("BrLaw.Evidencia.SaltoExtraidoConfere", lean_code)
            self.assertIn("Artigo 7º", lean_code)
            self.assertEqual(
                len(re.findall(r"^theorem ", lean_code, re.MULTILINE)),
                len(achados_full),
            )
            self.assertIn("decide +kernel", lean_code)
            self.assertNotIn("native_decide", lean_code)
            self.assertNotIn("sorry", lean_code)
            self.assertNotIn("axiom ", lean_code)
            for line in lean_code.splitlines():
                stripped = line.strip()
                if not stripped:
                    continue
                self.assertFalse(
                    stripped.startswith("7º"),
                    f"Wrapped heading escaped Lean comment: {line!r}",
                )

            out_html = root / "docs" / "index.html"
            site_rows = generate_site(out_dir, out_html)
            self.assertEqual(site_rows, len(achados_full))
            site = _load_generated_site(out_html)
            for cat in expected_new_cats:
                self.assertIn(cat, site["payload"]["categories"])

    def test_lc95_spaced_paragraph_suffix(self) -> None:
        text = (
            "Art. 1º Disposição principal.\n"
            "§ 1º Primeiro.\n"
            "§ 1º - A Acrescido.\n"
            "§ 2º Segundo.\n"
        )
        parsed = parse_norma_text(text)
        self.assertEqual(parsed.artigos[0].paragrafos, [100, 101, 200])
        self.assertEqual(
            [p.desig for p in parsed.artigo_ocorrencias[0].paragrafos], [100, 101, 200]
        )

        meta = self._mk_meta(732)
        achados, _ = analyze_corpus([meta], {meta.urn: parsed})
        cats = [a.categoria for a in achados]
        self.assertNotIn("paragrafo_duplicado", cats)
        self.assertNotIn("salto_numeracao_paragrafo", cats)

    def test_lc95_mixed_case_roman_inciso_recovery(self) -> None:
        text = (
            "Art. 1º Incisos no caput:\n"
            "I - um;\n"
            "II - dois;\n"
            "III - tres;\n"
            "IV - quatro;\n"
            "V - cinco;\n"
            "VI - seis;\n"
            "VII - sete;\n"
            "VIII - oito;\n"
            "Ix - nove com erro de caixa;\n"
            "X - dez;\n"
            "XII - doze com salto real.\n"
            "Art. 2º Inciso minusculo de uma letra:\n"
            "I - um;\n"
            "II - dois;\n"
            "III - tres;\n"
            "IV - quatro;\n"
            "V - cinco;\n"
            "VI - seis;\n"
            "VII - sete;\n"
            "VIII - oito;\n"
            "IX - nove;\n"
            "x - dez minusculo;\n"
            "XI - onze.\n"
            "Art. 3º Sequencia mista dentro de paragrafo:\n"
            "§ 1º Disposicao do paragrafo:\n"
            "I - um;\n"
            "II - dois;\n"
            "III - tres;\n"
            "IV - quatro;\n"
            "V - cinco;\n"
            "VI - seis;\n"
            "ViI - sete;\n"
            "ViII - oito;\n"
            "Ix. nove com ponto;\n"
            "X - dez;\n"
            "XI - onze;\n"
            "XII - doze;\n"
            "XiII - treze;\n"
            "XIV - quatorze.\n"
        )
        parsed = parse_norma_text(text)

        art1 = parsed.artigo_ocorrencias[0]
        self.assertEqual(
            [i.desig for i in art1.incisos],
            [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1200],
        )
        self.assertEqual(art1.incisos[8].raw_head, "Ix -")
        self.assertFalse(art1.has_unparsed_inciso)

        art2 = parsed.artigo_ocorrencias[1]
        self.assertEqual(
            [i.desig for i in art2.incisos],
            [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1100],
        )
        self.assertEqual(art2.incisos[9].raw_head, "x -")
        self.assertFalse(art2.has_unparsed_inciso)

        par1 = parsed.artigo_ocorrencias[2].paragrafos[0]
        self.assertEqual(
            [i.desig for i in par1.incisos],
            [n * 100 for n in range(1, 15)],
        )
        self.assertEqual(par1.incisos[6].raw_head, "ViI -")
        self.assertEqual(par1.incisos[7].raw_head, "ViII -")
        self.assertEqual(par1.incisos[8].raw_head, "Ix.")
        self.assertEqual(par1.incisos[12].raw_head, "XiII -")
        self.assertFalse(par1.has_unparsed_inciso)

        meta = self._mk_meta(733)
        achados, _ = analyze_corpus([meta], {meta.urn: parsed})
        gaps = [a for a in achados if a.categoria == "salto_numeracao_inciso"]
        self.assertEqual(len(gaps), 1)
        self.assertIn("Art. 1", gaps[0].detalhe)
        self.assertIn("XI", gaps[0].detalhe)
        self.assertNotIn("IX", gaps[0].detalhe)

    def test_lc95_mixed_case_roman_inciso_negative_cases(self) -> None:
        text = (
            "Art. 1º Alineas e prosa fora de sequencia:\n"
            "VIII - oito:\n"
            "a) alinea a;\n"
            "b) alinea b;\n"
            "c) alinea c;\n"
            "d) alinea d;\n"
            "i) alinea i;\n"
            "v) alinea v;\n"
            "x) alinea x.\n"
            "Vi - o texto comum nao e inciso.\n"
            "Li - outro texto comum.\n"
            "Ci - mais texto comum.\n"
            "X - dez.\n"
            "Art. 2º Referencia quebrada e fronteira de paragrafo:\n"
            "VIII - conforme inciso\n"
            "Ix - citado na linha anterior;\n"
            "X - dez.\n"
            "§ 1º Novo paragrafo:\n"
            "Ix - nao deve atravessar fronteira de paragrafo;\n"
            "X - dez.\n"
            "Art. 3º Nao canonicos, sufixados, parciais e ponto em letra unica:\n"
            "I - um;\n"
            "Il - nao e dois;\n"
            "III - tres;\n"
            "iiII - nao e quatro;\n"
            "V - cinco;\n"
            "VIII - oito;\n"
            "Ix-A - sufixado nao recupera;\n"
            "X - dez;\n"
            "IX - nove;\n"
            "x. ponto em letra unica nao recupera;\n"
            "XI - onze;\n"
            "XII - doze;\n"
            "XiII - parcial sem quatorze nao recupera;\n"
            "XV - quinze.\n"
            "Art. 4º Maiusculo malformado bloqueia ponte e legado permanece intacto:\n"
            "I - um;\n"
            "II-A - dois A;\n"
            "III - tres;\n"
            "IV. quatro com ponto;\n"
            "V) cinco com parentese;\n"
            "IIII - malformado maiusculo;\n"
            "ViI - sete nao pode cruzar malformado;\n"
            "VIII - oito.\n"
            "Art. 5º Prosa ambigua exatamente na lacuna romana:\n"
            "V - inciso anterior;\n"
            "Vi - em consulta ao processo - que a medida era necessaria.\n"
            "VII - inciso posterior;\n"
            "L - cinquenta;\n"
            "Li - o relatorio anexo.\n"
            "LII - cinquenta e dois;\n"
            "C - cem;\n"
            "Ci - ciencia do fato.\n"
            "CII - cento e dois;\n"
            "D - quinhentos;\n"
            "Di - diante do exposto.\n"
            "DII - quinhentos e dois;\n"
            "M - mil;\n"
            "Mi - ministerio publico.\n"
            "MII - mil e dois.\n"
        )
        parsed = parse_norma_text(text)

        art1 = parsed.artigo_ocorrencias[0]
        self.assertEqual([i.desig for i in art1.incisos], [800, 1000])
        self.assertEqual(
            [a.desig for a in art1.incisos[0].alineas],
            [100, 200, 300, 400, 900, 2200, 2400],
        )
        self.assertFalse(art1.has_unparsed_inciso)

        art2 = parsed.artigo_ocorrencias[1]
        self.assertEqual([i.desig for i in art2.incisos], [800, 1000])
        self.assertEqual([i.desig for i in art2.paragrafos[0].incisos], [1000])
        self.assertFalse(art2.has_unparsed_inciso)
        self.assertFalse(art2.paragrafos[0].has_unparsed_inciso)

        art3 = parsed.artigo_ocorrencias[2]
        self.assertEqual(
            [i.desig for i in art3.incisos],
            [100, 300, 500, 800, 1000, 900, 1100, 1200, 1500],
        )
        self.assertFalse(art3.has_unparsed_inciso)

        art4 = parsed.artigo_ocorrencias[3]
        self.assertEqual(
            [i.desig for i in art4.incisos], [100, 201, 300, 400, 500, 800]
        )
        self.assertTrue(art4.has_unparsed_inciso)

        art5 = parsed.artigo_ocorrencias[4]
        self.assertEqual(
            [i.desig for i in art5.incisos],
            [500, 700, 5000, 5200, 10000, 10200, 50000, 50200, 100000, 100200],
        )
        self.assertFalse(art5.has_unparsed_inciso)

    def test_lc95_mixed_case_roman_inciso_fine_range_ownership(self) -> None:
        text = (
            "Art. 1º Penalidades:\n"
            "VIII - advertencia;\n"
            "Ix - multa de R$ 100,00 a R$ 500,00;\n"
            "X - multa de R$ 600,00 a R$ 900,00.\n"
            "§ 1º No paragrafo:\n"
            "VIII - advertencia;\n"
            "Ix - multa de 10 a 20 UFM;\n"
            "X - suspensao.\n"
            "Art. 2º Paragrafo malformado redefine dono da faixa:\n"
            "§ 1º Primeiro paragrafo:\n"
            "I - advertencia.\n"
            "§ a Paragrafo malformado:\n"
            "VIII - advertencia;\n"
            "Ix - multa de R$ 100,00 a R$ 500,00;\n"
            "X - suspensao.\n"
        )
        parsed = parse_norma_text(text)
        self.assertEqual(len(parsed.faixas_multa), 4)
        r0, r1, r2, r3 = parsed.faixas_multa
        self.assertEqual((r0.artigo, r0.paragrafo, r0.inciso), (100, 0, 900))
        self.assertEqual((r0.min_value, r0.max_value, r0.unit), (10000, 50000, "BRL"))
        self.assertEqual((r1.artigo, r1.paragrafo, r1.inciso), (100, 0, 1000))
        self.assertEqual((r1.min_value, r1.max_value, r1.unit), (60000, 90000, "BRL"))
        self.assertEqual((r2.artigo, r2.paragrafo, r2.inciso), (100, 100, 900))
        self.assertEqual((r2.min_value, r2.max_value, r2.unit), (1000, 2000, "UFM"))

        art2 = parsed.artigo_ocorrencias[1]
        self.assertEqual([i.desig for i in art2.paragrafos[0].incisos], [100])
        recovered_ix = next(i for i in art2.incisos if i.desig == 900)
        self.assertEqual(
            (r3.artigo, r3.paragrafo, r3.inciso),
            (
                recovered_ix.parent_artigo,
                recovered_ix.parent_paragrafo,
                recovered_ix.desig,
            ),
        )
        self.assertEqual((r3.artigo, r3.paragrafo, r3.inciso), (200, 0, 900))

    def test_displaced_dash_inciso_guard_positive_cases(self) -> None:
        # Synthetic Art. 8 (Missal RES 9/2026): VI -> VIII with page furniture, form feed,
        # displaced VII dash, and blank lines after the dash.
        art8_text = (
            "Art. 8° Compete à Mesa Diretora:\n"
            "I - coordenar o procedimento de avaliação;\n"
            "II - estabelecer cronograma;\n"
            "III - acompanhar as etapas;\n"
            "IV - deliberar sobre pedidos;\n"
            "V - encaminhar relatórios;\n"
            "VI       -   assegurar o registro formal das avaliações realizadas;\n"
            "\n\n\n"
            "              Fone/whats: (45) 3244-1183 I e-mail: contato@camara.pr.gov.br\n"
            "                               Rua Marechal Floriano Peixoto, nº 50\n"
            "                           Centro I Missal I Paraná | CEP 85.736-023\n"
            "\f                               Câmara Municipal de Missal\n"
            "                                                       www.missal.pr.leg.br\n"
            "                    012-63\n"
            "         MISSA\n\n\n"
            "VII   determinar a divulgação dos resultados no Portal Institucional da Câmara\n"
            "         -\n"
            "\n\n\n\n"
            "Municipal; e\n"
            "VIII      -   adotar     as   providências administrativas necessárias à execução desta.\n"
        )
        # Synthetic Art. 12 (Missal RES 9/2026): V -> VIII with two displaced markers VI and VII.
        art12_text = (
            "Art. 12. Compete à Comissão responsável:\n"
            "I - analisar a norma selecionada;\n"
            "II - aplicar os critérios de avaliação;\n"
            "III - ouvir os interessados;\n"
            "IV - consolidar os dados;\n"
            "V- avaliar a efetividade e os resultados da norma, quando aplicável;\n\n"
            "VI    solicitar informações aos órgãos e entidades responsáveis pela execução da\n"
            "      -\n"
            "\n\n\n\n"
            "política pública relacionada à norma;\n"
            "VII   registrar a metodologia, os critérios, o universo ou amostra analisada e os\n"
            "         -\n"
            "\n\n\n\n"
            "resultados obtidos;\n\n"
            "VIII      -   elaborar o respectivo relatório; e\n"
            "IX - encaminhar o relatório à Mesa Diretora.\n"
        )
        # CRLF + alternate dashes (– and —) + form feed before the pair inside a paragraph scope.
        crlf_text = (
            "Art. 1º Disposições:\r\n"
            "§ 1º No parágrafo:\r\n"
            "I - primeiro;\r\n"
            "II - segundo;\r\n"
            "\fIII   terceiro com travessão curto\r\n"
            "      –\r\n"
            "IV   quarto com travessão longo\r\n"
            "   —   \r\n"
            "V - quinto.\r\n"
            "Art. 2º Lista normal inalterada:\r\n"
            "I - um;\r\n"
            "II - dois;\r\n"
            "III - três.\r\n"
        )

        parsed8 = parse_norma_text(art8_text)
        occ8 = parsed8.artigo_ocorrencias[0]
        # parse_norma_text remains unchanged and strict mirror still accepts the raw quote.
        self.assertEqual(
            [i.desig for i in occ8.incisos], [100, 200, 300, 400, 500, 600, 800]
        )
        quote8 = art8_text[occ8.incisos[5].span.inicio : occ8.incisos[6].span.fim]
        self.assertTrue(verify_salto_recorte_strict(quote8, "inciso", 600, 800))

        parsed12 = parse_norma_text(art12_text)
        occ12 = parsed12.artigo_ocorrencias[0]
        self.assertEqual(
            [i.desig for i in occ12.incisos], [100, 200, 300, 400, 500, 800, 900]
        )
        quote12 = art12_text[occ12.incisos[4].span.inicio : occ12.incisos[5].span.fim]
        self.assertTrue(verify_salto_recorte_strict(quote12, "inciso", 500, 800))

        parsed_crlf = parse_norma_text(crlf_text)
        self.assertEqual(
            [i.desig for i in parsed_crlf.artigo_ocorrencias[0].paragrafos[0].incisos],
            [100, 200, 500],
        )
        self.assertEqual(
            [i.desig for i in parsed_crlf.artigo_ocorrencias[1].incisos],
            [100, 200, 300],
        )

        for norm_id, parsed in (
            (8820, parsed8),
            (8821, parsed12),
            (8822, parsed_crlf),
        ):
            meta = self._mk_meta(norm_id)
            achados, _ = analyze_corpus([meta], {meta.urn: parsed})
            gaps = [a for a in achados if a.categoria == "salto_numeracao_inciso"]
            self.assertEqual(gaps, [], f"unexpected inciso gap for norm {norm_id}")

    def test_displaced_dash_inciso_guard_negative_cases(self) -> None:
        def _inciso_gaps(text: str, norm_id: int) -> list[tuple[int, int, str]]:
            meta = self._mk_meta(norm_id)
            achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
            return [
                (a.payload["anterior"], a.payload["posterior"], a.extracao)
                for a in achados
                if a.categoria == "salto_numeracao_inciso"
            ]

        prefix_vi = (
            "Art. 1º Lista:\n"
            "I - um;\nII - dois;\nIII - três;\nIV - quatro;\nV - cinco;\nVI - seis;\n"
        )
        prefix_v = (
            "Art. 1º Lista:\n"
            "I - um;\nII - dois;\nIII - três;\nIV - quatro;\nV - cinco;\n"
        )

        cases: list[tuple[str, str, tuple[int, int]]] = [
            (
                "genuine_skip_with_roman_prose",
                prefix_vi
                + "VII determinações gerais sem traço isolado na linha seguinte;\n"
                + "VIII - oito.\n",
                (600, 800),
            ),
            (
                "dash_across_form_feed_on_dash_line",
                prefix_vi + "VII   determinar divulgação\n\f      -\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "dash_across_form_feed_end_of_clause",
                prefix_vi + "VII   determinar divulgação\f\n      -\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "dash_across_intervening_blank_line",
                prefix_vi + "VII   determinar divulgação\n\n      -\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "dash_across_intervening_text_line",
                prefix_vi
                + "VII   determinar divulgação\ncontinua na linha seguinte;\n      -\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "wrapped_citation",
                "Art. 1º Lista:\n"
                "I - um;\nII - dois;\nIII - três;\nIV - quatro;\nV - cinco;\n"
                "VI - conforme o inciso\n"
                "VII   da Lei Orgânica Municipal\n"
                "      -\n"
                "VIII - oito.\n",
                (600, 800),
            ),
            (
                "quoted_candidate",
                prefix_vi + '"VII   determinar divulgação"\n      -\nVIII - oito.\n',
                (600, 800),
            ),
            (
                "duplicate_ordinal",
                prefix_vi
                + "VII   primeiro sete\n      -\n"
                + "VII   segundo sete\n      -\n"
                + "VIII - oito.\n",
                (600, 800),
            ),
            (
                "out_of_order_ordinals",
                prefix_v
                + "VII   sete antes de seis\n      -\n"
                + "VI    seis depois de sete\n      -\n"
                + "VIII - oito.\n",
                (500, 800),
            ),
            (
                "partial_run_v_to_viii_only_vi",
                prefix_v + "VI    somente seis deslocado\n      -\n" + "VIII - oito.\n",
                (500, 800),
            ),
            (
                "unparsed_ocr_paragraph_boundary",
                prefix_vi
                + "$ 1º Novo parágrafo com ruído de OCR:\n"
                + "VII   determinar divulgação\n"
                + "      -\n"
                + "VIII - oito.\n",
                (600, 800),
            ),
            (
                "unparsed_article_boundary",
                prefix_vi
                + "Ar. 2º Outro artigo com ruído de OCR:\n"
                + "VII   determinar divulgação\n"
                + "      -\n"
                + "VIII - oito.\n",
                (600, 800),
            ),
            (
                "numeral_only_multiline_layout",
                prefix_vi + "VII\n      -\ndeterminar divulgação;\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "suffixed_roman_not_unsuffixed",
                prefix_vi + "VII-A   determinar divulgação\n      -\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "unicode_minus_u2212_not_supported",
                prefix_vi + "VII   determinar divulgação\n      \u2212\nVIII - oito.\n",
                (600, 800),
            ),
            (
                "doubled_dash_not_supported",
                prefix_vi + "VII   determinar divulgação\n      --\nVIII - oito.\n",
                (600, 800),
            ),
        ]

        for idx, (label, text, expected_pair) in enumerate(cases):
            with self.subTest(case=label):
                gaps = _inciso_gaps(text, 8830 + idx)
                self.assertEqual(len(gaps), 1, f"{label}: got {gaps}")
                self.assertEqual((gaps[0][0], gaps[0][1]), expected_pair)

        # Direct helper checks for explicit parent/truncation boundaries between anchors.
        for label, middle in (
            ("explicit_paragraph_heading", "§ 1º Outro parágrafo:\n"),
            ("explicit_paragrafo_unico", "Parágrafo único. Outro parágrafo:\n"),
            ("explicit_article_heading", "Art. 9º Outro artigo:\n"),
            ("truncation_ellipsis", "...\n"),
            ("amendment_seguinte_redacao", "passa a vigorar com a seguinte redação:\n"),
            ("norm_end_anexo", "ANEXO I\n"),
        ):
            with self.subTest(direct_boundary=label):
                raw = (
                    "VI - seis;\n"
                    + middle
                    + "VII   determinar divulgação\n      -\n"
                    + "VIII - oito.\n"
                )
                s_vi = raw.index("VI - seis;")
                s_viii = raw.index("VIII - oito.")
                span_vi = TextSpan(
                    trecho_exato="VI - seis;",
                    inicio=s_vi,
                    fim=s_vi + len("VI - seis;"),
                    linha_inicio=1,
                    linha_fim=1,
                )
                span_viii = TextSpan(
                    trecho_exato="VIII - oito.",
                    inicio=s_viii,
                    fim=s_viii + len("VIII - oito."),
                    linha_inicio=4,
                    linha_fim=4,
                )
                self.assertFalse(
                    _has_displaced_dash_inciso_run(raw, span_vi, span_viii, 600, 800)
                )

    def test_wave1_structural_duplicates_positive_and_negative(self) -> None:
        def _run_cats(
            text: str, categoria: str, norm_id: int
        ) -> list[tuple[int, dict, str]]:
            meta = self._mk_meta(norm_id)
            achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
            return [
                (a.artigo, a.payload, a.extracao)
                for a in achados
                if a.categoria == categoria
            ]

        # 1. alinea_duplicada: OCR inciso boundary 'Il -' / 'Vl -' vs genuine duplicate
        self.assertEqual(
            _run_cats(
                "Art. 1º Lista:\n"
                "I - primeiro:\n"
                "a) item a;\n"
                "b) item b;\n"
                "Il - segundo (OCR):\n"
                "a) item a2;\n"
                "b) item b2.\n",
                "alinea_duplicada",
                801,
            ),
            [],
        )
        ali_pos = _run_cats(
            "Art. 1º Lista:\nI - primeiro:\na) um;\nb) dois;\nb) dois dup.\n",
            "alinea_duplicada",
            802,
        )
        self.assertEqual(len(ali_pos), 1)
        self.assertEqual(ali_pos[0][1]["duplicados"], [200])
        self.assertEqual(ali_pos[0][2], "verificada_no_kernel")

        # 2. inciso_duplicado: OCR paragraph/article boundaries, ambiguous single-letter ')',
        # and narrower-claim genuine duplicate X alongside ambiguous 'I)'
        long_gap = "Linha intermediaria.\n" * 260
        for idx, text in enumerate(
            [
                (
                    "Art. 1º Caput:\nIV - quarto;\n"
                    f"{long_gap}"
                    "8 1º Paragrafo OCR:\nIV - quarto do paragrafo.\n"
                ),
                (
                    "Art. 1º Caput:\nIV - quarto;\n"
                    f"{long_gap}"
                    "$ 2º Paragrafo cifrao:\nIV - quarto do paragrafo.\n"
                ),
                (
                    "Art. 167. Caput:\nIV - quarto;\n"
                    "Ar. 168. Outro artigo OCR:\nIV - quarto de outro artigo.\n"
                ),
                (
                    "Art. 6º Caput:\nI - um;\nII - dois;\n"
                    "Art. 6ºA Sem hifen:\nI - um;\nII - dois.\n"
                ),
                ("Art. 5º Quadro:\nD) opcao 1;\nII - dois;\nD) opcao 2.\n"),
            ],
            start=810,
        ):
            with self.subTest(inciso_neg=idx):
                self.assertEqual(_run_cats(text, "inciso_duplicado", idx), [])

        inc_pos = _run_cats(
            "Art. 54. Competencias:\n"
            "I - primeiro;\n"
            "II - segundo:\n"
            "I) subitem ambiguo;\n"
            "X - decimo;\n"
            "X - decimo duplicado.\n",
            "inciso_duplicado",
            820,
        )
        self.assertEqual(len(inc_pos), 1)
        self.assertEqual(inc_pos[0][1]["duplicados"], [1000])
        self.assertEqual(inc_pos[0][2], "verificada_no_kernel")

        # 3. paragrafo_duplicado: mid-line two-column 'Art. 9°' & omissis vs genuine duplicate
        self.assertEqual(
            _run_cats(
                "Art. 8º Primeiro artigo.\n"
                "§ 1º Primeiro paragrafo.\n"
                f"{long_gap}"
                "Texto coluna esquerda.  Art. 9° Segundo artigo em coluna:\n"
                "§ 1º Primeiro paragrafo do art. 9.\n",
                "paragrafo_duplicado",
                830,
            ),
            [],
        )
        self.assertEqual(
            _run_cats(
                "Art. 26. (...)\n§ 4º Texto alterado.\n"
                "АП. 35 - (...)\n§ 4º Texto de outro artigo.\n",
                "paragrafo_duplicado",
                831,
            ),
            [],
        )
        par_pos = _run_cats(
            "Art. 1º Caput.\n§ 1º Primeiro.\n§ 1º Primeiro dup.\n",
            "paragrafo_duplicado",
            832,
        )
        self.assertEqual(len(par_pos), 1)
        self.assertEqual(par_pos[0][1]["duplicados"], [100])
        self.assertEqual(par_pos[0][2], "verificada_no_kernel")

        # 4. paragrafo_unico_com_numerado: wrapped citation, two-column/OCR boundary,
        # plural amendment block, and narrower-claim strict heading decode (§ 1° - A / § 2° - O)
        for idx, text in enumerate(
            [
                (
                    "Art. 8º O disposto (Art. 8°,\n"
                    "Parágrafo único e Art. 50 da LRF) aplica-se:\n"
                    "§ 2º Segundo paragrafo.\n"
                ),
                (
                    "Art. 15. Fica acrescido de\n"
                    "parágrafo único.\n"
                    "§ 2º Segundo paragrafo.\n"
                ),
                (
                    "Art. 4º Caput.\n"
                    "Parágrafo único. Unico do art 4.\n"
                    f"{long_gap}"
                    "Coluna esquerda.  Art. 5° Caput do art 5:\n"
                    "§ 1º Primeiro do art 5.\n"
                ),
                (
                    "Art. 78. Caput.\n"
                    "Parágrafo único. Unico.\n"
                    "Art, 79 Outro artigo OCR:\n"
                    "§ 1º Primeiro do art 79.\n"
                ),
                (
                    "Art. 1º Os dispositivos abaixo passam a vigorar com as seguintes redações:\n"
                    "Parágrafo único. Unico transcrito.\n"
                    "§ 1º Primeiro transcrito.\n"
                ),
            ],
            start=840,
        ):
            with self.subTest(par_unico_neg=idx):
                self.assertEqual(
                    _run_cats(text, "paragrafo_unico_com_numerado", idx), []
                )

        par_conf_pos = _run_cats(
            "Art. 32. Caput.\n"
            "Parágrafo único. Primeiro.\n"
            "§ 1° - A regra inicial.\n"
            "§ 2° - O prazo final.\n",
            "paragrafo_unico_com_numerado",
            850,
        )
        self.assertEqual(len(par_conf_pos), 1)
        self.assertEqual(par_conf_pos[0][1]["paragrafos"], [1, 100, 200])
        self.assertEqual(par_conf_pos[0][2], "verificada_no_kernel")

        # 5. numeracao_duplicada: plural amendment, omissis, lowercase OCR suffix,
        # 2-digit OCR ordinal misread vs genuine duplicate
        for idx, text in enumerate(
            [
                (
                    "Art. 1º Os dispositivos passam a vigorar com as seguintes redações:\n"
                    "Art. 9° Redacao A.\n"
                    "Art. 9° Redacao B.\n"
                ),
                (
                    "Art. 1º Altera a lei.\n"
                    "Art. 7° - ...\n"
                    "Art. 2º Disposicao.\n"
                    "Art. 7° Disposicao real.\n"
                ),
                (
                    "Art. 12-H. Oitavo.\n"
                    "Art. 12-l. Nono com OCR minusculo.\n"
                    "Art. 12. Artigo doze real.\n"
                ),
                (
                    "Art. 19 Primeiro OCR.\n"
                    "Art. 22 Segundo OCR.\n"
                    "Art. 10. Dez.\nArt. 11. Onze.\nArt. 12. Doze.\n"
                    "Art. 13. Treze.\nArt. 14. Quatorze.\nArt. 15. Quinze.\n"
                    "Art. 16. Dezesseis.\nArt. 17. Dezessete.\nArt. 18. Dezoito.\n"
                    "Art. 19. Dezenove.\nArt. 20. Vinte.\nArt. 21. Vinte e um.\n"
                    "Art. 22. Vinte e dois.\n"
                ),
            ],
            start=860,
        ):
            with self.subTest(num_dup_neg=idx):
                self.assertEqual(_run_cats(text, "numeracao_duplicada", idx), [])

        num_pos = _run_cats(
            "Art. 1º Um.\nArt. 2º Dois.\nArt. 2º Dois duplicado.\n",
            "numeracao_duplicada",
            870,
        )
        self.assertEqual(len(num_pos), 1)
        self.assertEqual(num_pos[0][1]["duplicados"], [200])
        self.assertEqual(num_pos[0][2], "verificada_no_kernel")

        num_suffix_pos = _run_cats(
            "Art. 1º Um.\nArt. 2º-A Dois A.\nArt. 2º-A Dois A duplicado.\n",
            "numeracao_duplicada",
            871,
        )
        self.assertEqual(len(num_suffix_pos), 1)
        self.assertEqual(num_suffix_pos[0][1]["duplicados"], [201])
        self.assertEqual(num_suffix_pos[0][2], "verificada_no_kernel")

    def test_generate_site_origin_law_id_and_deeplinks(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            (data_dir / "txt").mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            dup_urn = (
                "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2021-03-05;200"
            )
            same_url_dup_urn = (
                "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2022-04-06;300"
            )

            catalog = [
                # Duplicate labels ("LO 100/2020") with different URNs
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "source_id": 1001,
                    "tipo_sigla": "LO",
                    "numero": "100",
                    "ano": 2020,
                    "data": "2020-01-10",
                    "ementa": "Primeira LO 100/2020.",
                    "url_norma": "https://example.org/norma/1001",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-06-20;100",
                    "source_id": 1002,
                    "tipo_sigla": "LO",
                    "numero": "100",
                    "ano": 2020,
                    "data": "2020-06-20",
                    "ementa": "Segunda LO 100/2020.",
                    "url_norma": "https://example.org/norma/1002",
                    "url_pdf": None,
                },
                # Duplicate URNs with distinct SAPL URLs
                {
                    "urn": dup_urn,
                    "source_id": 2001,
                    "tipo_sigla": "LO",
                    "numero": "200",
                    "ano": 2021,
                    "data": "2021-03-05",
                    "ementa": "LO 200/2021 candidato A.",
                    "url_norma": "https://example.org/norma/2001",
                    "url_pdf": None,
                },
                {
                    "urn": dup_urn,
                    "source_id": 2002,
                    "tipo_sigla": "LO",
                    "numero": "200",
                    "ano": 2021,
                    "data": "2021-03-05",
                    "ementa": "LO 200/2021 candidato B.",
                    "url_norma": "https://example.org/norma/2002",
                    "url_pdf": None,
                },
                # Duplicate URNs with identical SAPL URL (unresolvably ambiguous)
                {
                    "urn": same_url_dup_urn,
                    "source_id": 3001,
                    "tipo_sigla": "LO",
                    "numero": "300",
                    "ano": 2022,
                    "data": "2022-04-06",
                    "ementa": "LO 300/2022 A.",
                    "url_norma": "https://example.org/norma/3000",
                    "url_pdf": None,
                },
                {
                    "urn": same_url_dup_urn,
                    "source_id": 3002,
                    "tipo_sigla": "LO",
                    "numero": "300",
                    "ano": 2022,
                    "data": "2022-04-06",
                    "ementa": "LO 300/2022 B.",
                    "url_norma": "https://example.org/norma/3000",
                    "url_pdf": None,
                },
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )

            achados = [
                # Two findings for source_id 1001
                {
                    "id": "MCR-00001",
                    "categoria": "palavra_repetida",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://example.org/norma/1001",
                    "norma_alvo": "LO 100/2020",
                    "url_alvo": "https://example.org/norma/1001",
                    "detalhe": "Primeiro achado em 1001",
                    "trecho": "trecho 1",
                    "teorema": "thm_1",
                },
                {
                    "id": "MCR-00002",
                    "categoria": "numeracao_duplicada",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://example.org/norma/1001",
                    "norma_alvo": "LO 100/2020",
                    "url_alvo": "https://example.org/norma/1001",
                    "detalhe": "Segundo achado em 1001",
                    "trecho": "trecho 2",
                    "teorema": "thm_2",
                },
                # Duplicate URN disambiguated by exact url_origem/url_norma -> 2002
                {
                    "id": "MCR-00003",
                    "categoria": "palavra_repetida",
                    "grau": "certo",
                    "urn_origem": dup_urn,
                    "norma_origem": "LO 200/2021",
                    "url_origem": "https://example.org/norma/2002",
                    "norma_alvo": "LO 200/2021",
                    "url_alvo": "https://example.org/norma/2002",
                    "detalhe": "Desambiguado por URL",
                    "trecho": "trecho 3",
                    "teorema": "thm_3",
                },
                # Duplicate URN with empty url_origem -> ambiguous (None)
                {
                    "id": "MCR-00004",
                    "categoria": "palavra_repetida",
                    "grau": "certo",
                    "urn_origem": dup_urn,
                    "norma_origem": "LO 200/2021",
                    "url_origem": "",
                    "norma_alvo": "LO 200/2021",
                    "url_alvo": "",
                    "detalhe": "Ambíguo sem URL",
                    "trecho": "trecho 4",
                    "teorema": "thm_4",
                },
                # Duplicate URN where URL still matches 2 candidates -> ambiguous (None)
                {
                    "id": "MCR-00005",
                    "categoria": "palavra_repetida",
                    "grau": "certo",
                    "urn_origem": same_url_dup_urn,
                    "norma_origem": "LO 300/2022",
                    "url_origem": "https://example.org/norma/3000",
                    "norma_alvo": "LO 300/2022",
                    "url_alvo": "https://example.org/norma/3000",
                    "detalhe": "Ambíguo mesmo com URL",
                    "trecho": "trecho 5",
                    "teorema": "thm_5",
                },
                # Unmatched URN even though label and URL match 1002 -> must stay None
                {
                    "id": "MCR-00006",
                    "categoria": "palavra_repetida",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2099-01-01;999",
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://example.org/norma/1002",
                    "norma_alvo": "LO 100/2020",
                    "url_alvo": "https://example.org/norma/1002",
                    "detalhe": "URN ausente no catálogo",
                    "trecho": "trecho 6",
                    "teorema": "thm_6",
                },
            ]
            resumo = {
                "normas_no_catalogo": len(catalog),
                "normas_com_texto": 0,
                "normas_revogadas_detectadas": 0,
                "total_achados": len(achados),
                "revogadas": {},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")

            out_html = docs_dir / "index.html"
            count = generate_site(res_dir, out_html, data_dir=data_dir)
            self.assertEqual(count, len(achados))

            site = _load_generated_site(out_html)
            html = site["html"]
            payload = site["payload"]
            rows_by_id = {r["id"]: r for r in payload["rows"]}
            self.assertEqual(rows_by_id["MCR-00001"]["origin_law_id"], 1001)
            self.assertEqual(rows_by_id["MCR-00002"]["origin_law_id"], 1001)
            self.assertEqual(rows_by_id["MCR-00003"]["origin_law_id"], 2002)
            self.assertIsNone(rows_by_id["MCR-00004"]["origin_law_id"])
            self.assertIsNone(rows_by_id["MCR-00005"]["origin_law_id"])
            self.assertIsNone(rows_by_id["MCR-00006"]["origin_law_id"])

            laws = json.loads((docs_dir / "laws.json").read_text(encoding="utf-8"))
            f_by_id = {law["id"]: law["f"] for law in laws}
            self.assertEqual(
                f_by_id,
                {1001: 2, 1002: 0, 2001: 0, 2002: 1, 3001: 0, 3002: 0},
            )

            self.assertIn('id="modal-achados"', html)
            self.assertIn('id="audit-findings-panel"', html)
            self.assertIn("auditLawHref", site["app_js"])
            self.assertIn("parseFindingsParams", site["app_js"])
            self.assertIn("applyRoute", site["app_js"])

    def test_evidence_spans_hashes_and_catalog_pointers(self) -> None:
        lc_base = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2010-05-10;10",
            source_id=10,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="10",
            ano=2010,
            data="2010-05-10",
            data_publicacao="2010-05-11",
            ementa="Norma base com acentuação",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/10",
            url_pdf=None,
        )
        lc_rep1 = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:2015-03-01;20",
            source_id=20,
            tipo_id=2,
            tipo_sigla="LC",
            tipo_descricao="Lei Complementar",
            numero="20",
            ano=2015,
            data="2015-03-01",
            data_publicacao="2015-03-02",
            ementa="Primeira revogação",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/20",
            url_pdf=None,
        )
        lo_bad = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2018-06-15;5000",
            source_id=5000,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="5000",
            ano=2018,
            data="2018-06-15",
            data_publicacao="2018-06-10",
            ementa="Lei ordinária com múltiplos defeitos",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/5000",
            url_pdf=None,
        )
        lo_future = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2022-01-20;5400",
            source_id=5400,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="5400",
            ano=2022,
            data="2022-01-20",
            data_publicacao="2022-01-21",
            ementa="Lei futura",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/5400",
            url_pdf=None,
        )

        texts = {
            lc_base.urn: "Art. 1º Base.\nArt. 2º (Revogado)\n",
            lc_rep1.urn: "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n",
            lo_bad.urn: (
                "PREÂMBULO: Município de Marechal Cândido Rondon — Paraná.\n"
                "Art. 1º Fica aberto crédito adicional suplementar no valor de R$ 100.000,00 (duzentos mil reais):\n"
                "3.3.90.30.0000 - Material de Consumo R$ 40.000,00\n"
                "3.3.90.39.0000 - Serviços R$ 50.000,00\n"
                "TOTAL R$ 100.000,00\n"
                "Parágrafo único. Detalhe único.\n"
                "§ 1º Primeiro parágrafo conflitante.\n"
                "Art. 2º Aplica-se a Lei nº 5400/2022 e o art. 2º da Lei Complementar nº 10/2010.\n"
                "Art. 2º O relatório será entregue até 31 de abril de 2024, até 31º de abril de 2024 e até 31 de abríl de 2024, "
                "além de até 10 de maio de 2018 que que registra o art. 99 da Lei Complementar nº 20/2015.\n"
                "Art. 3º Fica revogada a Lei Complementar nº 10/2010.\n"
                "Art. 4º Revogam-se as disposições em contrário.\n"
            ),
            lo_future.urn: "Art. 1º Norma futura.\n",
        }
        metas = [lc_base, lc_rep1, lo_bad, lo_future]
        meta_by_urn = {m.urn: m for m in metas}
        parsed = {urn: parse_norma_text(txt) for urn, txt in texts.items()}
        achados, summary = analyze_corpus(metas, parsed)

        self.assertGreater(len(achados), 0)
        self.assertIn("por_extracao", summary)

        for a in achados:
            self.assertTrue(
                a.evidencias, f"{a.id} ({a.categoria}) is missing evidencias"
            )
            for ev in a.evidencias:
                self.assertEqual(len(ev.sha256), 64)
                self.assertGreaterEqual(ev.inicio, 0)
                self.assertGreater(ev.fim, ev.inicio)
                self.assertGreaterEqual(ev.linha_inicio, 1)
                self.assertGreaterEqual(ev.linha_fim, ev.linha_inicio)
                if ev.tipo_fonte == "texto_extraido":
                    raw = texts[ev.urn]
                    self.assertEqual(raw[ev.inicio : ev.fim], ev.trecho_exato)
                    self.assertEqual(
                        ev.sha256, hashlib.sha256(raw.encode("utf-8")).hexdigest()
                    )
                    self.assertEqual(ev.ponteiro_json, "")
                elif ev.tipo_fonte == "catalogo_sapl":
                    canon = canonical_catalog_record(meta_by_urn[ev.urn])
                    self.assertEqual(canon[ev.inicio : ev.fim], ev.trecho_exato)
                    self.assertEqual(
                        ev.sha256, hashlib.sha256(canon.encode("utf-8")).hexdigest()
                    )
                    self.assertIsNotNone(ev.ponteiro_json)
                    self.assertTrue(ev.ponteiro_json.startswith("/"))
                    self.assertEqual(
                        ev.snapshot, f"catalog.json?source_id={ev.source_id}"
                    )
                else:
                    self.fail(f"Unexpected tipo_fonte: {ev.tipo_fonte}")

        impossible_dates = [a for a in achados if a.categoria == "data_impossivel"]
        self.assertEqual(len(impossible_dates), 3)
        by_quote = {a.evidencias[0].trecho_exato: a for a in impossible_dates}
        self.assertIn("31 de abril de 2024", by_quote)
        self.assertEqual(
            by_quote["31 de abril de 2024"].extracao, "verificada_no_kernel"
        )
        self.assertIn("31º de abril de 2024", by_quote)
        self.assertEqual(
            by_quote["31º de abril de 2024"].extracao, "verificada_no_kernel"
        )
        self.assertIn("31 de abríl de 2024", by_quote)
        self.assertEqual(by_quote["31 de abríl de 2024"].extracao, "nao_verificada")

        pub_before_sancao = [
            a for a in achados if a.categoria == "publicacao_anterior_sancao"
        ]
        self.assertEqual(len(pub_before_sancao), 1)
        self.assertEqual(pub_before_sancao[0].extracao, "verificada_no_kernel")
        self.assertEqual(
            [ev.ponteiro_json for ev in pub_before_sancao[0].evidencias],
            ["/data", "/data_publicacao"],
        )

        credit_findings = [
            a for a in achados if a.categoria == "credito_adicional_soma_incorreta"
        ]
        self.assertEqual(len(credit_findings), 1)
        self.assertEqual(credit_findings[0].extracao, "verificada_no_kernel")
        self.assertIn(
            "bloco_credito", [ev.papel for ev in credit_findings[0].evidencias]
        )

        numeral_findings = [
            a for a in achados if a.categoria == "numeral_extenso_divergente"
        ]
        self.assertEqual(len(numeral_findings), 1)
        self.assertEqual(numeral_findings[0].extracao, "verificada_no_kernel")

        # Saved catalog with nonconsecutive source_ids (and 1-record catalog) must resolve locator + pointers.
        with tempfile.TemporaryDirectory() as tmp:
            cat_path = Path(tmp) / "catalog.json"
            save_catalog([lo_bad], cat_path)
            for ev, expected_val in zip(
                pub_before_sancao[0].evidencias,
                [lo_bad.data, lo_bad.data_publicacao],
                strict=True,
            ):
                self.assertEqual(
                    ev.snapshot, f"catalog.json?source_id={lo_bad.source_id}"
                )
                canon, resolved_val = resolve_catalog_evidence(cat_path, ev)
                self.assertEqual(resolved_val, expected_val)
                self.assertEqual(canon[ev.inicio : ev.fim], ev.trecho_exato)

            multi_cat_path = Path(tmp) / "catalog_multi.json"
            save_catalog(metas, multi_cat_path)
            for a in achados:
                for ev in a.evidencias:
                    if ev.tipo_fonte == "catalogo_sapl":
                        canon, _ = resolve_catalog_evidence(multi_cat_path, ev)
                        self.assertEqual(canon[ev.inicio : ev.fim], ev.trecho_exato)

        # Changing 1 byte outside the quote must change the SHA-256 snapshot digest.
        altered_texts = dict(texts)
        altered_texts[lo_bad.urn] = texts[lo_bad.urn] + " "
        altered_parsed = {
            urn: parse_norma_text(txt) for urn, txt in altered_texts.items()
        }
        altered_achados, _ = analyze_corpus(metas, altered_parsed)
        orig_date_ev = by_quote["31 de abril de 2024"].evidencias[0]
        alt_date_ev = [
            a.evidencias[0]
            for a in altered_achados
            if a.categoria == "data_impossivel"
            and a.evidencias[0].trecho_exato == "31 de abril de 2024"
        ][0]
        self.assertEqual(orig_date_ev.trecho_exato, alt_date_ev.trecho_exato)
        self.assertNotEqual(orig_date_ev.sha256, alt_date_ev.sha256)

    def test_heading_spans_ignore_leading_blank_lines(self) -> None:
        meta = self._mk_meta(7777, data="2024-06-15", ano=2024)
        text = (
            "Art. 1º Dispõe sobre teste.\n"
            "\n"
            "Art. 2º Primeira ocorrência.\n"
            "\n"
            "  § 1º Primeiro parágrafo.\n"
            "\n"
            "  § 1º Parágrafo duplicado.\n"
            "\n"
            "  I - Primeiro inciso;\n"
            "\n"
            "  I - Inciso duplicado;\n"
            "\n"
            "  a) primeira alínea;\n"
            "\n"
            "  a) alínea duplicada.\n"
            "\n"
            "Art. 2º Segunda ocorrência.\n"
        )
        parsed = {meta.urn: parse_norma_text(text)}
        achados, _ = analyze_corpus([meta], parsed)

        dup_art = [a for a in achados if a.categoria == "numeracao_duplicada"]
        self.assertEqual(len(dup_art), 1)
        self.assertEqual(dup_art[0].extracao, "verificada_no_kernel")
        self.assertEqual(dup_art[0].evidencias[-1].papel, "recorte_estrutural")
        self.assertEqual(
            [
                (ev.trecho_exato, ev.linha_inicio, ev.linha_fim)
                for ev in dup_art[0].evidencias
                if ev.papel != "recorte_estrutural"
            ],
            [
                ("Art. 2º Primeira ocorrência.", 3, 3),
                ("Art. 2º Segunda ocorrência.", 17, 17),
            ],
        )

        dup_par = [a for a in achados if a.categoria == "paragrafo_duplicado"]
        self.assertEqual(len(dup_par), 1)
        self.assertEqual(dup_par[0].extracao, "verificada_no_kernel")
        self.assertEqual(dup_par[0].evidencias[-1].papel, "recorte_estrutural")
        self.assertEqual(
            [
                (ev.trecho_exato, ev.linha_inicio, ev.linha_fim)
                for ev in dup_par[0].evidencias
                if ev.papel != "recorte_estrutural"
            ],
            [
                ("§ 1º Primeiro parágrafo.", 5, 5),
                ("§ 1º Parágrafo duplicado.", 7, 7),
            ],
        )

        dup_inc = [a for a in achados if a.categoria == "inciso_duplicado"]
        self.assertEqual(len(dup_inc), 1)
        self.assertEqual(dup_inc[0].extracao, "verificada_no_kernel")
        self.assertEqual(dup_inc[0].evidencias[-1].papel, "recorte_estrutural")
        self.assertEqual(
            [
                (ev.trecho_exato, ev.linha_inicio, ev.linha_fim)
                for ev in dup_inc[0].evidencias
                if ev.papel != "recorte_estrutural"
            ],
            [
                ("I - Primeiro inciso;", 9, 9),
                ("I - Inciso duplicado;", 11, 11),
            ],
        )

        dup_al = [a for a in achados if a.categoria == "alinea_duplicada"]
        self.assertEqual(len(dup_al), 1)
        self.assertEqual(dup_al[0].extracao, "verificada_no_kernel")
        self.assertEqual(dup_al[0].evidencias[-1].papel, "recorte_estrutural")
        self.assertEqual(
            [
                (ev.trecho_exato, ev.linha_inicio, ev.linha_fim)
                for ev in dup_al[0].evidencias
                if ev.papel != "recorte_estrutural"
            ],
            [
                ("a) primeira alínea;", 13, 13),
                ("a) alínea duplicada.", 15, 15),
            ],
        )

        for a in achados:
            for ev in a.evidencias:
                self.assertLess(ev.inicio, ev.fim)
                self.assertEqual(text[ev.inicio : ev.fim], ev.trecho_exato)

    def test_inserting_a_rule_preserves_other_proof_shards_and_links(self) -> None:
        entries = [
            (
                _make_meta(i, "LO", str(i), "2024-06-15"),
                "Art. 1º Prazo: 31 de abril de 2024.\n",
            )
            for i in range(1, 5)
        ]
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out = root / "resultados"
            shards = root / "BrLaw" / "Achados"

            def generate(rows):
                findings, summary = _run_fixture(rows)
                write_results(findings, summary, out)
                generate_lean(out / "achados.json", root, shard_size=2)
                return {a.id: a.teorema for a in findings}

            generate(entries[:2])
            single = shards / "Mcr.lean"
            content = single.read_bytes()
            generate(entries[1::-1])
            self.assertEqual(single.read_bytes(), content)

            original = generate(entries)
            self.assertFalse(single.exists())
            self.assertEqual(len(original), 4)
            city_root = shards / "McrRoot.lean"
            self.assertTrue(city_root.is_file())
            before = {
                p: p.read_bytes()
                for p in shards.glob("*.lean")
                if p.name != "McrRoot.lean"
            }
            self.assertGreaterEqual(len(before), 2)
            for path in before:
                os.utime(path, (1, 1))
            extra = (
                _make_meta(5, "LO", "5", "2024-06-15"),
                "Art. 1º Um.\nArt. 3º Três.\n",
            )
            updated = generate([extra, *reversed(entries)])
            self.assertGreater(len(updated), len(original))
            self.assertLessEqual(original.items(), updated.items())
            for path, content in before.items():
                self.assertEqual(path.read_bytes(), content)
                self.assertEqual(path.stat().st_mtime, 1)
                self.assertNotIn(b"import BrLaw.Evidencia.Estrutura", content)
            self.assertIn(
                "import BrLaw.Achados.Mcr_salto_numeracao_artigo",
                city_root.read_text(encoding="utf-8"),
            )
            links = _index_lean_theorems(root)
            self.assertEqual(set(links), set(updated.values()))
            for theorem, url in links.items():
                filename, line = url.rsplit("/", 1)[1].split("#L")
                code = (shards / filename).read_text(encoding="utf-8").splitlines()
                self.assertTrue(
                    code[int(line) - 1].startswith(f"theorem {theorem} :"), url
                )

            self.assertEqual(generate(entries), original)
            self.assertEqual(
                {p for p in shards.glob("*.lean") if p.name != "McrRoot.lean"},
                set(before),
            )
            self.assertNotIn(
                "import BrLaw.Achados.Mcr_salto_numeracao_artigo",
                city_root.read_text(encoding="utf-8"),
            )

    def test_tampered_or_missing_verified_evidence_fails_generation(self) -> None:
        meta = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;7001",
            source_id=7001,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="7001",
            ano=2024,
            data="2024-06-15",
            data_publicacao="2024-06-20",
            ementa="Teste data impossível",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/7001",
            url_pdf=None,
        )
        text = "Art. 1º O prazo encerra em 31 de abril de 2024.\n"
        achados, summary = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
        date_findings = [a for a in achados if a.categoria == "data_impossivel"]
        self.assertEqual(len(date_findings), 1)
        self.assertEqual(date_findings[0].extracao, "verificada_no_kernel")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(date_findings, summary, out_dir)
            achados_path = out_dir / "achados.json"
            raw_items = json.loads(achados_path.read_text(encoding="utf-8"))

            # Tamper payload numbers while keeping the exact quote "31 de abril de 2024" -> must fail fast.
            tampered = json.loads(json.dumps(raw_items))
            tampered[0]["payload"]["dia"] = 30
            tampered[0]["payload"]["mes"] = 2
            tampered_path = out_dir / "tampered.json"
            tampered_path.write_text(json.dumps(tampered), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(tampered_path, root, module_name="Tampered")

            # Remove evidencias on a verificada_no_kernel finding -> must fail fast.
            missing_ev = json.loads(json.dumps(raw_items))
            missing_ev[0]["evidencias"] = []
            missing_path = out_dir / "missing.json"
            missing_path.write_text(json.dumps(missing_ev), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(missing_path, root, module_name="Missing")

            # Valid generation compiles with Lean 4 kernel, whereas tampering the Lean theorem fails kernel check.
            n = generate_lean(achados_path, root, module_name="Valid")
            self.assertEqual(n, 1)
            valid_lean = root / "BrLaw" / "Achados" / "Valid.lean"
            valid_root = root / "BrLaw" / "Achados.lean"
            valid_code = valid_lean.read_text(encoding="utf-8")
            valid_root_code = valid_root.read_text(encoding="utf-8")
            self.assertIn("BrLaw.Evidencia.DataExtraidaConfere", valid_code)

            # Rejecting a tampered regeneration into the same module_name preserves prior files intact.
            with self.assertRaises(ValueError):
                generate_lean(tampered_path, root, module_name="Valid")
            self.assertTrue(valid_lean.exists())
            self.assertEqual(valid_lean.read_text(encoding="utf-8"), valid_code)
            self.assertEqual(valid_root.read_text(encoding="utf-8"), valid_root_code)

            # Rejecting a bad later shard preserves all prior shards and Achados.lean intact.
            two_valid = [
                json.loads(json.dumps(raw_items[0])),
                json.loads(json.dumps(raw_items[0])),
            ]
            two_valid[1]["id"] = "MCR-00002"
            two_valid[1]["teorema"] = "thm_data_2"
            two_valid_path = out_dir / "two_valid.json"
            two_valid_path.write_text(json.dumps(two_valid), encoding="utf-8")
            self.assertEqual(
                generate_lean(two_valid_path, root, module_name="Shard", shard_size=1),
                2,
            )
            shard1, shard2 = sorted((root / "BrLaw" / "Achados").glob("Shard_*.lean"))
            shard_root = root / "BrLaw" / "Achados" / "ShardRoot.lean"
            prior_shard1 = shard1.read_text(encoding="utf-8")
            prior_shard2 = shard2.read_text(encoding="utf-8")
            prior_shard_root = shard_root.read_text(encoding="utf-8")
            prior_root = valid_root.read_text(encoding="utf-8")

            two_bad = json.loads(json.dumps(two_valid))
            two_bad[1]["payload"]["dia"] = 30
            two_bad[1]["payload"]["mes"] = 2
            two_bad_path = out_dir / "two_bad.json"
            two_bad_path.write_text(json.dumps(two_bad), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(two_bad_path, root, module_name="Shard", shard_size=1)
            self.assertEqual(shard1.read_text(encoding="utf-8"), prior_shard1)
            self.assertEqual(shard2.read_text(encoding="utf-8"), prior_shard2)
            self.assertEqual(shard_root.read_text(encoding="utf-8"), prior_shard_root)
            self.assertEqual(valid_root.read_text(encoding="utf-8"), prior_root)

            # LC 95 article formatting verified evidence tampering checks.
            lc95_text = "Art. 1º Um.\nArt. 10º Dez com ordinal indevido.\n"
            lc95_achados, lc95_summary = analyze_corpus(
                [meta], {meta.urn: parse_norma_text(lc95_text)}
            )
            lc95_findings = [
                a for a in lc95_achados if a.categoria == "formatacao_artigo_lc95"
            ]
            self.assertEqual(len(lc95_findings), 1)
            self.assertEqual(lc95_findings[0].extracao, "verificada_no_kernel")
            lc95_out = root / "lc95_res"
            write_results(lc95_findings, lc95_summary, lc95_out)
            lc95_raw = json.loads(
                (lc95_out / "achados.json").read_text(encoding="utf-8")
            )

            lc95_mutations = [
                ("tampered_numero", lambda it: it["payload"].__setitem__("numero", 11)),
                (
                    "tampered_heading_quote",
                    lambda it: it["evidencias"][0].__setitem__(
                        "trecho_exato", "Art. 10. Dez correto."
                    ),
                ),
                (
                    "missing_sanction_ev",
                    lambda it: it.__setitem__("evidencias", [it["evidencias"][0]]),
                ),
                (
                    "wrong_pointer",
                    lambda it: it["evidencias"][1].__setitem__(
                        "ponteiro_json", "/data_publicacao"
                    ),
                ),
                (
                    "pre_cutoff_date",
                    lambda it: (
                        it["payload"].__setitem__("data_sancao", 19980527),
                        it["evidencias"][1].__setitem__(
                            "trecho_exato", '"data":"1998-05-27"'
                        ),
                    ),
                ),
                (
                    "malformed_date",
                    lambda it: (
                        it["payload"].__setitem__("data_sancao", 20240230),
                        it["evidencias"][1].__setitem__(
                            "trecho_exato", '"data":"2024-02-30"'
                        ),
                    ),
                ),
                (
                    "mismatched_source_id",
                    lambda it: it["evidencias"][1].__setitem__("source_id", 7002),
                ),
                (
                    "mismatched_urn",
                    lambda it: it["evidencias"][1].__setitem__("urn", meta.urn + "9"),
                ),
                (
                    "zero_width_heading_span",
                    lambda it: it["evidencias"][0].__setitem__(
                        "fim", it["evidencias"][0]["inicio"]
                    ),
                ),
                (
                    "zero_width_sanction_span",
                    lambda it: it["evidencias"][1].__setitem__(
                        "fim", it["evidencias"][1]["inicio"]
                    ),
                ),
            ]
            for mut_name, mut_fn in lc95_mutations:
                with self.subTest(lc95_mutation=mut_name):
                    mutated = json.loads(json.dumps(lc95_raw))
                    mut_fn(mutated[0])
                    mut_path = lc95_out / f"{mut_name}.json"
                    mut_path.write_text(json.dumps(mutated), encoding="utf-8")
                    with self.assertRaises(ValueError):
                        generate_lean(mut_path, root, module_name=f"Bad_{mut_name}")

    def test_compact_roman_hyphen_and_coupled_suffix_forms(self) -> None:
        # Compact Roman hyphens ("I-", "V-", "VII-", "XI-") parse as plain incisos.
        meta_ok = self._mk_meta(91292, data="2024-06-15", ano=2024)
        txt_ok = (
            "Art. 1º Regras:\n"
            "I- primeiro;\n"
            "V- quinto;\n"
            "V- quinto repetido;\n"
            "VII- sétimo;\n"
            "XI- décimo primeiro;\n"
        )
        ach_ok, _ = analyze_corpus([meta_ok], {meta_ok.urn: parse_norma_text(txt_ok)})
        dups_ok = [a for a in ach_ok if a.categoria == "inciso_duplicado"]
        self.assertEqual(len(dups_ok), 1)
        self.assertEqual(dups_ok[0].extracao, "verificada_no_kernel")
        self.assertEqual(dups_ok[0].payload["duplicados"], [500])

        # Coupled suffix forms ("V-A - ...", "Art. 1º-A", "§ 1º-A") stay distinct from base numbers.
        meta_sfx = self._mk_meta(91293, data="2024-06-15", ano=2024)
        txt_sfx = (
            "Art. 1º Caput.\n"
            "§ 1º Primeiro.\n"
            "§ 1º-A Acrescido.\n"
            "V - quinto;\n"
            "V-A - quinto A;\n"
            "Art. 1º-A Artigo acrescido.\n"
        )
        ach_sfx, _ = analyze_corpus(
            [meta_sfx], {meta_sfx.urn: parse_norma_text(txt_sfx)}
        )
        dup_cats = {a.categoria for a in ach_sfx}
        self.assertNotIn("inciso_duplicado", dup_cats)
        self.assertNotIn("paragrafo_duplicado", dup_cats)
        self.assertNotIn("numeracao_duplicada", dup_cats)

        # Malformed coupled suffixes ("V-AB", "V-a", "V-1", "V-A-B", "V--", "Art. 1º--A", "§ 1º--A") are rejected as headings.
        from scripts.analyze import (
            _decode_article_heading_strict,
            _decode_inciso_heading_strict,
            _decode_paragraph_heading_strict,
        )

        self.assertEqual(_decode_inciso_heading_strict("V- ações;"), 500)
        self.assertEqual(_decode_inciso_heading_strict("VII- ações;"), 700)
        self.assertEqual(_decode_inciso_heading_strict("XI- ações;"), 1100)
        self.assertEqual(_decode_inciso_heading_strict("V-A - ações;"), 501)
        self.assertEqual(_decode_inciso_heading_strict("V-A- ações;"), 501)
        for bad_line in (
            "V-AB - inválido;",
            "V-a - inválido;",
            "V-1 - inválido;",
            "V-A-B - inválido;",
            "V-- inválido;",
        ):
            self.assertIsNone(
                _decode_inciso_heading_strict(bad_line),
                f"Expected malformed coupled suffix {bad_line!r} to be rejected",
            )
            meta_bad = self._mk_meta(91294, data="2024-06-15", ano=2024)
            txt_bad = f"Art. 1º Regras:\nV - quinto;\n{bad_line}\n"
            ach_bad, _ = analyze_corpus(
                [meta_bad], {meta_bad.urn: parse_norma_text(txt_bad)}
            )
            dups_bad = [a for a in ach_bad if a.categoria == "inciso_duplicado"]
            self.assertEqual(
                dups_bad,
                [],
                f"Malformed coupled suffix {bad_line!r} must not parse as duplicate inciso V",
            )

        self.assertIsNone(_decode_article_heading_strict("Art. 1º--A texto."))
        self.assertIsNone(_decode_paragraph_heading_strict("§ 1º--A texto."))
        meta_double_dash = self._mk_meta(91296, data="2024-06-15", ano=2024)
        txt_double_dash = (
            "Art. 1º Regra inicial.\n"
            "§ 1º Primeiro.\n"
            "§ 1º--A texto.\n"
            "Art. 1º--A texto.\n"
        )
        ach_dd, _ = analyze_corpus(
            [meta_double_dash],
            {meta_double_dash.urn: parse_norma_text(txt_double_dash)},
        )
        dd_verified = [
            a
            for a in ach_dd
            if a.categoria in ("numeracao_duplicada", "paragrafo_duplicado")
            and a.extracao == "verificada_no_kernel"
        ]
        self.assertEqual(
            dd_verified,
            [],
            "Repeated attached dashes ('Art. 1º--A', '§ 1º--A') must never certify a duplicate in the kernel",
        )
        dd_code, _ = _render_module("DoubleDashNeg", [asdict(a) for a in ach_dd])
        self.assertNotIn("DuplicadoExtraidoConfere", dd_code)

    def test_sequence_duplicate_and_repeated_word_verified_and_tampered(self) -> None:
        cases = [
            (
                "palavra_repetida",
                "Art. 1º O conselho conselho deliberará mensalmente.\n",
                "BrLaw.Evidencia.PalavraRepetidaExtraidaConfere",
                False,
            ),
            (
                "numeracao_duplicada",
                "Art. 1º Um.\nArt. 2º Dois A.\nArt. 2º Dois B.\nArt. 3º Três.\n",
                "BrLaw.Evidencia.DuplicadoExtraidoConfere",
                True,
            ),
            (
                "paragrafo_duplicado",
                "Art. 1º Regra.\n§ 1º Um.\n§ 2º Dois A.\n§ 2º Dois B.\n",
                "BrLaw.Evidencia.DuplicadoExtraidoConfere",
                True,
            ),
            (
                "inciso_duplicado",
                "Art. 1º Regra:\nI - um;\nII - dois A;\nII - dois B.\n",
                "BrLaw.Evidencia.DuplicadoExtraidoConfere",
                True,
            ),
            (
                "alinea_duplicada",
                "Art. 1º Regra:\nI - um:\na) a;\nb) b1;\nb) b2.\n",
                "BrLaw.Evidencia.DuplicadoExtraidoConfere",
                True,
            ),
            (
                "salto_numeracao_artigo",
                "Art. 1º Um.\nArt. 2º Dois.\nArt. 4º Quatro.\n",
                "BrLaw.Evidencia.SaltoExtraidoConfere",
                True,
            ),
            (
                "salto_numeracao_paragrafo",
                "Art. 1º Regra.\n§ 1º Um.\n§ 3º Três.\n",
                "BrLaw.Evidencia.SaltoExtraidoConfere",
                True,
            ),
            (
                "salto_numeracao_inciso",
                "Art. 1º Regra:\nI - um;\nIII - três.\n",
                "BrLaw.Evidencia.SaltoExtraidoConfere",
                True,
            ),
            (
                "salto_numeracao_alinea",
                "Art. 1º Regra:\nI - um:\na) um;\nc) três.\n",
                "BrLaw.Evidencia.SaltoExtraidoConfere",
                True,
            ),
            (
                "paragrafo_unico_com_numerado",
                "Art. 1º Regra.\nParágrafo único. Único.\n§ 1º Numerado.\n",
                "BrLaw.Evidencia.CoexistenciaParagrafoUnicoConfere",
                True,
            ),
            (
                "paragrafo_unico_numerado",
                "Art. 1º Regra.\n§ 1º Único numerado.\nArt. 2º Vigência.\n",
                "BrLaw.Evidencia.ParagrafoUnicoNumeradoConfere",
                True,
            ),
        ]
        for idx, (cat, text, expected_witness, expects_recorte) in enumerate(
            cases, start=1
        ):
            with self.subTest(categoria=cat):
                meta = self._mk_meta(7100 + idx, data="2024-06-15", ano=2024)
                achados, _ = analyze_corpus([meta], {meta.urn: parse_norma_text(text)})
                matched = [a for a in achados if a.categoria == cat]
                self.assertEqual(len(matched), 1)
                f = matched[0]
                self.assertEqual(f.extracao, "verificada_no_kernel")
                for ev in f.evidencias:
                    self.assertEqual(text[ev.inicio : ev.fim], ev.trecho_exato)
                if expects_recorte:
                    self.assertEqual(f.evidencias[-1].papel, "recorte_estrutural")
                    self.assertGreaterEqual(len(f.evidencias), 2)
                else:
                    self.assertEqual(
                        [ev.papel for ev in f.evidencias], ["palavra_repetida"]
                    )

                item = asdict(f)
                lean_code, count = _render_module("Single", [item])
                self.assertEqual(count, 1)
                self.assertIn(expected_witness, lean_code)
                self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", lean_code)

                # Tampering source quote must raise ValueError (never silently downgrade)
                tampered_quote = json.loads(json.dumps(item))
                tampered_quote["evidencias"][-1]["trecho_exato"] = (
                    "Art. 1º Texto adulterado sem falha."
                )
                with self.assertRaises(ValueError):
                    _render_module("TamperedQuote", [tampered_quote])

                # Metadata-only tampering (leaving a valid quote intact) must raise ValueError
                metadata_mutations = [
                    ("zero_span", {"inicio": 0, "fim": 0}),
                    (
                        "wrong_urn",
                        {
                            "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;999999"
                        },
                    ),
                    ("wrong_source_id", {"source_id": 999999}),
                    ("wrong_snapshot", {"snapshot": "missing.txt"}),
                    ("short_sha256", {"sha256": "x"}),
                ]
                if expects_recorte:
                    metadata_mutations.append(
                        ("mismatched_companion_sha256", {"sha256": "0" * 64})
                    )
                for mut_label, patch in metadata_mutations:
                    with self.subTest(categoria=cat, metadata_tamper=mut_label):
                        tampered_meta = json.loads(json.dumps(item))
                        tampered_meta["evidencias"][-1].update(patch)
                        with self.assertRaises(ValueError):
                            _render_module(f"Tampered_{mut_label}", [tampered_meta])

                if expects_recorte:
                    # Dropping recorte_estrutural while keeping verificada_no_kernel must raise
                    missing_recorte = json.loads(json.dumps(item))
                    missing_recorte["evidencias"] = [
                        ev
                        for ev in missing_recorte["evidencias"]
                        if ev["papel"] != "recorte_estrutural"
                    ]
                    with self.assertRaises(ValueError):
                        _render_module("MissingRecorte", [missing_recorte])

                    # Dropping companion evidence so recorte_estrutural stands alone must raise
                    recorte_only = json.loads(json.dumps(item))
                    recorte_only["evidencias"] = [
                        ev
                        for ev in recorte_only["evidencias"]
                        if ev["papel"] == "recorte_estrutural"
                    ]
                    with self.assertRaises(ValueError):
                        _render_module("RecorteOnly", [recorte_only])

    def test_sequence_duplicate_and_repeated_word_fail_closed_controls(self) -> None:
        # 1. paragrafo_unico_numerado without closing boundary fails closed; with signature or ANEXO succeeds
        meta_no_end = self._mk_meta(7201, data="2024-06-15", ano=2024)
        txt_no_end = "Art. 1º Regra.\n§ 1º Único numerado.\n"
        ach_no_end, _ = analyze_corpus(
            [meta_no_end], {meta_no_end.urn: parse_norma_text(txt_no_end)}
        )
        f_no_end = [a for a in ach_no_end if a.categoria == "paragrafo_unico_numerado"]
        self.assertEqual(len(f_no_end), 1)
        self.assertEqual(f_no_end[0].extracao, "nao_verificada")
        self.assertNotIn(
            "recorte_estrutural", [ev.papel for ev in f_no_end[0].evidencias]
        )

        for suffix, sid in (
            ("Gabinete do Prefeito, 2024.\n", 7202),
            ("ANEXO I\nTabela.\n", 7203),
        ):
            meta_end = self._mk_meta(sid, data="2024-06-15", ano=2024)
            txt_end = "Art. 1º Regra.\n§ 1º Único numerado.\n" + suffix
            ach_end, _ = analyze_corpus(
                [meta_end], {meta_end.urn: parse_norma_text(txt_end)}
            )
            f_end = [a for a in ach_end if a.categoria == "paragrafo_unico_numerado"]
            self.assertEqual(len(f_end), 1)
            self.assertEqual(f_end[0].extracao, "verificada_no_kernel")
            self.assertEqual(f_end[0].evidencias[-1].papel, "recorte_estrutural")

        # 2. Oversize slice (> 8192 codepoints and > 256 lines) fails closed without recorte_estrutural
        meta_big = self._mk_meta(7204, data="2024-06-15", ano=2024)
        txt_big_chars = "Art. 1º Um.\nArt. 2º " + ("x" * 8300) + ".\nArt. 4º Quatro.\n"
        ach_big, _ = analyze_corpus(
            [meta_big], {meta_big.urn: parse_norma_text(txt_big_chars)}
        )
        f_big = [a for a in ach_big if a.categoria == "salto_numeracao_artigo"]
        self.assertEqual(len(f_big), 1)
        self.assertEqual(f_big[0].extracao, "nao_verificada")
        self.assertNotIn("recorte_estrutural", [ev.papel for ev in f_big[0].evidencias])

        meta_lines = self._mk_meta(7205, data="2024-06-15", ano=2024)
        txt_big_lines = (
            "Art. 1º Um.\nArt. 2º Dois.\n"
            + ("linha de texto\n" * 260)
            + "Art. 4º Quatro.\n"
        )
        ach_lines, _ = analyze_corpus(
            [meta_lines], {meta_lines.urn: parse_norma_text(txt_big_lines)}
        )
        f_lines = [a for a in ach_lines if a.categoria == "salto_numeracao_artigo"]
        self.assertEqual(len(f_lines), 1)
        self.assertEqual(f_lines[0].extracao, "nao_verificada")
        self.assertNotIn(
            "recorte_estrutural", [ev.papel for ev in f_lines[0].evidencias]
        )

        # 3. paragrafo_unico_com_numerado split across two occurrences of Art. 1º is not merged;
        # the strict verifier also rejects the multi-article slice, and an oversize single-occurrence
        # coexistence still fails closed without recorte_estrutural.
        meta_split = self._mk_meta(7206, data="2024-06-15", ano=2024)
        txt_split = (
            "Art. 1º Primeira.\nParágrafo único. Único.\n"
            "Art. 1º Segunda.\n§ 1º Numerado.\n"
        )
        ach_split, _ = analyze_corpus(
            [meta_split], {meta_split.urn: parse_norma_text(txt_split)}
        )
        f_split = [
            a for a in ach_split if a.categoria == "paragrafo_unico_com_numerado"
        ]
        self.assertEqual(f_split, [])
        self.assertFalse(
            verify_coexistencia_paragrafo_unico_strict(txt_split, [1, 100])
        )

        meta_par_big = self._mk_meta(7208, data="2024-06-15", ano=2024)
        txt_par_big = (
            "Art. 1º Caput.\nParágrafo único. Único.\n"
            + ("linha intermediaria\n" * 260)
            + "§ 1º Numerado.\n"
        )
        ach_par_big, _ = analyze_corpus(
            [meta_par_big], {meta_par_big.urn: parse_norma_text(txt_par_big)}
        )
        f_par_big = [
            a for a in ach_par_big if a.categoria == "paragrafo_unico_com_numerado"
        ]
        self.assertEqual(len(f_par_big), 1)
        self.assertEqual(f_par_big[0].extracao, "nao_verificada")
        self.assertNotIn(
            "recorte_estrutural", [ev.papel for ev in f_par_big[0].evidencias]
        )

        # 3b. Malformed alínea heading (`b)Dois;`) between `a)` and `c)` must fail closed
        meta_mal_ali = self._mk_meta(7207, data="2024-06-15", ano=2024)
        txt_mal_ali = "Art. 1º Regra:\nI - item:\na) Um;\nb)Dois;\nc) Três.\n"
        ach_mal_ali, _ = analyze_corpus(
            [meta_mal_ali], {meta_mal_ali.urn: parse_norma_text(txt_mal_ali)}
        )
        f_mal_ali = [a for a in ach_mal_ali if a.categoria == "salto_numeracao_alinea"]
        self.assertEqual(len(f_mal_ali), 1)
        self.assertEqual(f_mal_ali[0].extracao, "nao_verificada")
        self.assertNotIn(
            "recorte_estrutural", [ev.papel for ev in f_mal_ali[0].evidencias]
        )

        # 4. Direct negative controls on strict Python mirrors (mirroring Lean kernel rules)
        self.assertFalse(
            verify_salto_recorte_strict("a) Um;\nb)Dois;\nc) Três.", "alinea", 100, 300)
        )
        self.assertIsNone(decode_repeated_word_pair_strict("conselho  conselho"))
        self.assertIsNone(decode_repeated_word_pair_strict("a×b a×b"))
        self.assertIsNone(decode_repeated_word_pair_strict("a" * 65 + " " + "a" * 65))
        self.assertIsNone(decode_repeated_word_pair_strict("lei, lei"))
        self.assertFalse(
            verify_duplicado_recorte_strict(
                "I - um;\nIIV - invalido;\nI - dois.", "inciso", [100]
            )
        )
        self.assertFalse(
            verify_duplicado_recorte_strict("D) um;\nD) dois.", "inciso", [50000])
        )
        self.assertFalse(
            verify_duplicado_recorte_strict(
                "Art. 1º A:\nI - um;\nArt. 2º B:\nI - dois.", "inciso", [100]
            )
        )
        self.assertFalse(
            verify_duplicado_recorte_strict(
                "Art. 2º A.\nArt. 2º B.", "artigo", [200, 300]
            )
        )
        self.assertFalse(
            verify_salto_recorte_strict(
                "§ 1º Um.\n§ 2º (Revogado).\n§ 3º Três.", "paragrafo", 100, 300
            )
        )
        self.assertFalse(
            verify_salto_recorte_strict(
                "Art. 2º Dois.\n(omissis)\nArt. 4º Quatro.", "artigo", 200, 400
            )
        )
        self.assertFalse(
            verify_salto_recorte_strict(
                "Art. 2º Passa a vigorar com a seguinte redação:\nArt. 4º Quatro.",
                "artigo",
                200,
                400,
            )
        )
        self.assertTrue(
            verify_salto_recorte_strict(
                "Art. 2º Passa a vigorar com a seguinte redac\u0327a\u0303o:\nArt. 4º Quatro.",
                "artigo",
                200,
                400,
            )
        )
        self.assertFalse(
            verify_salto_recorte_strict(
                "Art. 2º Nos termos do\nArt. 4º desta lei.", "artigo", 200, 400
            )
        )
        self.assertFalse(
            verify_coexistencia_paragrafo_unico_strict(
                "Art. 1º Regra.\nParágrafo único. (Revogado).\n§ 1º Numerado.", [1, 100]
            )
        )
        self.assertFalse(
            verify_paragrafo_unico_numerado_strict(
                "Art. 1º Regra.\n§ 1º Único.\n§ 2º (Revogado).\nArt. 2º Vigência.", 100
            )
        )

    def test_six_verified_categories_fail_closed_and_fallback_rules(self) -> None:
        # Deadline without real data_publicacao must stay nao_verificada (never verify /data as /data_publicacao).
        meta_no_pub = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;7002",
            source_id=7002,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="7002",
            ano=2024,
            data="2024-06-15",
            data_publicacao=None,
            ementa="Sem data de publicação",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/7002",
            url_pdf=None,
        )
        text_prazo = "Art. 1º O conselho deverá apresentar até 1º de junho de 2024.\n"
        achados_np, summary_np = analyze_corpus(
            [meta_no_pub], {meta_no_pub.urn: parse_norma_text(text_prazo)}
        )
        prazos_np = [
            a for a in achados_np if a.categoria == "prazo_vencido_na_publicacao"
        ]
        self.assertEqual(len(prazos_np), 1)
        self.assertEqual(prazos_np[0].extracao, "nao_verificada")

        # Tampering /data as /data_publicacao on a verificada_no_kernel claim must fail generation.
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(prazos_np, summary_np, out_dir)
            raw = json.loads((out_dir / "achados.json").read_text(encoding="utf-8"))
            raw[0]["extracao"] = "verificada_no_kernel"
            bad_path = out_dir / "bad_prazo.json"
            bad_path.write_text(json.dumps(raw), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(bad_path, root, module_name="BadPrazo")

        # Historical Cr$ numeral requires /data catalog evidence; dropping data_norma fails generation.
        meta_cr = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:1992-05-10;7003",
            source_id=7003,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="7003",
            ano=1992,
            data="1992-05-10",
            data_publicacao="1992-05-11",
            ementa="Cruzeiros",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/7003",
            url_pdf=None,
        )
        text_cr = "Art. 1º Valor de Cr$ 1.000,00 (dois mil cruzeiros).\n"
        achados_cr, summary_cr = analyze_corpus(
            [meta_cr], {meta_cr.urn: parse_norma_text(text_cr, norma_data=meta_cr.data)}
        )
        nums_cr = [a for a in achados_cr if a.categoria == "numeral_extenso_divergente"]
        self.assertEqual(len(nums_cr), 1)
        self.assertEqual(nums_cr[0].extracao, "verificada_no_kernel")
        self.assertEqual(
            [ev.papel for ev in nums_cr[0].evidencias],
            ["numeral_extenso", "data_norma"],
        )

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(nums_cr, summary_cr, out_dir)
            raw = json.loads((out_dir / "achados.json").read_text(encoding="utf-8"))
            raw[0]["evidencias"] = [
                ev for ev in raw[0]["evidencias"] if ev["papel"] != "data_norma"
            ]
            bad_path = out_dir / "bad_cr.json"
            bad_path.write_text(json.dumps(raw), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(bad_path, root, module_name="BadCr")

        # Extra digit on credit TOTAL line (`TOTAL R$ 100.000,001`) must not be truncated or kernel-verified.
        meta_edge = NormaMeta(
            urn="urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;7004",
            source_id=7004,
            tipo_id=1,
            tipo_sigla="LO",
            tipo_descricao="Lei Ordinária",
            numero="7004",
            ano=2024,
            data="2024-06-15",
            data_publicacao="2024-06-16",
            ementa="Regressões de borda para crédito e multa",
            url_norma="https://sapl.marechalcandidorondon.pr.leg.br/norma/7004",
            url_pdf=None,
        )
        text_trunc_total = (
            "Art. 1º Fica aberto crédito adicional suplementar no valor de R$ 100.000,00:\n"
            "3.3.90.30.0000 - Material de Consumo R$ 40.000,00\n"
            "3.3.90.39.0000 - Serviços R$ 50.000,00\n"
            "TOTAL R$ 100.000,001\n"
        )
        achados_tt, summary_tt = analyze_corpus(
            [meta_edge], {meta_edge.urn: parse_norma_text(text_trunc_total)}
        )
        creds_tt = [
            a for a in achados_tt if a.categoria == "credito_adicional_soma_incorreta"
        ]
        self.assertEqual(len(creds_tt), 1)
        self.assertEqual(creds_tt[0].extracao, "nao_verificada")
        bloco_evs = [ev for ev in creds_tt[0].evidencias if ev.papel == "bloco_credito"]
        self.assertEqual(len(bloco_evs), 1)
        self.assertTrue(bloco_evs[0].trecho_exato.endswith("TOTAL R$ 100.000,001"))

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(creds_tt, summary_tt, out_dir)
            raw = json.loads((out_dir / "achados.json").read_text(encoding="utf-8"))
            raw[0]["extracao"] = "verificada_no_kernel"
            bad_path = out_dir / "bad_trunc_total.json"
            bad_path.write_text(json.dumps(raw), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(bad_path, root, module_name="BadTruncTotal")

        # Nonbreaking space (U+00A0) in fine range must stay nao_verificada (fail closed).
        text_nbsp_fine = (
            "Art. 1º Pela infração ao art. 1º desta Lei, aplicável ao proprietário, "
            "multa de 80 a\u00a030 UFM.\n"
        )
        achados_nb, summary_nb = analyze_corpus(
            [meta_edge], {meta_edge.urn: parse_norma_text(text_nbsp_fine)}
        )
        fines_nb = [a for a in achados_nb if a.categoria == "multa_faixa_invertida"]
        self.assertEqual(len(fines_nb), 1)
        self.assertEqual(fines_nb[0].extracao, "nao_verificada")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(fines_nb, summary_nb, out_dir)
            raw = json.loads((out_dir / "achados.json").read_text(encoding="utf-8"))
            raw[0]["extracao"] = "verificada_no_kernel"
            bad_path = out_dir / "bad_nbsp_fine.json"
            bad_path.write_text(json.dumps(raw), encoding="utf-8")
            with self.assertRaises(ValueError):
                generate_lean(bad_path, root, module_name="BadNbspFine")

    def test_chunk_lean_text_and_fonte_trecho_lit_chunking(self) -> None:
        from scripts.gen_lean import (
            _MAX_LEAN_STR_CHUNK_BYTES,
            _chunk_lean_text,
            _fonte_trecho_lit,
        )

        sample = (
            "Art. 1º Dispõe sobre o órgão público — seção única.\n"
            + (
                "§ 1º Acentuação portuguesa: ação, órgão, função, execução e orçamento.\n"
                * 6
            )
            + ("palavra_longa_com_acentuação_çãõéíóú_" * 12)
        )
        chunks = _chunk_lean_text(sample)
        self.assertGreater(len(chunks), 3)
        self.assertEqual("".join(chunks), sample)
        for chunk in chunks:
            self.assertTrue(chunk)
            self.assertLessEqual(len(chunk.encode("utf-8")), _MAX_LEAN_STR_CHUNK_BYTES)

        base_ev = {
            "papel": "recorte_estrutural",
            "tipo_fonte": "texto_extraido",
            "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;1",
            "source_id": 1,
            "snapshot": "txt/1.txt",
            "sha256": "a" * 64,
            "trecho_exato": sample,
            "inicio": 0,
            "fim": len(sample),
            "linha_inicio": 1,
            "linha_fim": 8,
        }
        lit_long = _fonte_trecho_lit(base_ev)
        self.assertIn('trechoExato := "", ', lit_long)
        self.assertIn("trechoPartes := [", lit_long)

        lit_credit = _fonte_trecho_lit({**base_ev, "papel": "bloco_credito"})
        self.assertIn('trechoExato := "", ', lit_credit)
        self.assertIn("trechoPartes := [", lit_credit)

        lit_short = _fonte_trecho_lit(
            {**base_ev, "trecho_exato": "Art. 1º Curto.\nArt. 1º Fim."}
        )
        self.assertNotIn("trechoPartes", lit_short)

        lit_non_chunkable = _fonte_trecho_lit({**base_ev, "papel": "data_citada"})
        self.assertNotIn("trechoPartes", lit_non_chunkable)

    def test_bounded_lake_build_flags_and_env(self) -> None:
        from dataclasses import replace

        from scripts.city_config import load_city
        from scripts.run_mcr import _run_lake_build, emit_and_verify_outputs

        repo_root = Path(__file__).resolve().parent.parent
        lakefile = (repo_root / "lakefile.toml").read_text(encoding="utf-8")
        self.assertIn('moreLeanArgs = ["-M", "2048"]', lakefile)

        taskfile = (repo_root / "Taskfile.yaml").read_text(encoding="utf-8")
        build_block = re.search(r"(?ms)^  build:\n(.*?)(?=^  \S|\Z)", taskfile)
        self.assertIsNotNone(build_block)
        assert build_block is not None
        self.assertIn(
            "LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-{{max 1 (div numCPU 2)}}} lake --fail-fast build",
            build_block.group(1),
        )

        for cpus, env, expected in [
            (12, {}, "6"),
            (1, {}, "1"),
            (12, {"LEAN_NUM_THREADS": "2"}, "2"),
        ]:
            with (
                self.subTest(cpus=cpus, env=env),
                mock.patch.dict(os.environ, env, clear=True),
                mock.patch("os.cpu_count", return_value=cpus),
                mock.patch("scripts.run_mcr.subprocess.run") as mock_run,
            ):
                mock_run.return_value = mock.Mock(returncode=0)
                self.assertEqual(_run_lake_build(repo_root), 0)
                args, kwargs = mock_run.call_args
                self.assertEqual(args[0], ["lake", "--fail-fast", "build"])
                self.assertEqual(kwargs["env"]["LEAN_NUM_THREADS"], expected)

                self.assertEqual(
                    _run_lake_build(repo_root, target="BrLawAchadosMcr"), 0
                )
                args, kwargs = mock_run.call_args
                self.assertEqual(
                    args[0], ["lake", "--fail-fast", "build", "BrLawAchadosMcr"]
                )
                self.assertEqual(kwargs["env"]["LEAN_NUM_THREADS"], expected)

        alt_city = replace(
            load_city("mcr"), slug="alt", hostname="alt.lean.caarlos0.dev"
        )
        achados, summary = _run_fixture(
            [
                (
                    _make_meta(91, "LO", "91", "2024-06-15"),
                    "Art. 1º Prazo: 31 de abril de 2024.\n",
                )
            ]
        )
        with (
            tempfile.TemporaryDirectory() as tmp,
            mock.patch("scripts.run_mcr._run_lake_build", return_value=0) as mock_build,
        ):
            root = Path(tmp)
            out_dir = root / "resultados" / "alt"
            rc = emit_and_verify_outputs(
                achados,
                summary,
                out_dir,
                root,
                verify_lean=True,
                city=alt_city,
            )
            self.assertEqual(rc, 0)
            mock_build.assert_called_once_with(root, target="BrLawAchadosAlt")
            self.assertTrue((root / "BrLaw" / "Achados" / "Alt.lean").is_file())
            self.assertTrue((root / "BrLaw" / "Achados" / "AltRoot.lean").is_file())

            with self.assertRaisesRegex(ValueError, "does not match city"):
                emit_and_verify_outputs(
                    achados,
                    summary,
                    out_dir,
                    root,
                    verify_lean=False,
                    module_name="Mcr",
                    city=alt_city,
                )

            with self.assertRaisesRegex(ValueError, "does not match city"):
                emit_and_verify_outputs(
                    achados,
                    summary,
                    out_dir,
                    root,
                    verify_lean=False,
                    module_name="Alt",
                )

    def test_city_scoped_lean_generation_isolates_cities_and_preserves_proof_urls(
        self,
    ) -> None:
        from dataclasses import replace

        from scripts.city_config import load_city
        from scripts.gen_lean import _fits_shard

        repo_root = Path(__file__).resolve().parent.parent
        mcr_urls = _index_lean_theorems(repo_root, module_prefix="Mcr")
        self.assertEqual(
            mcr_urls.get("data_imp_96df5c871d7ff8a4"),
            "https://github.com/caarlos0/lean-brlaw/blob/main/BrLaw/Achados/Mcr_data_impossivel.lean#L16",
        )

        mcr_entries = [
            (
                _make_meta(i, "LO", str(i), "2024-06-15"),
                "Art. 1º Prazo: 31 de abril de 2024.\n",
            )
            for i in range(1, 4)
        ]
        alt_entries = [
            (
                _make_meta(10 + i, "LO", str(10 + i), "2024-06-15"),
                "Art. 1º Um.\nArt. 3º Três.\n",
            )
            for i in range(1, 4)
        ]
        mcr2_entries = [
            (
                _make_meta(20, "LO", "20", "2024-06-15"),
                "Art. 1º Prazo: 31 de abril de 2024.\n",
            )
        ]

        fine_audit = {
            "ranges": [
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;1",
                    "norma": "LO 1/2024",
                    "artigo": 100,
                    "paragrafo": 0,
                    "inciso": 0,
                    "range_start": 0,
                    "range_end": 25,
                    "unit": "UFM",
                    "min_value": 10,
                    "max_value": 20,
                    "operative": True,
                    "ordered": True,
                }
            ],
            "pairs": [],
        }

        def _populate(root: Path, order: list[str]) -> dict[str, bytes]:
            datasets = {
                "Mcr": (mcr_entries, True),
                "Alt": (alt_entries, False),
                "Mcr2": (mcr2_entries, False),
            }
            for mod in order:
                rows, with_faixas = datasets[mod]
                out = root / "resultados" / mod.lower()
                findings, summary = _run_fixture(rows)
                write_results(findings, summary, out)
                if with_faixas:
                    (out / "faixas_multa.json").write_text(
                        json.dumps(fine_audit), encoding="utf-8"
                    )
                generate_lean(out / "achados.json", root, module_name=mod, shard_size=2)
            snapshot = {
                "Achados.lean": (root / "BrLaw" / "Achados.lean").read_bytes(),
                **{
                    p.name: p.read_bytes()
                    for p in sorted((root / "BrLaw" / "Achados").glob("*.lean"))
                },
            }
            return snapshot

        with (
            tempfile.TemporaryDirectory() as tmp_a,
            tempfile.TemporaryDirectory() as tmp_b,
        ):
            root_a = Path(tmp_a)
            root_b = Path(tmp_b)
            snap_a = _populate(root_a, ["Mcr", "Alt", "Mcr2"])
            snap_b = _populate(root_b, ["Mcr2", "Alt", "Mcr"])
            self.assertEqual(snap_a, snap_b)

            shards_dir = root_a / "BrLaw" / "Achados"
            mcr_root_text = (shards_dir / "McrRoot.lean").read_text(encoding="utf-8")
            alt_root_text = (shards_dir / "AltRoot.lean").read_text(encoding="utf-8")
            mcr2_root_text = (shards_dir / "Mcr2Root.lean").read_text(encoding="utf-8")
            agg_text = (root_a / "BrLaw" / "Achados.lean").read_text(encoding="utf-8")

            self.assertIn("import BrLaw.Achados.McrFaixas", mcr_root_text)
            self.assertNotIn("BrLaw.Achados.Alt", mcr_root_text)
            self.assertNotIn("BrLaw.Achados.Mcr2", mcr_root_text)
            self.assertNotIn("BrLaw.Achados.McrRoot", mcr_root_text)

            self.assertNotIn("BrLaw.Achados.Mcr", alt_root_text)
            self.assertNotIn("BrLaw.Achados.AltRoot", alt_root_text)
            self.assertEqual(mcr2_root_text, "import BrLaw.Achados.Mcr2\n")

            all_stems = sorted(p.stem for p in shards_dir.glob("*.lean"))
            self.assertEqual(
                [
                    line.removeprefix("import BrLaw.Achados.")
                    for line in agg_text.splitlines()
                    if line.startswith("import BrLaw.Achados.")
                ],
                all_stems,
            )

            # Regenerating Mcr (dropping Faixas and shrinking to a single shard)
            # leaves Alt and Mcr2 files byte-identical and preserves mtimes.
            preserved = {
                p: p.read_bytes()
                for p in shards_dir.glob("*.lean")
                if p.name.startswith(("Alt", "Mcr2"))
            }
            self.assertGreaterEqual(len(preserved), 4)
            for p in preserved:
                os.utime(p, (1, 1))

            mcr_out = root_a / "resultados" / "mcr"
            (mcr_out / "faixas_multa.json").unlink()
            mcr_small, mcr_small_summary = _run_fixture(mcr_entries[:1])
            write_results(mcr_small, mcr_small_summary, mcr_out)
            generate_lean(
                mcr_out / "achados.json", root_a, module_name="Mcr", shard_size=2
            )

            self.assertTrue((shards_dir / "Mcr.lean").is_file())
            self.assertFalse((shards_dir / "McrFaixas.lean").exists())
            self.assertEqual(list(shards_dir.glob("Mcr_*.lean")), [])
            for p, expected_bytes in preserved.items():
                self.assertTrue(p.is_file(), f"Deleted foreign shard {p.name}")
                self.assertEqual(p.read_bytes(), expected_bytes)
                self.assertEqual(p.stat().st_mtime, 1)

            agg_after = (root_a / "BrLaw" / "Achados.lean").read_text(encoding="utf-8")
            self.assertEqual(
                [
                    line.removeprefix("import BrLaw.Achados.")
                    for line in agg_after.splitlines()
                    if line.startswith("import BrLaw.Achados.")
                ],
                sorted(p.stem for p in shards_dir.glob("*.lean")),
            )

            # Identical theorem names in two cities resolve to each city's own proof URL.
            shared_findings, shared_summary = _run_fixture(mcr_entries[:1])
            shared_thm = shared_findings[0].teorema
            alt_out = root_a / "resultados" / "alt"
            write_results(shared_findings, shared_summary, alt_out)
            generate_lean(
                alt_out / "achados.json", root_a, module_name="Alt", shard_size=2
            )
            mcr_city = load_city("mcr")
            alt_city = replace(mcr_city, slug="alt", hostname="alt.lean.caarlos0.dev")

            generate_site(mcr_out, root_a / "docs" / "index.html", city=mcr_city)
            mcr_site_rows = _load_generated_site(root_a / "docs" / "index.html")[
                "payload"
            ]["rows"]
            self.assertEqual(mcr_site_rows[0]["teorema"], shared_thm)
            self.assertIn("/BrLaw/Achados/Mcr.lean#L", mcr_site_rows[0]["url_prova"])

            generate_site(alt_out, root_a / "docs" / "index.html", city=alt_city)
            alt_site_rows = _load_generated_site(root_a / "docs" / "index.html")[
                "payload"
            ]["rows"]
            self.assertEqual(alt_site_rows[0]["teorema"], shared_thm)
            self.assertIn("/BrLaw/Achados/Alt.lean#L", alt_site_rows[0]["url_prova"])

            # Shard bounds: <= 80 items and <= 4,000 scanned chars (with singleton exception).
            self.assertTrue(_fits_shard([{"extracao": "nao_verificada"}] * 80, 80))
            self.assertFalse(_fits_shard([{"extracao": "nao_verificada"}] * 81, 80))
            big_item = {
                "extracao": "verificada_no_kernel",
                "evidencias": [
                    {"tipo_fonte": "texto_extraido", "trecho_exato": "x" * 4_001}
                ],
            }
            self.assertTrue(_fits_shard([big_item], 80))
            self.assertFalse(_fits_shard([big_item, big_item], 80))

    def test_fine_witness_sharding_boundaries_cleanup_and_isolation(self) -> None:
        from scripts.city_config import is_city_faixas_module, is_city_lean_module

        # Predicate boundary checks for base, split, and foreign stems.
        self.assertTrue(is_city_faixas_module("McrFaixas", "Mcr"))
        self.assertTrue(is_city_faixas_module("McrFaixas_testemunhos", "Mcr"))
        self.assertTrue(is_city_faixas_module("McrFaixas_testemunhos01", "Mcr"))
        self.assertFalse(is_city_faixas_module("McrFaixas_testemunhos2", "Mcr"))
        self.assertFalse(is_city_faixas_module("McrFaixas_other", "Mcr"))
        self.assertFalse(is_city_faixas_module("Mcr2Faixas_testemunhos0", "Mcr"))
        self.assertTrue(is_city_lean_module("McrFaixas_testemunhos0", "Mcr"))
        self.assertFalse(is_city_lean_module("McrFaixas_other", "Mcr"))
        self.assertFalse(is_city_lean_module("Mcr2Faixas_testemunhos0", "Mcr"))

        def _make_range(i: int) -> dict:
            return {
                "urn": f"urn:lex:br;parana;mcr:municipal:lei:2024-01-01;{i}",
                "norma": f"LO {i}/2024",
                "artigo": i * 100,
                "paragrafo": 0,
                "inciso": 0,
                "range_start": 10,
                "range_end": 40,
                "min_value": 100,
                "max_value": 500 + i,
                "unit": "UFM",
                "operative": True,
                "ordered": True,
            }

        def _make_pair(i: int) -> dict:
            return {
                "urn1": f"urn:lex:br;parana;mcr:municipal:lei:2024-01-01;{i}",
                "norma1": f"LO {i}/2024",
                "artigo1": 100,
                "paragrafo1": 0,
                "inciso1": 0,
                "lo1": 100,
                "hi1": 300,
                "range_start1": 10,
                "range_end1": 30,
                "urn2": f"urn:lex:br;parana;mcr:municipal:lei:2024-01-02;{i}",
                "norma2": f"LO {1000 + i}/2024",
                "artigo2": 200,
                "paragrafo2": 0,
                "inciso2": 0,
                "lo2": 200,
                "hi2": 400,
                "range_start2": 50,
                "range_end2": 80,
                "unit": "UFM",
                "offense_key": f"offense:{i}",
                "liable_party": "proprietario",
                "qualifiers": [],
                "compatible": True,
            }

        def _public_theorem_count(path: Path) -> int:
            return sum(
                1
                for line in path.read_text(encoding="utf-8").splitlines()
                if line.startswith("theorem ")
            )

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out = root / "resultados" / "mcr"
            out.mkdir(parents=True)
            achados_path = out / "achados.json"
            achados_path.write_text("[]", encoding="utf-8")
            faixas_path = out / "faixas_multa.json"
            shards_dir = root / "BrLaw" / "Achados"
            shards_dir.mkdir(parents=True)

            # Seed foreign files to verify isolation across split, shrink, and drop.
            foreign = {
                shards_dir / "AltFaixas.lean": b"-- foreign AltFaixas\n",
                shards_dir / "Mcr2Faixas_testemunhos0.lean": b"-- foreign Mcr2\n",
                shards_dir / "McrFaixas_other.lean": b"-- foreign suffix\n",
            }
            for fpath, data in foreign.items():
                fpath.write_bytes(data)
                os.utime(fpath, (1, 1))

            # 80 witnesses (60 ranges + 20 pairs) stay in a single McrFaixas.lean file.
            audit_80 = {
                "ranges": [_make_range(i) for i in range(1, 61)],
                "pairs": [_make_pair(i) for i in range(1, 21)],
            }
            faixas_path.write_text(json.dumps(audit_80), encoding="utf-8")
            self.assertEqual(generate_lean(achados_path, root, module_name="Mcr"), 0)
            self.assertTrue((shards_dir / "McrFaixas.lean").is_file())
            self.assertEqual(list(shards_dir.glob("McrFaixas_testemunhos*.lean")), [])
            self.assertEqual(_public_theorem_count(shards_dir / "McrFaixas.lean"), 80)

            # 81 witnesses (61 ranges + 20 pairs) split into McrFaixas_testemunhos[01]*.lean
            # with <= 80 theorems each, own file heading, and shared namespace.
            audit_81 = {
                "ranges": [_make_range(i) for i in range(1, 62)],
                "pairs": [_make_pair(i) for i in range(1, 21)],
            }
            faixas_path.write_text(json.dumps(audit_81), encoding="utf-8")
            self.assertEqual(generate_lean(achados_path, root, module_name="Mcr"), 0)
            self.assertFalse((shards_dir / "McrFaixas.lean").exists())
            split_shards = sorted(shards_dir.glob("McrFaixas_testemunhos*.lean"))
            self.assertGreaterEqual(len(split_shards), 2)
            total_witness_theorems = 0
            for shard in split_shards:
                self.assertTrue(is_city_faixas_module(shard.stem, "Mcr"))
                text = shard.read_text(encoding="utf-8")
                n_thms = _public_theorem_count(shard)
                self.assertGreater(n_thms, 0)
                self.assertLessEqual(n_thms, 80)
                total_witness_theorems += n_thms
                self.assertIn(f"# BrLaw.Achados.{shard.stem}", text)
                self.assertIn("namespace BrLaw.Achados.McrFaixas", text)
                self.assertIn("end BrLaw.Achados.McrFaixas", text)
            self.assertEqual(total_witness_theorems, 81)

            expected_mcr_imports = sorted(
                [
                    "import BrLaw.Achados.Mcr",
                    *(f"import BrLaw.Achados.{s.stem}" for s in split_shards),
                ]
            )
            self.assertEqual(
                (shards_dir / "McrRoot.lean").read_text(encoding="utf-8").splitlines(),
                expected_mcr_imports,
            )
            agg_imports = [
                line.removeprefix("import BrLaw.Achados.")
                for line in (root / "BrLaw" / "Achados.lean")
                .read_text(encoding="utf-8")
                .splitlines()
                if line.startswith("import BrLaw.Achados.")
            ]
            self.assertEqual(
                agg_imports, sorted(p.stem for p in shards_dir.glob("*.lean"))
            )

            # Reversed input order produces byte-identical split shards.
            snap_forward = {s.name: s.read_bytes() for s in split_shards}
            audit_81_rev = {
                "ranges": list(reversed(audit_81["ranges"])),
                "pairs": list(reversed(audit_81["pairs"])),
            }
            faixas_path.write_text(json.dumps(audit_81_rev), encoding="utf-8")
            self.assertEqual(generate_lean(achados_path, root, module_name="Mcr"), 0)
            snap_reverse = {
                s.name: s.read_bytes()
                for s in sorted(shards_dir.glob("McrFaixas_testemunhos*.lean"))
            }
            self.assertEqual(snap_forward, snap_reverse)

            # Shrink back to 2 witnesses removes all split files and restores McrFaixas.lean.
            audit_2 = {"ranges": [_make_range(1)], "pairs": [_make_pair(1)]}
            faixas_path.write_text(json.dumps(audit_2), encoding="utf-8")
            self.assertEqual(generate_lean(achados_path, root, module_name="Mcr"), 0)
            self.assertTrue((shards_dir / "McrFaixas.lean").is_file())
            self.assertEqual(list(shards_dir.glob("McrFaixas_testemunhos*.lean")), [])
            self.assertEqual(_public_theorem_count(shards_dir / "McrFaixas.lean"), 2)

            # Dropping to 0 eligible witnesses removes McrFaixas.lean and updates roots.
            faixas_path.write_text(
                json.dumps({"ranges": [], "pairs": []}), encoding="utf-8"
            )
            self.assertEqual(generate_lean(achados_path, root, module_name="Mcr"), 0)
            self.assertFalse((shards_dir / "McrFaixas.lean").exists())
            self.assertEqual(list(shards_dir.glob("McrFaixas_testemunhos*.lean")), [])
            self.assertEqual(
                (shards_dir / "McrRoot.lean").read_text(encoding="utf-8"),
                "import BrLaw.Achados.Mcr\n",
            )

            # Foreign files stayed byte-identical with untouched mtimes throughout.
            for fpath, expected_bytes in foreign.items():
                self.assertTrue(fpath.is_file(), f"Deleted foreign file {fpath.name}")
                self.assertEqual(fpath.read_bytes(), expected_bytes)
                self.assertEqual(fpath.stat().st_mtime, 1)

    def test_generate_site_home_view_and_shared_footer(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            achados = [
                {
                    "id": "MCR-00001",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://example.org/norma/1001",
                    "norma_alvo": "LO 10/2010",
                    "url_alvo": "https://example.org/norma/10",
                    "detalhe": "Cita norma revogada",
                    "trecho": "Art. 1º Aplica-se a Lei 10/2010.",
                    "teorema": "thm_1",
                },
            ]
            resumo = {
                "normas_no_catalogo": 10,
                "normas_com_texto": 9,
                "normas_revogadas_detectadas": 1,
                "total_achados": 1,
                "revogadas": {},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=root / "missing-data")
            site = _load_generated_site(out_html)
            html = site["html"]

            # Primary nav order: Início, Auditoria, Achados, Catálogo
            idx_home = html.index('id="tab-home"')
            idx_audit = html.index('id="tab-audit"')
            idx_findings = html.index('id="tab-findings"')
            idx_cat = html.index('id="tab-catalog"')
            self.assertLess(idx_home, idx_audit)
            self.assertLess(idx_audit, idx_findings)
            self.assertLess(idx_findings, idx_cat)

            # Extract Home, Audit, Findings, and shared footer blocks
            self.assertEqual(html.count('<main class="content">'), 1)
            home_html = _extract_element_by_id(html, "view-home")
            audit_html = _extract_element_by_id(html, "view-audit")
            findings_html = _extract_element_by_id(html, "view-findings")
            foot_match = re.search(
                r'<footer class="site-foot">(.*?)</footer>', html, re.S
            )
            self.assertIsNotNone(home_html)
            self.assertIsNotNone(audit_html)
            self.assertIsNotNone(findings_html)
            self.assertIsNotNone(foot_match)
            assert home_html is not None
            assert audit_html is not None
            assert findings_html is not None
            foot_html = foot_match.group(1)

            # Shared footer follows the last <main>
            self.assertGreater(
                html.index('<footer class="site-foot">'), html.rindex("</main>")
            )

            # Home headings, plain-language disclaimer, and CTA hash anchors
            self.assertIn(
                "<h1>Auditoria da legislação de Marechal Cândido Rondon</h1>", home_html
            )
            self.assertIn("Marechal Cândido Rondon", home_html)
            self.assertNotIn("em linguagem clara", html.lower())
            self.assertNotIn("home-eyebrow", home_html)
            self.assertNotIn("home-section-kicker", home_html)
            self.assertNotIn("Metodologia", home_html)
            self.assertIn("O que este projeto faz", home_html)
            self.assertIn("O que é Lean?", home_html)
            intro_match = re.search(
                r"<h2>O que este projeto faz</h2>(.*?)<h2>O que é Lean\?</h2>",
                home_html,
                re.S,
            )
            self.assertIsNotNone(intro_match)
            intro_html = _normalize_html_ws(intro_match.group(1))
            intro_text = re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", intro_html)).strip()
            self.assertEqual(
                intro_text,
                "Coleta as leis públicas do SAPL da Câmara, extrai o texto para consulta aberta e confere "
                "regras objetivas (datas impossíveis, artigos duplicados, somas orçamentárias erradas e "
                "citações a leis revogadas) usando Lean 4.",
            )
            self.assertIn(
                '<a href="https://sapl.marechalcandidorondon.pr.leg.br/" target="_blank" rel="noopener noreferrer">'
                '<abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr></a>',
                intro_html,
            )
            self.assertIn(
                '<a href="https://lean-lang.org/" target="_blank" rel="noopener noreferrer"><i>Lean 4</i></a>',
                intro_html,
            )
            lean_match = re.search(
                r"<h2>O que é Lean\?</h2>(.*?)<h2>O que é um achado\?</h2>",
                home_html,
                re.S,
            )
            self.assertIsNotNone(lean_match)
            lean_text = re.sub(
                r"\s+", " ", re.sub(r"<[^>]+>", "", lean_match.group(1))
            ).strip()
            home_html_norm = _normalize_html_ws(home_html)
            audit_html_norm = _normalize_html_ws(audit_html)
            self.assertIn("teoremas matemáticos", lean_text)
            self.assertIn("O que é um achado?", home_html_norm)
            self.assertIn("não decide se uma lei é válida ou inválida", home_html_norm)
            self.assertIn("não substitui decisão judicial", home_html_norm)
            self.assertNotIn(
                "Uma mesma norma pode ter múltiplos achados.", home_html_norm
            )
            self.assertNotIn(
                "Por padrão, a regra se aplica a valores extraídos pelo parser Python",
                audit_html_norm,
            )
            self.assertIn(
                "Uma mesma norma pode ter múltiplos achados.", audit_html_norm
            )
            self.assertNotIn("Por padrão, o Lean prova", findings_html)
            self.assertIn(
                'Por padrão, a regra se aplica a valores extraídos pelo parser Python; a verificação no kernel do Lean confirma a proposição codificada, mas não garante a fidelidade do <abbr title="Portable Document Format">PDF</abbr>, <abbr title="Reconhecimento Óptico de Caracteres">OCR</abbr> ou dos metadados do <abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr>. Clique em qualquer achado para ver detalhes, trechos e hash da fonte.',
                _normalize_html_ws(findings_html),
            )
            self.assertIn(
                '<option value="ELO">Emenda à Lei Orgânica (ELO)</option>', html
            )
            self.assertIn('ELO: "Emenda à Lei Orgânica"', site["app_js"])
            self.assertIn(
                'class="btn-primary" id="home-cta-findings" href="./achados"',
                home_html_norm,
            )
            self.assertIn(
                'class="btn-secondary" id="home-cta-catalog" href="./catalogo"',
                home_html_norm,
            )
            self.assertNotIn("BrLaw", home_html)

            # Framed legislature ranking panel sits after #home-stats and before explanatory sections
            idx_home_stats = home_html.index('id="home-stats"')
            idx_home_leg = home_html.index('id="home-legislature-panel"')
            idx_home_about = home_html.index('id="home-about"')
            idx_home_pipeline = home_html.index('id="home-pipeline"')
            idx_home_explanations = home_html.index('id="home-explanations"')
            self.assertLess(idx_home_stats, idx_home_leg)
            self.assertLess(idx_home_leg, idx_home_about)
            self.assertLess(idx_home_about, idx_home_pipeline)
            self.assertLess(idx_home_pipeline, idx_home_explanations)
            self.assertEqual(home_html.count('id="home-pipeline"'), 1)

            pipeline_match = re.search(
                r'<section\s+class="home-pipeline"\s+id="home-pipeline"[^>]*>(.*?)</section>',
                home_html,
                re.S,
            )
            self.assertIsNotNone(pipeline_match)
            pipeline_html = pipeline_match.group(1)
            pipeline_html_norm = _normalize_html_ws(pipeline_html)
            self.assertIn("Como o pipeline funciona", pipeline_html_norm)
            self.assertIn(
                "Na auditoria formal, os metadados do SAPL seguem direto às regras, sem passar pelo PDF. Nas execuções verificadas, o kernel do Lean 4 (<code>decide +kernel</code>) checa proposições em todas as categorias: decodifica o trecho citado quando aplicável e checa a regra sobre valores extraídos pelo analisador nos demais casos.",
                pipeline_html_norm,
            )
            self.assertIn(
                "Os escores heurísticos podem aparecer no catálogo do painel. Eles não entram nas provas do Lean 4 nem comprovam autoria por IA.",
                pipeline_html_norm,
            )
            self.assertNotIn("sem lean", pipeline_html_norm.lower())
            self.assertNotIn("Prova da proposição", pipeline_html_norm)
            self.assertNotIn(
                "Modo opcional: execução sem o kernel do Lean", pipeline_html_norm
            )
            self.assertNotIn(
                "Estamos trabalhando para provar todos os achados no Lean",
                pipeline_html_norm,
            )
            self.assertNotIn(
                "Em andamento: provar todos os achados no Lean", pipeline_html_norm
            )
            self.assertNotIn("Sem verificação no Lean", pipeline_html_norm)
            self.assertNotIn("26 categorias", pipeline_html_norm)
            self.assertIn(
                "O Lean verifica a proposição codificada.", pipeline_html_norm
            )
            self.assertIn("Exemplo ilustrativo", pipeline_html_norm)
            self.assertIn("Data impossível em texto legislativo", pipeline_html_norm)
            self.assertNotIn("LO 2157/1989", pipeline_html_norm)
            self.assertNotIn("linha 145 do texto extraído", pipeline_html_norm)
            self.assertIn("31 de novembro", pipeline_html_norm)
            self.assertIn(
                "Proposição: decodificação da data citada e checagem da regra de calendário; novembro não tem dia 31.",
                pipeline_html_norm,
            )
            self.assertRegex(
                pipeline_html_norm,
                r'<a href="https://sapl\.marechalcandidorondon\.pr\.leg\.br/" target="_blank" rel="noopener noreferrer">\s*Consultar portal SAPL\s*</a>',
            )
            self.assertRegex(
                pipeline_html_norm,
                r'<a id="home-pipeline-audit-link" href="\./achados">\s*Ver achados na auditoria\s*</a>',
            )
            self.assertNotIn("kernel_verified", pipeline_html)
            self.assertNotIn("verificada pelo Lean", pipeline_html)
            decoded_pipeline = html_unescape(pipeline_html)
            self.assertNotIn("\u2192", pipeline_html)
            self.assertNotIn("\u2197", pipeline_html)
            self.assertNotIn("\u2192", decoded_pipeline)
            self.assertNotIn("\u2197", decoded_pipeline)

            assert_shared_pipeline_diagram(self, pipeline_html)
            self.assertRegex(
                home_html_norm,
                r'<h2 class="panel-title" id="home-legislature-title">\s*Achados por legislatura\s*</h2>',
            )
            self.assertIn('id="home-legislature-chart"', home_html)
            self.assertNotIn('id="home-legislature-metric-total"', home_html)
            self.assertNotIn('id="home-legislature-metric-rate"', home_html)
            self.assertNotIn("Ordenar ranking por", home_html)
            self.assertNotIn("Achados por 100 normas", home_html)
            self.assertRegex(
                home_html_norm,
                r'id="home-legislature-audit-link" href="\./auditoria">\s*Ver detalhes na auditoria\s*</a>',
            )
            self.assertNotIn("↗", home_html)
            self.assertNotIn("→", home_html)

            # Methodology stays in #home-explanations; glossary lives once in the shared footer
            self.assertEqual(html.count('id="glossary"'), 1)
            self.assertEqual(html.count('id="glossary-count"'), 1)
            self.assertNotIn('id="home-glossary-disclosure"', html)
            mains = re.findall(r"<main\b[^>]*>(.*?)</main>", html, re.S)
            self.assertEqual(len(mains), 1)
            self.assertEqual(html.count('class="city-view"'), 4)
            for main_html in mains:
                self.assertNotIn('id="glossary"', main_html)
                self.assertNotIn('id="glossary-count"', main_html)
            self.assertIn(
                '<abbr title="Lei Complementar">LC</abbr> 95/1998', home_html_norm
            )
            self.assertIn("LC 107/2001", home_html_norm)
            self.assertIn("<cite>Lei Complementar nº 95/1998</cite>", home_html_norm)
            self.assertIn("<cite>Lei Complementar nº 107/2001</cite>", home_html_norm)
            self.assertIn(
                '<abbr title="Uniform Resource Name">URN</abbr>', home_html_norm
            )
            self.assertIn("LexML URN", home_html_norm)
            self.assertIn("decide +kernel", home_html_norm)
            self.assertNotIn("<footer", audit_html)
            self.assertNotIn("<footer", findings_html)

            # Shared footer: closed glossary disclosure plus source and repo links, no methodology block
            details_matches = re.findall(
                r"<details\b([^>]*)>(.*?)</details>", foot_html, re.S
            )
            self.assertEqual(len(details_matches), 1)
            details_attrs, details_body = details_matches[0]
            details_body_norm = _normalize_html_ws(details_body)
            foot_html_norm = _normalize_html_ws(foot_html)
            self.assertNotRegex(details_attrs, r"\bopen\b")
            self.assertIn("<summary", details_body_norm)
            self.assertIn("O que significa cada categoria", details_body_norm)
            self.assertIn('id="glossary"', details_body_norm)
            self.assertIn('id="glossary-count"', details_body_norm)
            self.assertIn(
                '<span id="glossary-count"></span><cite><abbr title="Lei Complementar">LC</abbr> 95/1998</cite> · <cite>LC 107/2001</cite>',
                details_body_norm,
            )
            self.assertIn(
                '<div class="site-foot-meta">',
                foot_html_norm,
            )
            self.assertIn(
                '<abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr> da Câmara Municipal',
                foot_html_norm,
            )
            self.assertIn("GitHub", foot_html_norm)
            self.assertIn(
                '<span>Por <a href="https://caarlos0.dev" target="_blank" rel="noopener noreferrer">Carlos Becker</a></span>',
                foot_html_norm,
            )
            self.assertIn(
                'href="mailto:carlos+lean@becker.software?subject=Problemas%20ou%20sugest%C3%B5es%20-%20Marechal%20C%C3%A2ndido%20Rondon"',
                foot_html_norm,
            )
            self.assertIn("Reportar problemas ou sugestões", foot_html_norm)
            legal_caveat = (
                "Um achado não decide se uma lei é válida ou inválida e não substitui "
                "decisão judicial nem parecer jurídico oficial."
            )
            self.assertIn(legal_caveat, home_html_norm)
            self.assertNotIn(legal_caveat, foot_html_norm)
            self.assertNotIn("Padrão:", foot_html_norm)
            self.assertNotIn("Prova:", foot_html_norm)
            self.assertNotIn("decide +kernel", foot_html_norm)
            self.assertNotIn("Metodologia:", foot_html_norm)

            # Routing and search/shortcut guards
            self.assertIn("parseRoute", site["app_js"])
            self.assertIn("navigateRoute", site["app_js"])
            self.assertIn('base === "inicio"', site["app_js"])
            self.assertIn('base === "achados"', site["app_js"])
            self.assertIn('base === "catalogo"', site["app_js"])
            self.assertIn(
                'if (activeView !== "findings" && activeView !== "catalog") return;',
                site["app_js"],
            )

    def test_back_from_catalog_closes_law_modal(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            (data_dir / "txt").mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            catalog = [
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;100",
                    "source_id": 101,
                    "tipo_sigla": "LO",
                    "numero": "100",
                    "ano": 2020,
                    "data": "2020-02-10",
                    "ementa": "Lei de teste.",
                    "url_norma": "https://example.org/norma/101",
                    "url_pdf": None,
                },
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )
            (data_dir / "txt" / "101.txt").write_text(
                "Art. 1º Texto da lei.", encoding="utf-8"
            )
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 1,
                        "normas_com_texto": 1,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": 0,
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)

            laws_json = (docs_dir / "laws.json").read_text(encoding="utf-8")
            txt_2020_json = (docs_dir / "txt" / "2020.json").read_text(encoding="utf-8")

            harness = root / "test_back_modal.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import vm from "node:vm";

const elements = new Map();
function makeEl(id) {{
  const listeners = new Map();
  const classes = new Set();
  const attrs = new Map();
  const el = {{
    id,
    style: {{ display: "" }},
    value: "",
    textContent: "",
    innerHTML: "",
    open: false,
    disabled: false,
    placeholder: "",
    parentElement: {{ clientWidth: 600 }},
    classList: {{
      toggle(name, force) {{
        if (force) classes.add(name);
        else classes.delete(name);
      }},
      contains(name) {{ return classes.has(name); }},
    }},
    addEventListener(type, fn) {{
      if (!listeners.has(type)) listeners.set(type, []);
      listeners.get(type).push(fn);
    }},
    dispatchEvent(type, ev = {{}}) {{
      for (const fn of listeners.get(type) || []) fn(ev);
    }},
    querySelectorAll() {{ return []; }},
    setAttribute(k, v) {{ attrs.set(k, v); }},
    getAttribute(k) {{ return attrs.get(k) || null; }},
    removeAttribute(k) {{ attrs.delete(k); }},
    getBoundingClientRect() {{ return {{ width: 600 }}; }},
    blur() {{}},
    focus() {{}},
    showModal() {{ el.open = true; }},
    close() {{
      if (!el.open) return;
      el.open = false;
      el.dispatchEvent("close");
    }},
  }};
  return el;
}}

function getEl(id) {{
  if (!elements.has(id)) elements.set(id, makeEl(id));
  return elements.get(id);
}}

getEl("site-assets").textContent = {json.dumps(site["asset_urls_raw"])};

const winListeners = new Map();
const docListeners = new Map();
const locationObj = {{ pathname: "/", search: "", hash: "" }};
function setLoc(url) {{
  const s = String(url || "/");
  const hIdx = s.indexOf("#");
  const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
  locationObj.hash = hIdx === -1 ? "" : s.slice(hIdx);
  const qIdx = beforeHash.indexOf("?");
  locationObj.pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
  locationObj.search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
}}
const sandbox = {{
  console,
  URLSearchParams,
  setTimeout,
  clearTimeout,
  location: locationObj,
  history: {{
    replaceState(_s, _t, url) {{ setLoc(url); }},
    pushState(_s, _t, url) {{ setLoc(url); }},
  }},
  document: {{
    activeElement: null,
    getElementById: getEl,
    addEventListener(type, fn) {{
      if (!docListeners.has(type)) docListeners.set(type, []);
      docListeners.get(type).push(fn);
    }},
  }},
  window: {{
    addEventListener(type, fn) {{
      if (!winListeners.has(type)) winListeners.set(type, []);
      winListeners.get(type).push(fn);
    }},
  }},
  fetch: async (url) => {{
    if (url === {json.dumps(site["asset_urls"]["laws"].removeprefix("."))}) {{
      return {{ ok: true, json: async () => JSON.parse({json.dumps(laws_json)}) }};
    }}
    if (url === {json.dumps(site["asset_urls"]["txt"]["2020"].removeprefix("."))}) {{
      return {{ ok: true, json: async () => JSON.parse({json.dumps(txt_2020_json)}) }};
    }}
    return {{ ok: false, status: 404, json: async () => ({{}}) }};
  }},
}};

const ctx = vm.createContext(sandbox);
vm.runInContext({json.dumps(site["data_js"])}, ctx);
vm.runInContext({json.dumps(site["app_js"])}, ctx);

function firePop(nextUrl) {{
  setLoc(nextUrl);
  for (const fn of winListeners.get("popstate") || []) fn();
}}

// 1. Starts on Início
assert.equal(getEl("view-home").style.display, "");
assert.equal(getEl("view-catalog").style.display, "none");
assert.equal(getEl("law-modal").open, false);

// 2. Follow catalog link
firePop("/catalogo");
assert.equal(getEl("view-catalog").style.display, "");
await sandbox.loadCatalog();

// 3. Open law dialog
await sandbox.openLawModal(101, {{ fromCatalog: true }});
assert.equal(getEl("law-modal").open, true);

// 4. Press browser Back to Início
firePop("/");
assert.equal(getEl("view-home").style.display, "");
assert.equal(getEl("view-catalog").style.display, "none");
assert.equal(getEl("law-modal").open, false);

// 5. Enter sorted catalog, open modal (URL unchanged), Back to Início closes modal
firePop("/catalogo?sort=achados&dir=desc");
assert.equal(getEl("view-catalog").style.display, "");
assert.equal(locationObj.pathname + locationObj.search, "/catalogo?sort=achados&dir=desc");
await sandbox.openLawModal(101, {{ fromCatalog: true }});
assert.equal(getEl("law-modal").open, true);
assert.equal(locationObj.pathname + locationObj.search, "/catalogo?sort=achados&dir=desc");
firePop("/");
assert.equal(getEl("view-home").style.display, "");
assert.equal(getEl("law-modal").open, false);
""",
                encoding="utf-8",
            )
            res = subprocess.run([node, str(harness)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_law_modal_verified_finding_highlights_deeplinks_and_async_fences(
        self,
    ) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            (data_dir / "txt").mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            text_101 = (
                "\n\nArt. 1º 📜 <script>alert(1)</script> trecho crítico comum.\n"
                "Art. 2º Cláusula duplicada e sobreposta.\n"
            )
            text_102 = (
                "\nArt. 1º trecho crítico comum em outra norma.\n"
                "Art. 2º <img src=x onerror=alert(1)> texto alvo.\n"
            )
            text_103 = "Art. 1º Texto alterado sem correspondência de hash.\n"
            sha_101 = hashlib.sha256(text_101.encode("utf-8")).hexdigest()
            sha_102 = hashlib.sha256(text_102.encode("utf-8")).hexdigest()
            stale_sha = "a" * 64

            (data_dir / "txt" / "101.txt").write_bytes(
                text_101.replace("\n", "\r\n").encode("utf-8")
            )
            (data_dir / "txt" / "102.txt").write_text(text_102, encoding="utf-8")
            (data_dir / "txt" / "103.txt").write_text(text_103, encoding="utf-8")

            catalog = [
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;101",
                    "source_id": 101,
                    "tipo_sigla": "LO",
                    "numero": "101",
                    "ano": 2020,
                    "data": "2020-02-10",
                    "ementa": "Norma origem com astral e HTML.",
                    "url_norma": "https://example.org/norma/101",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2021-05-12;102",
                    "source_id": 102,
                    "tipo_sigla": "LO",
                    "numero": "102",
                    "ano": 2021,
                    "data": "2021-05-12",
                    "ementa": "Norma alvo cross-law.",
                    "url_norma": "https://example.org/norma/102",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2022-07-15;103",
                    "source_id": 103,
                    "tipo_sigla": "LO",
                    "numero": "103",
                    "ano": 2022,
                    "data": "2022-07-15",
                    "ementa": "Norma com hash divergente.",
                    "url_norma": "https://example.org/norma/103",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-05-28;5585",
                    "source_id": 11401,
                    "tipo_sigla": "LO",
                    "numero": "5585",
                    "ano": 2025,
                    "data": "2025-05-28",
                    "ementa": "Norma somente metadados (origem/alvo iguais).",
                    "url_norma": "https://example.org/norma/11401",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-06-01;5586",
                    "source_id": 11402,
                    "tipo_sigla": "LO",
                    "numero": "5586",
                    "ano": 2025,
                    "data": "2025-06-01",
                    "ementa": "Norma alvo catalogada somente metadados.",
                    "url_norma": "https://example.org/norma/11402",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-06-02;5585",
                    "source_id": 11403,
                    "tipo_sigla": "LO",
                    "numero": "5585",
                    "ano": 2025,
                    "data": "2025-06-02",
                    "ementa": "Segunda LO 5585/2025 com source_id distinto.",
                    "url_norma": "https://example.org/norma/11403",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-07-01;9000",
                    "source_id": 11404,
                    "tipo_sigla": "LO",
                    "numero": "9000",
                    "ano": 2025,
                    "data": "2025-07-01",
                    "ementa": "Entrada ambígua A.",
                    "url_norma": "https://example.org/norma/11404",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-07-01;9000",
                    "source_id": 11405,
                    "tipo_sigla": "LO",
                    "numero": "9000",
                    "ano": 2025,
                    "data": "2025-07-01",
                    "ementa": "Entrada ambígua B.",
                    "url_norma": "https://example.org/norma/11405",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-07-02;9001",
                    "source_id": 11406,
                    "tipo_sigla": "LO",
                    "numero": "9001",
                    "ano": 2025,
                    "data": "2025-07-02",
                    "ementa": "URL compartilhada A.",
                    "url_norma": "https://example.org/norma/shared",
                    "url_pdf": None,
                },
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2025-07-03;9002",
                    "source_id": 11407,
                    "tipo_sigla": "LO",
                    "numero": "9002",
                    "ano": 2025,
                    "data": "2025-07-03",
                    "ementa": "URL compartilhada B.",
                    "url_norma": "https://example.org/norma/shared",
                    "url_pdf": None,
                },
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )

            s_hostile = text_101.index("<script>alert(1)</script> trecho")
            e_hostile = s_hostile + len("<script>alert(1)</script> trecho")
            s_dup_outer = text_101.index("Cláusula duplicada e sobreposta.")
            e_dup_outer = s_dup_outer + len("Cláusula duplicada e sobreposta.")
            s_dup_inner = text_101.index("duplicada")
            e_dup_inner = s_dup_inner + len("duplicada")
            s_adj = e_dup_inner
            e_adj = text_101.index("sobreposta.") + len("sobreposta.")
            s_102 = text_102.index("<img src=x onerror=alert(1)> texto alvo.")
            e_102 = s_102 + len("<img src=x onerror=alert(1)> texto alvo.")

            achados = [
                {
                    "id": "MCR-00001",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 101/2020",
                    "url_origem": catalog[0]["url_norma"],
                    "norma_alvo": "LO 102/2021",
                    "url_alvo": catalog[1]["url_norma"],
                    "detalhe": "Achado com sobreposição e evidência cross-law.",
                    "trecho": text_101[s_hostile:e_hostile],
                    "teorema": "thm_1",
                    "evidencias": [
                        {
                            "papel": "remissao",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 101,
                            "snapshot": "txt/101.txt",
                            "sha256": sha_101,
                            "trecho_exato": text_101[s_hostile:e_hostile],
                            "inicio": s_hostile,
                            "fim": e_hostile,
                            "linha_inicio": 3,
                            "linha_fim": 3,
                            "ponteiro_json": "",
                        },
                        {
                            "papel": "duplicada_externa",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 101,
                            "snapshot": "txt/101.txt",
                            "sha256": sha_101,
                            "trecho_exato": text_101[s_dup_outer:e_dup_outer],
                            "inicio": s_dup_outer,
                            "fim": e_dup_outer,
                            "linha_inicio": 4,
                            "linha_fim": 4,
                            "ponteiro_json": "",
                        },
                        {
                            "papel": "duplicada_interna",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 101,
                            "snapshot": "txt/101.txt",
                            "sha256": sha_101,
                            "trecho_exato": text_101[s_dup_inner:e_dup_inner],
                            "inicio": s_dup_inner,
                            "fim": e_dup_inner,
                            "linha_inicio": 4,
                            "linha_fim": 4,
                            "ponteiro_json": "",
                        },
                        {
                            "papel": "alvo_revogado",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 102,
                            "snapshot": "txt/102.txt",
                            "sha256": sha_102,
                            "trecho_exato": text_102[s_102:e_102],
                            "inicio": s_102,
                            "fim": e_102,
                            "linha_inicio": 3,
                            "linha_fim": 3,
                            "ponteiro_json": "",
                        },
                        {
                            "papel": "metadado",
                            "tipo_fonte": "catalogo_sapl",
                            "source_id": 101,
                            "snapshot": "catalog.json",
                            "sha256": "0" * 64,
                            "trecho_exato": "101",
                            "inicio": 0,
                            "fim": 3,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "ponteiro_json": "/source_id",
                        },
                    ],
                },
                {
                    "id": "MCR-00002",
                    "categoria": "data_impossivel",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 101/2020",
                    "url_origem": catalog[0]["url_norma"],
                    "norma_alvo": "",
                    "url_alvo": "",
                    "detalhe": "Achado adjacente no mesmo texto.",
                    "trecho": text_101[s_adj:e_adj],
                    "teorema": "thm_2",
                    "evidencias": [
                        {
                            "papel": "adjacente",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 101,
                            "snapshot": "txt/101.txt",
                            "sha256": sha_101,
                            "trecho_exato": text_101[s_adj:e_adj],
                            "inicio": s_adj,
                            "fim": e_adj,
                            "linha_inicio": 4,
                            "linha_fim": 4,
                            "ponteiro_json": "",
                        }
                    ],
                },
                {
                    "id": "MCR-00003",
                    "categoria": "data_impossivel",
                    "grau": "certo",
                    "urn_origem": catalog[2]["urn"],
                    "norma_origem": "LO 103/2022",
                    "url_origem": catalog[2]["url_norma"],
                    "norma_alvo": "",
                    "url_alvo": "",
                    "detalhe": "Achado com hash antigo.",
                    "trecho": "Texto alterado",
                    "teorema": "thm_3",
                    "evidencias": [
                        {
                            "papel": "origem",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 103,
                            "snapshot": "txt/103.txt",
                            "sha256": stale_sha,
                            "trecho_exato": "Texto alterado",
                            "inicio": 8,
                            "fim": 22,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "ponteiro_json": "",
                        }
                    ],
                },
                {
                    "id": "MCR-00060",
                    "categoria": "publicacao_anterior_sancao",
                    "grau": "certo",
                    "urn_origem": catalog[3]["urn"],
                    "norma_origem": "LO 5585/2025",
                    "url_origem": catalog[3]["url_norma"],
                    "urn_alvo": catalog[3]["urn"],
                    "norma_alvo": "LO 5585/2025",
                    "url_alvo": catalog[3]["url_norma"],
                    "detalhe": "Publicação (20250526) anterior à sanção (20250528)",
                    "trecho": '"data":"2025-05-28"; "data_publicacao":"2025-05-26"',
                    "teorema": "pub_ant_00060",
                    "evidencias": [
                        {
                            "papel": "metadado_sancao",
                            "tipo_fonte": "catalogo_sapl",
                            "source_id": 11401,
                            "snapshot": "catalog.json?source_id=11401",
                            "sha256": "0" * 64,
                            "trecho_exato": '"data":"2025-05-28"',
                            "inicio": 0,
                            "fim": 18,
                            "linha_inicio": 1,
                            "linha_fim": 1,
                            "ponteiro_json": "/data",
                        }
                    ],
                },
                {
                    "id": "MCR-00061",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 101/2020",
                    "url_origem": catalog[0]["url_norma"],
                    "urn_alvo": catalog[4]["urn"],
                    "norma_alvo": "LO 5586/2025",
                    "url_alvo": catalog[4]["url_norma"],
                    "detalhe": "Cross-law para alvo catalogado somente metadados.",
                    "trecho": "LO 5586/2025",
                    "teorema": "thm_61",
                },
                {
                    "id": "MCR-00062",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[3]["urn"],
                    "norma_origem": "LO 5585/2025",
                    "url_origem": catalog[3]["url_norma"],
                    "urn_alvo": catalog[5]["urn"],
                    "norma_alvo": "LO 5585/2025",
                    "url_alvo": catalog[5]["url_norma"],
                    "detalhe": "Mesmo rótulo com source_id diferente não deve suprimir alvo.",
                    "trecho": "LO 5585/2025",
                    "teorema": "thm_62",
                },
                {
                    "id": "MCR-00063",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 101/2020",
                    "url_origem": catalog[0]["url_norma"],
                    "urn_alvo": "urn:lex:br:external:999",
                    "norma_alvo": "LO 999/1999",
                    "url_alvo": "https://external.example.org/norma/999",
                    "detalhe": "Alvo externo não catalogado.",
                    "trecho": "LO 999/1999",
                    "teorema": "thm_63",
                },
                {
                    "id": "MCR-00064",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 101/2020",
                    "url_origem": catalog[0]["url_norma"],
                    "urn_alvo": "",
                    "norma_alvo": "LO 888/1998",
                    "url_alvo": "",
                    "detalhe": "Alvo sem URL vira texto simples.",
                    "trecho": "LO 888/1998",
                    "teorema": "thm_64",
                },
                {
                    "id": "MCR-00065",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": "",
                    "norma_origem": "LO 5585/2025",
                    "url_origem": catalog[3]["url_norma"],
                    "urn_alvo": "urn:lex:br:missing:5586",
                    "norma_alvo": "LO 5586/2025",
                    "url_alvo": catalog[4]["url_norma"],
                    "detalhe": "Fallback por url_norma exata única sem alterar origin_law_id.",
                    "trecho": "fallback url",
                    "teorema": "thm_65",
                },
                {
                    "id": "MCR-00066",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[6]["urn"],
                    "norma_origem": "LO 9000/2025",
                    "url_origem": catalog[3]["url_norma"],
                    "urn_alvo": "",
                    "norma_alvo": "LO 9001/2025",
                    "url_alvo": "https://example.org/norma/shared",
                    "detalhe": "URN ambígua e URL compartilhada não devem resolver link IDs.",
                    "trecho": "ambiguo",
                    "teorema": "thm_66",
                },
            ]
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": len(catalog),
                        "normas_com_texto": 3,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": len(achados),
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)
            html = site["html"]
            self.assertNotIn("↗", html)
            self.assertNotIn("→", html)

            payload = site["payload"]
            rows_by_id = {row["id"]: row for row in payload["rows"]}
            # Exact-URL fallback resolves link IDs without altering origin_law_id filters/counts
            self.assertIsNone(rows_by_id["MCR-00065"]["origin_law_id"])
            self.assertEqual(rows_by_id["MCR-00065"]["origin_link_id"], 11401)
            self.assertEqual(rows_by_id["MCR-00065"]["target_link_id"], 11402)
            # Ambiguous URN and shared catalog URL must not resolve
            self.assertIsNone(rows_by_id["MCR-00066"]["origin_law_id"])
            self.assertIsNone(rows_by_id["MCR-00066"]["origin_link_id"])
            self.assertIsNone(rows_by_id["MCR-00066"]["target_link_id"])
            # Laws catalog finding count for 11401 reflects only origin_law_id (MCR-00060, MCR-00062), not URL fallback MCR-00065
            laws_parsed = json.loads(
                (docs_dir / "laws.json").read_text(encoding="utf-8")
            )
            laws_by_id = {law["id"]: law for law in laws_parsed}
            self.assertEqual(laws_by_id[11401]["f"], 2)
            fp = payload["evidence_fingerprint"]
            laws_json = (docs_dir / "laws.json").read_text(encoding="utf-8")
            txt_2020_json = (docs_dir / "txt" / "2020.json").read_text(encoding="utf-8")
            txt_2021_json = (docs_dir / "txt" / "2021.json").read_text(encoding="utf-8")
            txt_2022_json = (docs_dir / "txt" / "2022.json").read_text(encoding="utf-8")

            harness = root / "test_modal_highlights.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import {{ webcrypto }} from "node:crypto";
import vm from "node:vm";

function makeNode(tagName, id = "") {{
  const listeners = new Map();
  const classes = new Set();
  const attrs = new Map();
  let _text = "";
  let _innerHTML = "";
  const node = {{
    nodeType: 1,
    tagName: String(tagName || "DIV").toUpperCase(),
    id,
    children: [],
    style: {{ display: "" }},
    value: "",
    open: false,
    hidden: false,
    disabled: false,
    placeholder: "",
    isConnected: true,
    focusCalls: 0,
    scrollCalls: [],
    innerHTMLWrites: 0,
    parentElement: {{ clientWidth: 600 }},
    get className() {{ return Array.from(classes).join(" "); }},
    set className(v) {{
      classes.clear();
      for (const part of String(v || "").split(/\\s+/).filter(Boolean)) classes.add(part);
    }},
    get textContent() {{
      if (node.children.length) return node.children.map(c => c.textContent).join("");
      return _text;
    }},
    set textContent(v) {{
      node.children = [];
      _text = String(v ?? "");
    }},
    get innerHTML() {{ return _innerHTML; }},
    set innerHTML(v) {{
      node.innerHTMLWrites++;
      node.children = [];
      _innerHTML = String(v ?? "");
      _text = _innerHTML;
    }},
    contains() {{ return true; }},
    appendChild(child) {{
      if (child && child.nodeType === 11) {{
        for (const c of child.children) node.children.push(c);
        child.children = [];
        return child;
      }}
      node.children.push(child);
      return child;
    }},
    classList: {{
      toggle(name, force) {{
        if (force) classes.add(name);
        else classes.delete(name);
      }},
      contains(name) {{ return classes.has(name); }},
    }},
    addEventListener(type, fn) {{
      if (!listeners.has(type)) listeners.set(type, []);
      listeners.get(type).push(fn);
    }},
    dispatchEvent(type, ev = {{}}) {{
      for (const fn of listeners.get(type) || []) fn(ev);
    }},
    querySelectorAll() {{ return []; }},
    setAttribute(k, v) {{ attrs.set(k, String(v)); }},
    getAttribute(k) {{ return attrs.has(k) ? attrs.get(k) : null; }},
    removeAttribute(k) {{ attrs.delete(k); }},
    getBoundingClientRect() {{ return {{ width: 600 }}; }},
    blur() {{}},
    focus() {{ node.focusCalls++; doc.activeElement = node; }},
    scrollIntoView(opts) {{ node.scrollCalls.push(opts || {{}}); }},
    showModal() {{ node.open = true; }},
    close() {{
      if (!node.open) return;
      node.open = false;
      setTimeout(() => node.dispatchEvent("close"), 0);
    }},
  }};
  return node;
}}

const elements = new Map();
function getEl(id) {{
  if (!elements.has(id)) elements.set(id, makeNode("DIV", id));
  return elements.get(id);
}}
getEl("site-assets").textContent = {json.dumps(site["asset_urls_raw"])};

const winListeners = new Map();
const docListeners = new Map();
const locationObj = {{ hash: "" }};
const doc = {{
  activeElement: null,
  documentElement: {{ dataset: {{}} }},
  getElementById: getEl,
  createTextNode(text) {{ return {{ nodeType: 3, textContent: String(text ?? "") }}; }},
  createElement(tag) {{ return makeNode(tag); }},
  createDocumentFragment() {{
    return {{
      nodeType: 11,
      children: [],
      appendChild(c) {{ this.children.push(c); return c; }},
    }};
  }},
  addEventListener(type, fn) {{
    if (!docListeners.has(type)) docListeners.set(type, []);
    docListeners.get(type).push(fn);
  }},
}};

const fetchLog = [];
let failNext2022 = true;
let delay2020Gate = null;
let delayDigestGate = null;

const customCrypto = {{
  subtle: {{
    async digest(alg, bytes) {{
      if (delayDigestGate) {{
        const gate = delayDigestGate;
        delayDigestGate = null;
        await gate;
      }}
      return webcrypto.subtle.digest(alg, bytes);
    }},
  }},
}};

function setLoc(url) {{
  const s = String(url || "/");
  const hIdx = s.indexOf("#");
  const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
  locationObj.hash = hIdx === -1 ? "" : s.slice(hIdx);
  const qIdx = beforeHash.indexOf("?");
  locationObj.pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
  locationObj.search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
}}
function curUrl() {{
  return (locationObj.pathname || "/") + (locationObj.search || "") + (locationObj.hash || "");
}}
setLoc("/achados");

const sandbox = {{
  console,
  URLSearchParams,
  TextEncoder,
  crypto: customCrypto,
  setTimeout,
  clearTimeout,
  location: locationObj,
  history: {{
    replaceState(_s, _t, url) {{ setLoc(url); }},
    pushState(_s, _t, url) {{ setLoc(url); }},
  }},
  document: doc,
  window: {{
    matchMedia(q) {{
      return {{ matches: q === "(prefers-reduced-motion: reduce)" }};
    }},
    addEventListener(type, fn) {{
      if (!winListeners.has(type)) winListeners.set(type, []);
      winListeners.get(type).push(fn);
    }},
  }},
  fetch: async (url) => {{
    fetchLog.push(url);
    if (url === {json.dumps(site["asset_urls"]["laws"].removeprefix("."))}) {{
      return {{ ok: true, json: async () => JSON.parse({json.dumps(laws_json)}) }};
    }}
    if (url === {json.dumps(site["asset_urls"]["txt"]["2020"].removeprefix("."))}) {{
      if (delay2020Gate) {{
        const gate = delay2020Gate;
        delay2020Gate = null;
        await gate;
      }}
      return {{ ok: true, json: async () => JSON.parse({json.dumps(txt_2020_json)}) }};
    }}
    if (url === {json.dumps(site["asset_urls"]["txt"]["2021"].removeprefix("."))}) {{
      return {{ ok: true, json: async () => JSON.parse({json.dumps(txt_2021_json)}) }};
    }}
    if (url === {json.dumps(site["asset_urls"]["txt"]["2022"].removeprefix("."))}) {{
      if (failNext2022) {{
        failNext2022 = false;
        return {{ ok: false, status: 503, json: async () => ({{}}) }};
      }}
      return {{ ok: true, json: async () => JSON.parse({json.dumps(txt_2022_json)}) }};
    }}
    return {{ ok: false, status: 404, json: async () => ({{}}) }};
  }},
}};

const ctx = vm.createContext(sandbox);
vm.runInContext({json.dumps(site["data_js"])}, ctx);
vm.runInContext({json.dumps(site["app_js"])}, ctx);

function fireRoute(nextUrl) {{
  if (String(nextUrl || "").startsWith("#")) {{
    locationObj.hash = nextUrl;
    for (const fn of winListeners.get("hashchange") || []) fn();
  }} else {{
    setLoc(nextUrl);
    for (const fn of winListeners.get("popstate") || []) fn();
  }}
}}

// 1. Achados table renders semantic <tr> rows with modal links (no inline 'Ver trecho na norma' in the list)
const tbodyHtml = getEl("tbody").innerHTML;
assert.match(tbodyHtml, /<tr class="finding-row"[^>]*data-open-id="101" data-finding-id="MCR-00001"[\s\S]*?<a class="finding-row-link finding-norm num"[^>]*data-open-id="101" data-finding-id="MCR-00001"/);
assert.doesNotMatch(tbodyHtml, /Ver trecho na norma/);
assert.doesNotMatch(tbodyHtml, /data-evidence-key="MCR-00001:4"/);

// 2. Open law 101 from catalog with active search token overlapping findings + astral char + hostile HTML
vm.runInContext('catState.ftTokens = ["trecho", "duplicada"];', ctx);
await sandbox.openLawModal(101, {{ fromCatalog: true, findingId: "MCR-00001" }});
const body = getEl("modal-body");
assert.equal(body.textContent, {json.dumps(text_101)});
const marks = body.children.filter(c => c.nodeType === 1 && c.tagName === "MARK");
assert.ok(marks.length >= 4, "expected multiple mark segments");
// Zero nested marks
for (const m of marks) {{
  assert.equal(m.children.length, 0, "mark must not contain nested elements");
}}
// Astral char before span: hostile HTML slice is exact and treated as literal text
const hostileMarks = marks.filter(m => (m.getAttribute("data-evidence-keys") || "").split(",").includes("MCR-00001:0"));
assert.equal(hostileMarks.map(m => m.textContent).join(""), "<script>alert(1)</script> trecho");
assert.ok(hostileMarks[0].classList.contains("is-selected"));
assert.equal(hostileMarks[0].getAttribute("tabindex"), "-1");
assert.equal(hostileMarks[0].scrollCalls[0].behavior, "auto");
// Duplicate/overlapping spans of same finding keep coverage after inner span ends, and adjacent MCR-00002 joins cleanly
const outerCoverage = marks
  .filter(m => (m.getAttribute("data-evidence-keys") || "").split(",").includes("MCR-00001:1"))
  .map(m => m.textContent)
  .join("");
assert.equal(outerCoverage, "Cláusula duplicada e sobreposta.");
const overlapMark = marks.find(m => m.textContent === "duplicada");
assert.equal(overlapMark.getAttribute("data-finding-ids"), "MCR-00001");
assert.equal(overlapMark.getAttribute("data-evidence-keys"), "MCR-00001:1,MCR-00001:2");
assert.ok(overlapMark.classList.contains("law-mark-finding"));
assert.ok(overlapMark.classList.contains("law-mark-search"));
const adjMark = marks.find(m => (m.getAttribute("data-finding-ids") || "") === "MCR-00001,MCR-00002");
assert.equal(adjMark.textContent, " e sobreposta.");

// Sidebar groups findings per law (2 finding groups) with 4 clickable jump buttons + 1 cross-law link
function collectNodes(root, pred, out = []) {{
  if (!root || typeof root !== "object") return out;
  if (pred(root)) out.push(root);
  for (const c of root.children || []) collectNodes(c, pred, out);
  return out;
}}
const jumpGroups = getEl("modal-jump-list").children;
assert.equal(jumpGroups.length, 5);
const jumpButtons = collectNodes(getEl("modal-jump-list"), n => n.tagName === "BUTTON" && (n.className || "").includes("jump-item"));
assert.equal(jumpButtons.length, 4);
for (const btn of jumpButtons) {{
  assert.equal(btn.type, "button");
  assert.equal(btn.getAttribute("role"), null);
  assert.ok(btn.textContent.trim().length > 0, "jump button must have accessible name text");
}}
const crossLawLinks = collectNodes(
  getEl("modal-jump-list"),
  n => n.tagName === "A" && n.getAttribute("data-open-id") === "102" && n.getAttribute("data-evidence-key") === "MCR-00001:3"
);
assert.equal(crossLawLinks.length, 1);
assert.equal(jumpButtons[0].getAttribute("aria-current"), "true");
// Activating another jump button selects and focuses its passage mark
jumpButtons[1].dispatchEvent("click");
assert.equal(jumpButtons[1].getAttribute("aria-current"), "true");
assert.equal(jumpButtons[0].getAttribute("aria-current"), null);
const secondMark = marks.find(m => (m.getAttribute("data-evidence-keys") || "").split(",").includes("MCR-00001:1"));
assert.equal(doc.activeElement, secondMark);

// 3. Cross-law passage route while a law modal is ALREADY open and new digest is pending:
// queued close event from outgoing modal must not cancel the new request or rewrite the new URL.
let releaseRouteDigest;
delayDigestGate = new Promise(r => {{ releaseRouteDigest = r; }});
const passageUrl = `/achados?trecho=MCR-00001:3&rev={fp}`;
fireRoute(passageUrl);
// Let the queued close event from the outgoing modal fire while the new digest is still pending
await new Promise(r => setTimeout(r, 20));
assert.equal(getEl("law-modal").open, true);
assert.equal(curUrl(), passageUrl, "queued close must not rewrite the new passage URL");
releaseRouteDigest();
await new Promise(r => setTimeout(r, 25));
assert.equal(getEl("law-modal").open, true);
assert.equal(curUrl(), passageUrl);
assert.equal(body.textContent, {json.dumps(text_102)});
const crossMarks = body.children.filter(c => c.nodeType === 1 && c.tagName === "MARK");
assert.equal(crossMarks.length, 1);
assert.equal(crossMarks[0].textContent, "<img src=x onerror=alert(1)> texto alvo.");
assert.equal(crossMarks[0].getAttribute("data-evidence-keys"), "MCR-00001:3");
assert.ok(crossMarks[0].classList.contains("is-selected"));
// Close modal manually -> queued close cleans URL back to /achados
getEl("law-modal").close();
await new Promise(r => setTimeout(r, 15));
assert.equal(getEl("law-modal").open, false);
assert.equal(curUrl(), "/achados");

// Opening from a closed modal restores focus to the opener on close
const opener = makeNode("A", "fake-opener");
doc.activeElement = opener;
fireRoute(passageUrl);
await new Promise(r => setTimeout(r, 25));
assert.equal(getEl("law-modal").open, true);
getEl("law-modal").close();
await new Promise(r => setTimeout(r, 15));
assert.equal(getEl("law-modal").open, false);
assert.equal(curUrl(), "/achados");
assert.equal(opener.focusCalls, 1);

// 4. Stale route fingerprint (including legacy #auditoria?...): no fetch, cleans URL to /achados, sets status
const fetchesBeforeStale = fetchLog.length;
fireRoute("#auditoria?trecho=MCR-00001:3&rev=deadbeef0000");
await new Promise(r => setTimeout(r, 15));
assert.equal(getEl("law-modal").open, false);
assert.equal(fetchLog.length, fetchesBeforeStale);
assert.equal(curUrl(), "/achados");
assert.equal(getEl("audit-route-status").hidden, false);
assert.match(getEl("audit-route-status").textContent, /não corresponde/i);

// 5. Legacy ?lei= filter semantics stay intact, redirect to /achados?lei=101, and do not open modal
fireRoute("#auditoria?lei=101");
assert.equal(getEl("law-modal").open, false);
assert.equal(vm.runInContext("activeView", ctx), "findings");
assert.equal(vm.runInContext("state.lei", ctx), 101);
assert.equal(curUrl(), "/achados?lei=101");

// 6. Failed shard fetch is not cached as empty map; retry succeeds, then stale SHA-256 falls back to plain text + status
await sandbox.openLawModal(103, {{ fromCatalog: false, evidenceKey: "MCR-00003:0" }});
assert.match(body.textContent, /Não foi possível carregar/);
// Retry now succeeds, but SHA-256 mismatches -> plain text without marks + Portuguese status
await sandbox.openLawModal(103, {{ fromCatalog: false, evidenceKey: "MCR-00003:0" }});
assert.equal(body.textContent, {json.dumps(text_103)});
assert.equal(body.children.filter(c => c.nodeType === 1 && c.tagName === "MARK").length, 0);
assert.match(getEl("modal-status").textContent, /correspondência exata/i);

// 7. Out-of-order async load fencing: slow 101 must not overwrite fast 102
let release2020;
delay2020Gate = new Promise(r => {{ release2020 = r; }});
vm.runInContext("txtCache.delete(2020);", ctx);
const pSlow = sandbox.openLawModal(101, {{ fromCatalog: false }});
const pFast = sandbox.openLawModal(102, {{ fromCatalog: false }});
await pFast;
assert.equal(body.textContent, {json.dumps(text_102)});
release2020();
await pSlow;
assert.equal(body.textContent, {json.dumps(text_102)}, "late request must not overwrite newer modal content");

// 8. Close during async Web Crypto digest fencing
let releaseDigest;
delayDigestGate = new Promise(r => {{ releaseDigest = r; }});
const pClosing = sandbox.openLawModal(102, {{ fromCatalog: false, evidenceKey: "MCR-00001:3" }});
await new Promise(r => setTimeout(r, 10));
getEl("law-modal").close();
releaseDigest();
await pClosing;
assert.equal(getEl("law-modal").open, false);
assert.equal(getEl("modal-findings").hidden, true);

// 9. Achados compact row links: native modal path links (no target="_blank"), finding-only button fallback for uncataloged rows, zero arrows
fireRoute("/achados");
const cardsHtml = getEl("tbody").innerHTML;
assert.doesNotMatch(cardsHtml, /[↗→]/);
// Metadata-only cataloged finding (11401): native path href, no target=_blank
assert.match(
  cardsHtml,
  /<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=11401&amp;achado=MCR-00060" data-open-id="11401" data-finding-id="MCR-00060" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/11401"/
);
// Cross-law finding with cataloged origin (101)
assert.match(
  cardsHtml,
  /<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=101&amp;achado=MCR-00061" data-open-id="101" data-finding-id="MCR-00061" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/101"/
);
// Same label but distinct catalog IDs (origin 11401)
assert.match(
  cardsHtml,
  /<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=11401&amp;achado=MCR-00062" data-open-id="11401" data-finding-id="MCR-00062" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/11401"/
);
// Cataloged origin with external/plain targets still opens origin modal from row
assert.match(
  cardsHtml,
  /<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=101&amp;achado=MCR-00063" data-open-id="101" data-finding-id="MCR-00063" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/101"/
);
assert.match(
  cardsHtml,
  /<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=101&amp;achado=MCR-00064" data-open-id="101" data-finding-id="MCR-00064" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/101"/
);
// Exact-URL fallback resolves origin (11401) modal link
assert.match(
  cardsHtml,
  /<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=11401&amp;achado=MCR-00065" data-open-id="11401" data-finding-id="MCR-00065" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/11401"/
);
// Ambiguous URN and shared catalog URL (no resolved catalog law ID) render a finding-only fallback button
assert.match(
  cardsHtml,
  /<button type="button" class="finding-row-link finding-norm num" data-finding-only="MCR-00066" data-row-index="\\d+"/
);

// 10. Plain click, in-place open preserving filters/page & #tbody, user close stripping norma/achado, Back, same-URL reopen, modified clicks, cold load, invalid IDs
fireRoute("/achados?sev=high&q=5585");
vm.runInContext('state.page = 2;', ctx);
const tbodyEl = getEl("tbody");
const normHref = "/achados?sev=high&q=5585&norma=11401&achado=MCR-00060";
const mockNormLink = makeNode("A", "norm-link-11401");
mockNormLink.dataset = {{ openId: "11401", findingId: "MCR-00060", saplUrl: "https://example.org/norma/11401" }};
mockNormLink.textContent = "LO 5585/2025";
mockNormLink.setAttribute("href", normHref);
mockNormLink.closest = (sel) => sel === "a[data-open-id]" ? mockNormLink : null;
doc.activeElement = mockNormLink;

function dispatchCardClick(overrides = {{}}) {{
  const ev = {{
    defaultPrevented: false,
    button: 0,
    metaKey: false,
    ctrlKey: false,
    shiftKey: false,
    altKey: false,
    target: mockNormLink,
    currentTarget: tbodyEl,
    preventDefault() {{ this.defaultPrevented = true; }},
    ...overrides,
  }};
  tbodyEl.dispatchEvent("click", ev);
  return ev;
}}

// Plain click intercepts SPA path navigation in-place: #tbody must NOT be rewritten, filters/page preserved, modal opens for 11401
const writesBeforeInPlace = tbodyEl.innerHTMLWrites;
const htmlBeforeInPlace = tbodyEl.innerHTML;
const plainEv = dispatchCardClick();
assert.equal(plainEv.defaultPrevented, true);
await new Promise(r => setTimeout(r, 20));
assert.equal(curUrl(), normHref);
assert.equal(tbodyEl.innerHTMLWrites, writesBeforeInPlace, "in-place open must not replace #tbody");
assert.equal(tbodyEl.innerHTML, htmlBeforeInPlace);
assert.equal(vm.runInContext("state.sev", ctx), "high");
assert.equal(vm.runInContext("state.q", ctx), "5585");
assert.equal(vm.runInContext("state.page", ctx), 2);
assert.equal(getEl("law-modal").open, true);
assert.match(getEl("modal-title").textContent, /LO 5585\\/2025/);
assert.equal(getEl("modal-sapl").href, "https://example.org/norma/11401");
assert.match(body.textContent, /Texto não extraído/);

// User close strips norma/achado preserving underlying findings facets (/achados?sev=high&q=5585) and restores focus
getEl("law-modal").close();
await new Promise(r => setTimeout(r, 20));
assert.equal(getEl("law-modal").open, false);
assert.equal(curUrl(), "/achados?sev=high&q=5585");
assert.equal(vm.runInContext("state.page", ctx), 2);
assert.equal(mockNormLink.focusCalls, 1);

// Same-URL plain click intercepts to reopen; modified/middle clicks always keep native href semantics
doc.activeElement = mockNormLink;
setLoc(normHref);
assert.equal(dispatchCardClick({{ metaKey: true }}).defaultPrevented, false);
assert.equal(dispatchCardClick({{ ctrlKey: true }}).defaultPrevented, false);
assert.equal(dispatchCardClick({{ button: 1 }}).defaultPrevented, false);
assert.equal(getEl("law-modal").open, false);
const sameUrlEv = dispatchCardClick();
assert.equal(sameUrlEv.defaultPrevented, true);
await new Promise(r => setTimeout(r, 20));
assert.equal(getEl("law-modal").open, true);

// Browser Back from filtered page > 1 dismisses modal via route-close fencing without resetting page or rewriting #tbody, restoring focus to opener
const writesBeforeBack = tbodyEl.innerHTMLWrites;
const htmlBeforeBack = tbodyEl.innerHTML;
const focusBeforeBack = mockNormLink.focusCalls;
fireRoute("/achados?sev=high&q=5585");
await new Promise(r => setTimeout(r, 20));
assert.equal(getEl("law-modal").open, false);
assert.equal(curUrl(), "/achados?sev=high&q=5585");
assert.equal(vm.runInContext("pendingRouteCloses", ctx), 0);
assert.equal(vm.runInContext("state.sev", ctx), "high");
assert.equal(vm.runInContext("state.q", ctx), "5585");
assert.equal(vm.runInContext("state.page", ctx), 2);
assert.equal(tbodyEl.innerHTMLWrites, writesBeforeBack, "Back to unchanged findings facets must not rewrite #tbody");
assert.equal(tbodyEl.innerHTML, htmlBeforeBack, "Back to unchanged findings facets must keep card DOM intact");
assert.equal(mockNormLink.focusCalls, focusBeforeBack + 1, "Back dismissal must return focus to opener");

// Cold load from / via legacy #auditoria?... enters /achados first, normalizes URL, and opens cataloged metadata-only target modal (11402)
fireRoute("/");
assert.equal(vm.runInContext("activeView", ctx), "home");
fireRoute("#auditoria?sev=high&norma=11402&achado=MCR-00061");
await new Promise(r => setTimeout(r, 20));
assert.equal(vm.runInContext("activeView", ctx), "findings");
assert.equal(curUrl(), "/achados?sev=high&norma=11402&achado=MCR-00061");
assert.equal(vm.runInContext("state.sev", ctx), "high");
assert.equal(getEl("law-modal").open, true);
assert.match(getEl("modal-title").textContent, /LO 5586\\/2025/);
getEl("law-modal").close();
await new Promise(r => setTimeout(r, 20));
assert.equal(curUrl(), "/achados?sev=high");

// Invalid norma IDs are rejected without opening modal or fetching
const fetchesBeforeInvalid = fetchLog.length;
for (const badUrl of [
  "/achados?norma=0",
  "/achados?norma=-1",
  "/achados?norma=abc",
  "/achados?norma=999999",
  "/achados?norma=9007199254740992",
]) {{
  fireRoute(badUrl);
  await new Promise(r => setTimeout(r, 10));
  assert.equal(getEl("law-modal").open, false, `bad url must not open modal: ${{badUrl}}`);
  assert.equal(fetchLog.length, fetchesBeforeInvalid, `bad url must not fetch: ${{badUrl}}`);
  assert.equal(curUrl(), "/achados");
}}
""",
                encoding="utf-8",
            )
            res = subprocess.run([node, str(harness)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_audit_charts_grid_and_wrapping_labels(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 10,
                        "normas_com_texto": 8,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": 0,
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )

            out_html = root / "index.html"
            generate_site(res_dir, out_html)
            site = _load_generated_site(out_html)
            html = site["html"]
            styles_css = site["styles_css"]

            self.assertEqual(html.count('<section class="charts-grid">'), 1)
            self.assertNotIn('<section class="grid-2">', html)
            self.assertNotIn('<div class="charts-stack">', html)

            audit_html = _extract_element_by_id(html, "view-audit")
            self.assertIsNotNone(audit_html)
            assert audit_html is not None

            grid_match = re.search(
                r'<section class="charts-grid">(.*?)</section>', audit_html, re.S
            )
            self.assertIsNotNone(grid_match)
            grid_html = grid_match.group(1)

            # Band order in #view-audit: full-width year chart -> stacked full-width donuts -> full-width legislature chart
            year_pos = audit_html.find('id="year-chart"')
            grid_pos = audit_html.find('<section class="charts-grid">')
            cat_pos = grid_html.find('id="cat-chart"')
            ext_pos = grid_html.find('id="extraction-chart"')
            leg_pos = audit_html.find('id="legislature-chart"')
            self.assertTrue(0 < year_pos < grid_pos < leg_pos)
            self.assertTrue(0 < cat_pos < ext_pos)
            self.assertIn("Leis publicadas e achados por ano", audit_html)
            self.assertNotIn('id="stats"', audit_html)
            self.assertNotIn('id="audit-findings-panel"', audit_html)
            self.assertNotIn("laws-year-chart", html)
            self.assertNotIn("laws-year-meta", html)
            self.assertNotIn("renderLawsByYearChart", html)
            self.assertNotIn("renderBarChart", html)

            # Tooltips must live outside clipping .panel containers (after </main> / .page-shell)
            tooltip_pos = html.find('id="year-tooltip"')
            donut_tooltip_pos = html.find('id="donut-tooltip"')
            shell_end_pos = html.find('id="law-modal"')
            self.assertTrue(
                0
                < html.index("</main>")
                < tooltip_pos
                < donut_tooltip_pos
                < shell_end_pos
            )
            self.assertRegex(
                html,
                r'<div class="chart-tooltip" id="donut-tooltip" role="tooltip" hidden></div>',
            )

            grid_css = re.search(r"\.charts-grid\s*\{([^}]*)\}", styles_css)
            self.assertIsNotNone(grid_css)
            self.assertIn("grid-template-columns: minmax(0, 1fr);", grid_css.group(1))
            self.assertIn("align-items: start;", grid_css.group(1))
            self.assertNotIn("align-items: stretch;", grid_css.group(1))

            # All 28 category tokens exist in light and dark themes with >= 3:1 contrast
            def hex_lum(h: str) -> float:
                h = h.lstrip("#")
                rgb = [int(h[i : i + 2], 16) / 255.0 for i in (0, 2, 4)]
                lin = [
                    c / 12.92 if c <= 0.03928 else ((c + 0.055) / 1.055) ** 2.4
                    for c in rgb
                ]
                return 0.2126 * lin[0] + 0.7152 * lin[1] + 0.0722 * lin[2]

            def contrast_ratio(a: str, b: str) -> float:
                la, lb = hex_lum(a), hex_lum(b)
                hi, lo = max(la, lb), min(la, lb)
                return (hi + 0.05) / (lo + 0.05)

            dark_root_re = re.compile(
                r"@media\s*\(prefers-color-scheme:\s*dark\)\s*\{\s*:root\s*\{([^}]*)\}\s*\}",
                re.S,
            )
            dark_blocks = dark_root_re.findall(styles_css)
            self.assertTrue(dark_blocks)
            styles_without_dark = dark_root_re.sub("", styles_css)
            light_blocks = re.findall(r":root\s*\{([^}]*)\}", styles_without_dark, re.S)
            self.assertTrue(light_blocks)
            light_css = "\n".join(light_blocks)
            dark_css = "\n".join(dark_blocks)
            light_bg = re.search(
                r"--surface-subtle:\s*(#[0-9A-Fa-f]{6})", light_css
            ).group(1)
            light_panel = re.search(r"--surface:\s*(#[0-9A-Fa-f]{6})", light_css).group(
                1
            )
            dark_bg = re.search(
                r"--surface-subtle:\s*(#[0-9A-Fa-f]{6})", dark_css
            ).group(1)
            dark_panel = re.search(r"--surface:\s*(#[0-9A-Fa-f]{6})", dark_css).group(1)
            for idx in range(1, 31):
                lm = re.search(rf"--cat-{idx}:\s*(#[0-9A-Fa-f]{{6}})", light_css)
                dm = re.search(rf"--cat-{idx}:\s*(#[0-9A-Fa-f]{{6}})", dark_css)
                self.assertIsNotNone(lm, f"missing light --cat-{idx}")
                self.assertIsNotNone(dm, f"missing dark --cat-{idx}")
                self.assertGreaterEqual(
                    contrast_ratio(lm.group(1), light_bg),
                    3.0,
                    f"light track --cat-{idx}",
                )
                self.assertGreaterEqual(
                    contrast_ratio(lm.group(1), light_panel),
                    3.0,
                    f"light panel --cat-{idx}",
                )
                self.assertGreaterEqual(
                    contrast_ratio(dm.group(1), dark_bg), 3.0, f"dark track --cat-{idx}"
                )
                self.assertGreaterEqual(
                    contrast_ratio(dm.group(1), dark_panel),
                    3.0,
                    f"dark panel --cat-{idx}",
                )

            stats_css = re.search(r"\.stats\s*\{([^}]*)\}", styles_css)
            self.assertIsNotNone(stats_css)
            self.assertIn("align-items: stretch;", stats_css.group(1))

            media_760 = _extract_css_block(
                styles_css, r"@media\s*\(max-width:\s*760px\)"
            )
            self.assertIsNotNone(media_760)
            self.assertRegex(
                media_760,
                r"\.donut-layout[^{]*\{[^}]*flex-direction:\s*column;",
            )
            media_560 = _extract_css_block(
                styles_css, r"@media\s*\(max-width:\s*560px\)"
            )
            self.assertIsNotNone(media_560)
            self.assertRegex(
                media_560,
                r"\.donut-legend--multi[^{]*\{\s*grid-template-columns:\s*minmax\(0,\s*1fr\);",
            )

            donut_tooltip_label_css = re.search(
                r"\.donut-tooltip-label\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_tooltip_label_css)
            self.assertIn("overflow-wrap: anywhere;", donut_tooltip_label_css.group(1))
            self.assertNotIn("white-space: nowrap", donut_tooltip_label_css.group(1))
            self.assertNotIn(
                "text-overflow: ellipsis", donut_tooltip_label_css.group(1)
            )

            donut_layout_css = re.search(r"\.donut-layout\s*\{([^}]*)\}", styles_css)
            self.assertIsNotNone(donut_layout_css)
            self.assertIn("flex-direction: row;", donut_layout_css.group(1))
            self.assertIn("align-items: center;", donut_layout_css.group(1))

            donut_legend_css = re.search(r"\.donut-legend\s*\{([^}]*)\}", styles_css)
            self.assertIsNotNone(donut_legend_css)
            self.assertIn("display: grid;", donut_legend_css.group(1))
            self.assertIn("max-width: 380px;", donut_legend_css.group(1))

            donut_legend_multi_css = re.search(
                r"\.donut-legend--multi\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_legend_multi_css)
            self.assertIn("max-width: none;", donut_legend_multi_css.group(1))
            self.assertIn(
                "grid-template-columns: repeat(2, minmax(0, 1fr));",
                donut_legend_multi_css.group(1),
            )

            donut_legend_target_css = re.search(
                r"\.donut-legend-target\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_legend_target_css)
            self.assertIn("min-width: 0;", donut_legend_target_css.group(1))
            self.assertIn("align-items: baseline;", donut_legend_target_css.group(1))

            donut_legend_label_css = re.search(
                r"\.donut-legend-label\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_legend_label_css)
            self.assertIn("min-width: 0;", donut_legend_label_css.group(1))
            self.assertIn("white-space: nowrap;", donut_legend_label_css.group(1))
            self.assertIn("overflow: hidden;", donut_legend_label_css.group(1))
            self.assertIn("text-overflow: ellipsis;", donut_legend_label_css.group(1))
            self.assertNotIn(
                "overflow-wrap: anywhere;", donut_legend_label_css.group(1)
            )

            donut_legend_val_css = re.search(
                r"\.donut-legend-val\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_legend_val_css)
            self.assertIn("min-width: 5ch;", donut_legend_val_css.group(1))
            self.assertIn("text-align: right;", donut_legend_val_css.group(1))

            donut_legend_pct_css = re.search(
                r"\.donut-legend-pct\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_legend_pct_css)
            self.assertIn("min-width: 5.5ch;", donut_legend_pct_css.group(1))
            self.assertIn("text-align: right;", donut_legend_pct_css.group(1))

            self.assertNotRegex(
                styles_css,
                r"\.donut-figure\.has-active\s+\.donut-legend-target[^{]*\{[^}]*opacity:",
            )

            donut_focus_css = re.search(
                r"\.donut-slice-target:focus-visible\s*\{([^}]*)\}", styles_css
            )
            self.assertIsNotNone(donut_focus_css)
            self.assertIn("outline:", donut_focus_css.group(1))

            donut_tip_css = re.search(r"#donut-tooltip\s*\{([^}]*)\}", styles_css)
            self.assertIsNotNone(donut_tip_css)
            self.assertIn("pointer-events: auto;", donut_tip_css.group(1))

            donut_wrap_css = re.search(r"\.donut-wrap\s*\{([^}]*)\}", styles_css)
            self.assertIsNotNone(donut_wrap_css)
            self.assertIn("width: min(248px, 100%);", donut_wrap_css.group(1))
            self.assertIn("aspect-ratio: 1;", donut_wrap_css.group(1))

            self.assertNotIn(".donut-small-slices", styles_css)
            self.assertNotIn(".donut-small-slice-link", styles_css)
            self.assertNotIn(".donut-note", styles_css)
            self.assertNotIn(".donut-detail", styles_css)
            self.assertNotIn(".donut-figure--stacked", styles_css)

    def test_combined_year_chart_behavior(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            achados = [
                {
                    "id": "A1",
                    "categoria": "citacao_lei_revogada",
                    "norma_origem": "LO 10/2020",
                    "norma_alvo": "LO 1/2000",
                    "url_origem": "https://example.org/10",
                    "url_alvo": "https://example.org/1",
                    "ano": 2020,
                    "tipo": "LO",
                    "tema": "administrativo",
                    "detalhe": "Detalhe 2020 A",
                    "trecho": "",
                    "teorema": "t1",
                },
                {
                    "id": "A2",
                    "categoria": "citacao_lei_revogada",
                    "norma_origem": "LO 11/2020",
                    "norma_alvo": "LO 1/2000",
                    "url_origem": "https://example.org/11",
                    "url_alvo": "https://example.org/1",
                    "ano": 2020,
                    "tipo": "LO",
                    "tema": "administrativo",
                    "detalhe": "Detalhe 2020 B",
                    "trecho": "",
                    "teorema": "t2",
                },
                {
                    "id": "A3",
                    "categoria": "citacao_lei_revogada",
                    "norma_origem": "LO 12/2022",
                    "norma_alvo": "LO 1/2000",
                    "url_origem": "https://example.org/12",
                    "url_alvo": "https://example.org/1",
                    "ano": 2022,
                    "tipo": "LO",
                    "tema": "administrativo",
                    "detalhe": "Detalhe 2022",
                    "trecho": "",
                    "teorema": "t3",
                },
                {
                    "id": "A0",
                    "categoria": "citacao_lei_revogada",
                    "norma_origem": "LO 0/0",
                    "norma_alvo": "LO 1/2000",
                    "url_origem": "https://example.org/0",
                    "url_alvo": "https://example.org/1",
                    "ano": 0,
                    "tipo": "LO",
                    "tema": "administrativo",
                    "detalhe": "Ano invalido",
                    "trecho": "",
                    "teorema": "t0",
                },
            ]
            resumo_full = {
                "normas_no_catalogo": 20,
                "normas_com_texto": 18,
                "normas_revogadas_detectadas": 1,
                "total_achados": len(achados),
                "revogadas": {},
                "normas_por_ano": {"2021": 5, "2019": 4, "2020": 8, "0": 99},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(resumo_full), encoding="utf-8"
            )

            out_html = root / "index.html"
            generate_site(res_dir, out_html)
            site = _load_generated_site(out_html)

            harness = root / "test_year_chart.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import vm from "node:vm";

function runDashboard(payloadObj) {{
  const elements = new Map();
  let focusedEl = null;

  function parseYearGroups(html, svgEl) {{
    const groups = [];
    const re = /<g class="([^"]*)" data-ano="(\\d+)" data-index="(\\d+)" tabindex="([^"]*)"/g;
    let m;
    while ((m = re.exec(html)) !== null) {{
      const classes = new Set(m[1].split(/\\s+/).filter(Boolean));
      const attrs = new Map([
        ["data-ano", m[2]],
        ["data-index", m[3]],
        ["tabindex", m[4]],
      ]);
      const listeners = new Map();
      const g = {{
        dataset: {{ ano: m[2], index: m[3] }},
        classList: {{
          add(c) {{ classes.add(c); }},
          remove(c) {{ classes.delete(c); }},
          contains(c) {{ return classes.has(c); }},
        }},
        addEventListener(type, fn) {{
          if (!listeners.has(type)) listeners.set(type, []);
          listeners.get(type).push(fn);
        }},
        dispatchEvent(type, ev = {{}}) {{
          for (const fn of listeners.get(type) || []) fn(ev);
        }},
        setAttribute(k, v) {{ attrs.set(k, String(v)); }},
        getAttribute(k) {{ return attrs.get(k) ?? null; }},
        getBoundingClientRect() {{ return {{ left: 100 + groups.length * 40, top: 200, width: 32, height: 150 }}; }},
        focus() {{
          focusedEl = g;
          sandbox.document.activeElement = g;
          g.dispatchEvent("focus");
        }},
        _svg: svgEl,
      }};
      groups.push(g);
    }}
    return groups;
  }}

  function makeEl(id) {{
    const listeners = new Map();
    const classes = new Set();
    const attrs = new Map();
    let _innerHTML = "";
    let _groups = [];
    const el = {{
      id,
      style: {{ display: "", left: "", top: "" }},
      hidden: id === "year-tooltip",
      value: "",
      textContent: "",
      get innerHTML() {{ return _innerHTML; }},
      set innerHTML(v) {{
        _innerHTML = String(v);
        if (id === "year-chart") _groups = parseYearGroups(_innerHTML, el);
      }},
      open: false,
      disabled: false,
      placeholder: "",
      parentElement: {{ clientWidth: 640, clientHeight: 240 }},
      classList: {{
        add(name) {{ classes.add(name); }},
        remove(name) {{ classes.delete(name); }},
        toggle(name, force) {{
          if (force) classes.add(name);
          else classes.delete(name);
        }},
        contains(name) {{ return classes.has(name); }},
      }},
      addEventListener(type, fn) {{
        if (!listeners.has(type)) listeners.set(type, []);
        listeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        for (const fn of listeners.get(type) || []) fn(ev);
      }},
      querySelectorAll(sel) {{
        if (id === "year-chart" && sel === ".year-group") return _groups;
        return [];
      }},
      querySelector(sel) {{
        if (id === "year-chart") {{
          const m = sel.match(/data-ano="(\\d+)"/);
          if (m) return _groups.find(g => g.dataset.ano === m[1]) || null;
        }}
        return null;
      }},
      contains(node) {{
        if (id === "year-chart") return node === el || _groups.includes(node);
        return node === el;
      }},
      setAttribute(k, v) {{ attrs.set(k, String(v)); }},
      getAttribute(k) {{ return attrs.get(k) ?? null; }},
      removeAttribute(k) {{ attrs.delete(k); }},
      getBoundingClientRect() {{
        if (id === "year-tooltip") return {{ width: 220, height: 100 }};
        return {{ width: 640, height: 240, left: 40, top: 80 }};
      }},
      blur() {{}},
      focus() {{ focusedEl = el; }},
      showModal() {{ el.open = true; }},
      close() {{ el.open = false; }},
    }};
    return el;
  }}

  function getEl(id) {{
    if (!elements.has(id)) elements.set(id, makeEl(id));
    return elements.get(id);
  }}

  const winListeners = new Map();
  const docListeners = new Map();
  const locationObj = {{ pathname: "/auditoria", search: "", hash: "" }};
  function setLoc(url) {{
    const s = String(url || "/");
    const hIdx = s.indexOf("#");
    const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
    locationObj.hash = hIdx === -1 ? "" : s.slice(hIdx);
    const qIdx = beforeHash.indexOf("?");
    locationObj.pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
    locationObj.search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
  }}
  const sandbox = {{
    console,
    URLSearchParams,
    setTimeout,
    clearTimeout,
    location: locationObj,
    history: {{
      replaceState(_s, _t, url) {{ setLoc(url); }},
      pushState(_s, _t, url) {{ setLoc(url); }},
    }},
    document: {{
      activeElement: null,
      getElementById: getEl,
      addEventListener(type, fn) {{
        if (!docListeners.has(type)) docListeners.set(type, []);
        docListeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        for (const fn of docListeners.get(type) || []) fn(ev);
      }},
    }},
    window: {{
      innerWidth: 1200,
      innerHeight: 800,
      addEventListener(type, fn) {{
        if (!winListeners.has(type)) winListeners.set(type, []);
        winListeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        for (const fn of winListeners.get(type) || []) fn(ev);
      }},
    }},
    fetch: async () => ({{ ok: false, status: 404, json: async () => ({{}}) }}),
  }};

  const ctx = vm.createContext(sandbox);
  vm.runInContext(`globalThis.LAW_AUDIT_SITE_DATA = JSON.parse(${{JSON.stringify(JSON.stringify(payloadObj))}});`, ctx);
  vm.runInContext({json.dumps(site["app_js"])}, ctx);
  const getAno = () => vm.runInContext("state.ano", ctx);
  return {{ sandbox, getEl, getAno, getFocused: () => focusedEl }};
}}

const basePayload = {json.dumps(site["payload"])};
const plain = v => JSON.parse(JSON.stringify(v));

// 1. Sorted numeric union of positive years, absent entries are 0, filters do not alter series
{{
  const {{ sandbox, getEl, getAno }} = runDashboard(basePayload);
  const data = sandbox.buildYearTimelineData();
  assert.deepEqual(plain(data.years), [2019, 2020, 2021, 2022]);
  assert.equal(data.hasLawsSeries, true);
  assert.deepEqual(plain(data.points), [
    {{ year: 2019, leis: 4, achados: 0 }},
    {{ year: 2020, leis: 8, achados: 2 }},
    {{ year: 2021, leis: 5, achados: 0 }},
    {{ year: 2022, leis: 0, achados: 1 }},
  ]);
  assert.equal(getEl("year-meta").textContent, "2019–2022");
  assert.match(getEl("year-legend").innerHTML, /Leis publicadas/);
  assert.match(getEl("year-legend").innerHTML, /Achados/);

  // Tooltip formatting + ratio guard
  const tip2020 = sandbox.formatYearTooltip(data.points[1], true);
  assert.equal(tip2020.leisText, "8");
  assert.equal(tip2020.achadosText, "2");
  assert.equal(tip2020.ratioText, "0,25");
  assert.match(tip2020.html, /Achados por lei publicada/);

  // Zero catalog denominator omits ratio
  const tip2022 = sandbox.formatYearTooltip(data.points[3], true);
  assert.equal(tip2022.leisText, "0");
  assert.equal(tip2022.achadosText, "1");
  assert.equal(tip2022.ratioText, null);
  assert.doesNotMatch(tip2022.html, /Achados por lei publicada/);

  // Hover opens tooltip; Escape dismisses without clearing filter
  const svg = getEl("year-chart");
  let groups = svg.querySelectorAll(".year-group");
  assert.equal(groups.length, 4);

  // Clicking catalog-only year (2019) shows tooltip without navigating
  groups[0].dispatchEvent("click");
  assert.equal(getAno(), 0);
  assert.equal(sandbox.location.pathname + sandbox.location.search, "/auditoria");
  assert.equal(getEl("year-tooltip").hidden, false);
  assert.match(getEl("year-tooltip").innerHTML, /2019/);

  // Clicking year with findings (2020) navigates to /achados?ano=2020 (charts stay unfiltered on Auditoria)
  groups[1].dispatchEvent("click");
  assert.equal(sandbox.location.pathname + sandbox.location.search, "/achados?ano=2020");
  assert.equal(sandbox.buildYearTimelineData().years.length, 4);

  // Return to Auditoria to test hover/Escape and keyboard navigation
  sandbox.navigateRoute("/auditoria");
  groups = svg.querySelectorAll(".year-group");
  assert.equal(groups[1].classList.contains("is-selected"), false);
  assert.equal(groups[0].classList.contains("is-dimmed"), false);

  // Hover + Escape dismisses tooltip
  groups[1].dispatchEvent("mouseenter", {{ clientX: 250, clientY: 300 }});
  assert.equal(getEl("year-tooltip").hidden, false);
  sandbox.document.dispatchEvent("keydown", {{ key: "Escape", preventDefault() {{}} }});
  assert.equal(getEl("year-tooltip").hidden, true);

  // Keyboard navigation: ArrowRight / ArrowLeft / Home / End and Enter/Space drill-down
  groups[1].dispatchEvent("keydown", {{ key: "ArrowRight", preventDefault() {{}} }});
  assert.equal(sandbox.document.activeElement.dataset.ano, "2021");
  groups[2].dispatchEvent("keydown", {{ key: "ArrowLeft", preventDefault() {{}} }});
  assert.equal(sandbox.document.activeElement.dataset.ano, "2020");
  groups[1].dispatchEvent("keydown", {{ key: "End", preventDefault() {{}} }});
  assert.equal(sandbox.document.activeElement.dataset.ano, "2022");
  groups[3].dispatchEvent("keydown", {{ key: "Home", preventDefault() {{}} }});
  assert.equal(sandbox.document.activeElement.dataset.ano, "2019");
  groups[0].dispatchEvent("keydown", {{ key: "ArrowRight", preventDefault() {{}} }});
  assert.equal(sandbox.document.activeElement.dataset.ano, "2020");

  // Pressing Enter on 2020 navigates to /achados?ano=2020
  groups[1].dispatchEvent("keydown", {{ key: "Enter", preventDefault() {{}} }});
  assert.equal(sandbox.location.pathname + sandbox.location.search, "/achados?ano=2020");

  // Pressing Space on 2022 navigates to /achados?ano=2022
  sandbox.navigateRoute("/auditoria");
  groups = svg.querySelectorAll(".year-group");
  groups[3].dispatchEvent("keydown", {{ key: " ", preventDefault() {{}} }});
  assert.equal(sandbox.location.pathname + sandbox.location.search, "/achados?ano=2022");

  // Touchstart -> click on a year with findings navigates to /achados?ano=2020
  sandbox.navigateRoute("/auditoria");
  groups = svg.querySelectorAll(".year-group");
  groups[1].dispatchEvent("touchstart");
  groups[1].dispatchEvent("click");
  assert.equal(sandbox.location.pathname + sandbox.location.search, "/achados?ano=2020");

  // Resize preserves focused year on the replacement group so next arrow key keeps navigating years
  sandbox.navigateRoute("/auditoria");
  groups = svg.querySelectorAll(".year-group");
  groups[2].focus();
  const oldFocused = sandbox.document.activeElement;
  assert.equal(oldFocused.dataset.ano, "2021");
  sandbox.window.dispatchEvent("resize");
  const resizedGroups = svg.querySelectorAll(".year-group");
  assert.equal(sandbox.document.activeElement, resizedGroups[2]);
  assert.notEqual(sandbox.document.activeElement, oldFocused);
  sandbox.document.activeElement.dispatchEvent("keydown", {{ key: "ArrowRight", preventDefault() {{}} }});
  assert.equal(sandbox.document.activeElement, resizedGroups[3]);
  assert.equal(sandbox.document.activeElement.dataset.ano, "2022");
}}

// 2. Absent catalog series marks unavailable and omits ratio
{{
  const noCatalog = structuredClone(basePayload);
  delete noCatalog.resumo.normas_por_ano;
  const {{ sandbox, getEl }} = runDashboard(noCatalog);
  const data = sandbox.buildYearTimelineData();
  assert.equal(data.hasLawsSeries, false);
  assert.deepEqual(plain(data.years), [2020, 2022]);
  assert.match(getEl("year-legend").innerHTML, /indisponível/i);
  const tip = sandbox.formatYearTooltip(data.points[0], false);
  assert.equal(tip.leisText, "Indisponível");
  assert.equal(tip.ratioText, null);
  assert.doesNotMatch(tip.html, /Achados por lei publicada/);
}}

// 3. Empty union shows 'Sem dados por ano'
{{
  const emptyPayload = structuredClone(basePayload);
  emptyPayload.rows = [];
  emptyPayload.resumo.normas_por_ano = {{}};
  const {{ getEl }} = runDashboard(emptyPayload);
  assert.match(getEl("year-chart").innerHTML, /Sem dados por ano/);
  assert.equal(getEl("year-meta").textContent, "");
}}
""",
                encoding="utf-8",
            )
            res = subprocess.run([node, str(harness)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_ui_redesign_theme_nav_and_organic_constraints(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            data_dir = root / "data"
            data_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            achados = [
                {
                    "id": "MCR-00001",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://example.org/norma/1001",
                    "norma_alvo": "LO 10/2010",
                    "url_alvo": "https://example.org/norma/10",
                    "detalhe": "Cita norma revogada",
                    "trecho": "Art. 1º Aplica-se a Lei 10/2010.",
                    "teorema": "thm_1",
                },
            ]
            resumo = {
                "normas_no_catalogo": 5,
                "normas_com_texto": 4,
                "normas_revogadas_detectadas": 1,
                "total_achados": 1,
                "normas_por_ano": {"2020": 5},
                "revogadas": {},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)
            html = site["html"]
            css = site["styles_css"]

            # Organic handcrafted constraints: zero shadows, <=2 font families, subtle paper texture
            self.assertNotIn("box-shadow", css)
            self.assertNotIn("drop-shadow", css)
            font_families = re.findall(r"font-family\s*:\s*([^;]+);", css)
            self.assertTrue(len(font_families) >= 1)
            for ff in font_families:
                self.assertIn(ff.strip(), {"var(--sans)", "var(--mono)", "inherit"})
            self.assertIn("body::before", css)
            self.assertIn("feTurbulence", css)
            self.assertNotIn("hand-rule", html)
            self.assertNotIn("home-eyebrow", html)
            self.assertNotIn("home-section-kicker", html)
            self.assertNotIn("ev-checked", html)
            self.assertIn('<span class="panel-title">Catálogo de leis</span>', html)
            self.assertNotIn("Catálogo completo de leis", html)

            # Automatic light/dark theme tokens via prefers-color-scheme (no manual switcher)
            self.assertRegex(css, r":root\s*\{\s*color-scheme:\s*light;")
            self.assertRegex(
                css,
                r"@media\s*\(prefers-color-scheme:\s*dark\)\s*\{\s*:root\s*\{\s*color-scheme:\s*dark;",
            )
            self.assertNotIn("theme-init", html)
            self.assertNotIn("theme-toggle", html)
            self.assertNotIn("data-theme", html)
            self.assertNotIn("mcr-theme", html)

            # Floating pill nav replaces sidebar and stays a single-row pill on mobile
            self.assertIn('class="nav-wrap"', html)
            self.assertIn('class="nav-pill"', html)
            self.assertIn('class="nav-toggle"', html)
            self.assertIn('type="button"', html)
            self.assertIn('aria-label="Menu de navegação"', html)
            self.assertIn('aria-expanded="false"', html)
            self.assertIn('aria-controls="nav-links"', html)
            self.assertIn('<div class="nav-links" id="nav-links">', html)
            self.assertNotIn('role="menu"', html)
            self.assertNotIn('role="menuitem"', html)
            self.assertNotIn("nav-brand", html)
            self.assertNotIn('class="sidebar"', html)
            self.assertNotIn('id="audit-nav-cats"', html)
            self.assertNotIn('id="audit-nav-tipos"', html)
            self.assertNotIn('id="nav-cats"', html)
            self.assertNotIn('id="nav-tipos"', html)

            self.assertRegex(
                css,
                r"\.nav-toggle\s*\{[^}]*display:\s*none;[^}]*width:\s*44px;[^}]*height:\s*44px;",
            )
            mobile_nav_css = _extract_css_block(css, r"@media\s*\(max-width:\s*640px\)")
            self.assertIsNotNone(mobile_nav_css)
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill\s*\{[^}]*border-radius:\s*var\(--radius-panel\);",
            )
            self.assertRegex(mobile_nav_css, r"\.nav-pill\s*\{[^}]*padding:\s*5px;")
            self.assertRegex(
                mobile_nav_css, r"\.nav-pill\s*\{[^}]*flex-wrap:\s*nowrap;"
            )
            self.assertRegex(
                mobile_nav_css, r"\.nav-pill\s*\{[^}]*align-items:\s*center;"
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.city-switcher\s*\{[^}]*flex:\s*1 1 auto;[^}]*min-width:\s*0;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.city-switcher-trigger\s+\.city-switcher-name\s*\{[^}]*overflow:\s*hidden;[^}]*text-overflow:\s*ellipsis;[^}]*white-space:\s*nowrap;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill\.nav-ready\s*>\s*\.nav-toggle\s*\{[^}]*display:\s*inline-flex;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill\.nav-ready\s*>\s*\.nav-links\s*\{[^}]*display:\s*none;[^}]*position:\s*absolute;[^}]*top:\s*calc\(100%\s*\+\s*6px\);",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill\.nav-ready\.nav-open\s*>\s*\.nav-links\s*\{[^}]*display:\s*flex;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill\.nav-ready\s*>\s*\.nav-links\s*>\s*\.nav-link\s*\{[^}]*min-height:\s*44px;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill:not\(\.nav-ready\)\s*>\s*\.nav-links\s*\{[^}]*flex-wrap:\s*wrap;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-pill:not\(\.nav-ready\)\s*>\s*\.nav-links\s*>\s*\.nav-link\s*\{[^}]*min-height:\s*44px;",
            )
            self.assertRegex(
                mobile_nav_css,
                r"\.nav-link:focus-visible\s*\{[^}]*outline-offset:\s*-2px;",
            )
            self.assertNotRegex(
                css, r"\.nav-link\.active\s*\{[^}]*text-decoration:\s*underline;"
            )
            self.assertNotRegex(css, r"\.home-hero\s+h1\s*\{[^}]*max-width:")
            self.assertNotRegex(css, r"\.home-lead\s*\{[^}]*max-width:")
            self.assertIn('<table class="findings-table">', html)
            self.assertIn('<tbody id="tbody"></tbody>', html)
            self.assertRegex(
                css,
                r"table\s*\{[^}]*table-layout:\s*fixed;",
            )
            self.assertRegex(
                css, r"\.finding-id\s*\{[^}]*font-family:\s*var\(--mono\);"
            )
            self.assertRegex(css, r"\.finding-summary\s*\{[^}]*display:\s*block;")
            self.assertRegex(
                css, r"\.modal-layout\.has-sidebar\s*\{[^}]*grid-template-columns:"
            )
            self.assertIn('<tr class="law-row" data-open-id=', site["app_js"])

            # Editorial landing hero: unboxed, fluid headline, 44px CTAs, card-backed Home stats
            home_hero_css = re.search(r"\.home-hero\s*\{([^}]*)\}", css)
            self.assertIsNotNone(home_hero_css)
            self.assertNotIn("background:", home_hero_css.group(1))
            self.assertNotIn("border:", home_hero_css.group(1))
            self.assertNotIn("border-radius:", home_hero_css.group(1))
            self.assertRegex(css, r"\.home-hero\s+h1\s*\{[^}]*font-size:\s*clamp\(")
            self.assertRegex(
                css, r"\.btn-primary,\s*\.btn-secondary\s*\{[^}]*min-height:\s*44px;"
            )
            self.assertIn('id="home-stats"', html)
            home_stats_css = re.search(r"#home-stats\s*\{([^}]*)\}", css)
            self.assertIsNotNone(home_stats_css)
            self.assertNotIn("border-top:", home_stats_css.group(1))
            self.assertNotIn("border-bottom:", home_stats_css.group(1))
            self.assertNotIn("#home-stats .stat + .stat", css)

            def _iter_css_rules(sheet: str) -> list[tuple[str, str]]:
                cleaned = re.sub(r"/\*.*?\*/", "", sheet, flags=re.S)
                rules: list[tuple[str, str]] = []
                idx = 0
                n = len(cleaned)
                while idx < n:
                    brace = cleaned.find("{", idx)
                    if brace == -1:
                        break
                    prelude = cleaned[idx:brace].strip()
                    depth = 1
                    pos = brace + 1
                    while pos < n and depth > 0:
                        if cleaned[pos] == "{":
                            depth += 1
                        elif cleaned[pos] == "}":
                            depth -= 1
                        pos += 1
                    body = cleaned[brace + 1 : pos - 1]
                    idx = pos
                    if prelude.startswith("@media") or prelude.startswith("@supports"):
                        rules.extend(_iter_css_rules(body))
                    elif not prelude.startswith("@"):
                        rules.append((prelude, body))
                return rules

            css_rules = _iter_css_rules(css)

            def _selector_decls(target: str) -> str:
                return "\n".join(
                    body
                    for sel_list, body in css_rules
                    if target in [s.strip() for s in sel_list.split(",")]
                )

            for surface_sel in (
                ".stat",
                "#home-legislature-panel",
                ".home-editorial",
                ".home-method-item",
            ):
                surface_body = _selector_decls(surface_sel)
                self.assertIn("background: var(--surface);", surface_body, surface_sel)
                self.assertIn(
                    "border: 1px solid var(--border);", surface_body, surface_sel
                )
                self.assertIn(
                    "border-radius: var(--radius-panel);", surface_body, surface_sel
                )
            self.assertIsNone(re.search(r"#home-stats\s+\.stat\s*\{", css))
            home_leg_head_css = re.search(
                r"#home-legislature-panel\s+\.panel-head\s*\{([^}]*)\}", css
            )
            self.assertIsNotNone(home_leg_head_css)
            self.assertIn("border-bottom: none;", home_leg_head_css.group(1))
            home_leg_body_css = re.search(
                r"#home-legislature-panel\s+\.panel-body\s*\{([^}]*)\}", css
            )
            self.assertIsNotNone(home_leg_body_css)
            self.assertIn("padding: 0;", home_leg_body_css.group(1))
            home_leg_foot_css = re.search(
                r"#home-legislature-panel\s+\.legislature-foot\s*\{([^}]*)\}", css
            )
            self.assertIsNotNone(home_leg_foot_css)
            self.assertIn("border-top: none;", home_leg_foot_css.group(1))
            for sel in (r"\.home-story", r"\.home-disclaimer", r"\.home-explanations"):
                block = re.search(rf"{sel}\s*\{{([^}}]*)\}}", css)
                self.assertIsNotNone(block)
                self.assertNotIn("border-top:", block.group(1))
            self.assertNotIn('id="stats"', html)

            # Framed Home legislature panel, story panel, and method cards; closed-by-default 1-column glossary in footer
            html_norm = _normalize_html_ws(html)
            self.assertIn(
                '<section class="home-legislature" id="home-legislature-panel"',
                html_norm,
            )
            self.assertIn(
                '<section class="home-explanations" id="home-explanations"', html_norm
            )
            self.assertNotIn('<section class="home-grid">', html)
            self.assertIn('<details class="glossary-disclosure">', html)
            self.assertNotIn('id="home-glossary-disclosure"', html)
            glossary_disclosure_css = re.search(
                r"\.glossary-disclosure\s*\{([^}]*)\}", css
            )
            self.assertIsNotNone(glossary_disclosure_css)
            self.assertIn("flex: 0 0 100%;", glossary_disclosure_css.group(1))
            self.assertIn("min-width: 0;", glossary_disclosure_css.group(1))
            self.assertNotIn("margin-top:", glossary_disclosure_css.group(1))
            self.assertNotIn("border-top:", glossary_disclosure_css.group(1))
            self.assertIn(
                "border-bottom: 1px solid var(--border);",
                glossary_disclosure_css.group(1),
            )
            glossary_css = re.search(r"\.glossary\s*\{([^}]*)\}", css)
            glossary_list_css = re.search(r"\.glossary-list\s*\{([^}]*)\}", css)
            self.assertIsNotNone(glossary_css)
            self.assertIsNotNone(glossary_list_css)
            self.assertNotIn("grid-template-columns", glossary_css.group(1))
            self.assertNotIn("grid-template-columns", glossary_list_css.group(1))
            self.assertIn("flex-direction: column;", glossary_list_css.group(1))
            self.assertIn(
                "Nenhuma categoria registrada na auditoria atual.", site["app_js"]
            )

            # Home sections use full .page-shell width without internal width caps
            self.assertRegex(css, r"\.page-shell\s*\{[^}]*max-width:\s*1240px;")
            home_editorial_css = re.search(r"\.home-editorial\s*\{([^}]*)\}", css)
            home_method_css = re.search(r"\.home-method\s*\{([^}]*)\}", css)
            self.assertIsNotNone(home_editorial_css)
            self.assertIsNotNone(home_method_css)
            self.assertRegex(
                home_editorial_css.group(1),
                r"grid-template-columns:\s*repeat\(3,\s*minmax\(0,\s*1fr\)\);",
            )
            self.assertRegex(
                home_method_css.group(1),
                r"grid-template-columns:\s*repeat\(2,\s*minmax\(0,\s*1fr\)\);",
            )
            stack_760_match = re.search(
                r"@media\s*\(max-width:\s*760px\)\s*\{(.*?)\n\s*\}", css, re.S
            )
            self.assertIsNotNone(stack_760_match)
            self.assertRegex(
                stack_760_match.group(1),
                r"\.home-editorial,\s*\.home-method\s*\{[^}]*grid-template-columns:\s*minmax\(0,\s*1fr\);",
            )

            home_selector_re = re.compile(
                r"(?:#view-home\b|[.#]home-[a-zA-Z0-9_-]*|[.#]glossary[a-zA-Z0-9_-]*|"
                r"\.(?:content|stats|panel-head|panel-body|evidence-note|legislature-[a-zA-Z0-9_-]*)\b)"
            )
            excluded_selector_re = re.compile(
                r"(?:\.page-shell\b|\.legislature-bar-fill\b|\.cat-bar-fill\b|\.bar-fill\b|\.pipeline-svg-mobile\b)"
            )
            ch_ex_re = re.compile(r"(?:^|[^a-zA-Z_-])\d+(?:\.\d+)?(?:ch|ex)\b", re.I)

            for selector_list, body in css_rules:
                selectors = [s.strip() for s in selector_list.split(",") if s.strip()]
                matched = [
                    s
                    for s in selectors
                    if home_selector_re.search(s) and not excluded_selector_re.search(s)
                ]
                if not matched:
                    continue
                for decl in body.split(";"):
                    if ":" not in decl:
                        continue
                    prop, val = decl.split(":", 1)
                    prop_name = prop.strip().lower()
                    val_clean = re.sub(
                        r"\s*!important\s*$", "", val.strip(), flags=re.I
                    ).lower()
                    if prop_name in {"max-width", "max-inline-size"}:
                        self.assertIn(
                            val_clean,
                            {"none", "100%"},
                            f"Unexpected {prop_name}: {val.strip()} in {matched}",
                        )
                    elif prop_name in {"width", "inline-size", "grid-template-columns"}:
                        self.assertIsNone(
                            ch_ex_re.search(val_clean),
                            f"Unexpected ch/ex cap in {prop_name}: {val.strip()} for {matched}",
                        )

            # Consistent dropdown toolbars above tables in both Achados and Catálogo
            for el_id in (
                "audit-cat",
                "audit-sev",
                "audit-leg",
                "audit-tipo",
                "audit-ano",
                "q",
                "law-tema",
                "law-tipo",
                "law-ano",
                "law-status",
                "law-q",
            ):
                self.assertIn(f'id="{el_id}"', html)
            self.assertLess(html.index('id="audit-cat"'), html.index('id="tbody"'))
            self.assertLess(html.index('id="audit-sev"'), html.index('id="tbody"'))
            self.assertLess(html.index('id="law-tema"'), html.index('id="law-tbody"'))

            # Combined year chart preserves hatch pattern and secondary token for colorblind safety
            self.assertIn('id="laws-hatch"', site["app_js"])
            self.assertIn("var(--chart-secondary)", site["app_js"])

            # Shared animated pipeline uses mapped theme tokens, container query, and motion gating.
            assert_shared_pipeline_css(self, css, allow_other_animations=True)

    def _assert_pipeline_svg_graph(
        self, root_el: ET.Element, *, layout: str
    ) -> set[str]:
        svg_ns = {"svg": "http://www.w3.org/2000/svg"}
        self.assertEqual(root_el.attrib.get("role"), "img")
        expected_figure = (
            "pipeline-infographic"
            if layout == "desktop"
            else "pipeline-infographic-mobile"
        )
        self.assertEqual(root_el.attrib.get("data-figure"), expected_figure)

        all_ids = [el.attrib["id"] for el in root_el.iter() if "id" in el.attrib]
        self.assertEqual(len(all_ids), len(set(all_ids)))
        local_ids = set(all_ids)
        title_id = f"pipeline-{layout}-title"
        desc_id = f"pipeline-{layout}-desc"
        self.assertEqual(root_el.attrib.get("aria-labelledby"), f"{title_id} {desc_id}")
        title = root_el.find(f"svg:title[@id='{title_id}']", svg_ns)
        desc = root_el.find(f"svg:desc[@id='{desc_id}']", svg_ns)
        self.assertIsNotNone(title)
        self.assertIsNotNone(desc)
        self.assertIn("Do SAPL ao painel", title.text or "")
        desc_text = desc.text or ""
        self.assertIn("metadados que seguem direto para as regras", desc_text)
        self.assertIn("O TypeSafe Jev analisa o texto extraído das normas", desc_text)
        self.assertIn("escores heurísticos não verificados", desc_text)
        self.assertIn(
            "não entram nas provas do Lean 4 nem comprovam autoria por IA", desc_text
        )
        self.assertIn(
            "o kernel do Lean 4 (decide +kernel) checa proposições", desc_text
        )
        self.assertIn("sem certificar a fidelidade do PDF", desc_text)
        self.assertNotIn("ocultação", desc_text)

        cards = {
            card.attrib["data-stage"]: card
            for card in root_el.findall(
                ".//svg:g[@data-layer='nodes']/svg:rect[@data-stage]", svg_ns
            )
        }
        groups = (
            ("sapl",),
            ("pdf", "metadados", "texto"),
            ("parser", "regras"),
            ("typesafe", "lean"),
            ("painel",),
        )
        self.assertCountEqual(cards.keys(), (key for group in groups for key in group))
        self.assertIsNone(root_el.find(".//svg:rect[@class='pl-triage-band']", svg_ns))
        layers = [
            [
                (int(cards[key].attrib["y"]), int(cards[key].attrib["height"]))
                for key in group
            ]
            for group in groups
        ]
        for earlier, later in zip(layers[:-1], layers[1:], strict=True):
            self.assertLess(
                max(y + height for y, height in earlier),
                min(y for y, _ in later),
            )
        self.assertIn("pl-triage-card", cards["typesafe"].attrib["class"].split())
        self.assertIn("pl-card-kernel", cards["lean"].attrib["class"].split())
        self.assertIn("pl-card-meta", cards["metadados"].attrib["class"].split())
        titles = (
            "SAPL",
            "PDF",
            "Metadados",
            "Texto",
            "Parser",
            "Regras",
            "TypeSafe Jev",
            "Lean 4",
            "Painel",
        )
        labels = {
            group.attrib["data-stage"]: group.findtext("svg:text", namespaces=svg_ns)
            for group in root_el.findall(
                ".//svg:g[@data-layer='labels']/svg:g[@data-stage]", svg_ns
            )
        }
        self.assertEqual(
            labels,
            dict(zip((key for group in groups for key in group), titles, strict=True)),
        )
        self.assertEqual(
            root_el.findtext(
                ".//svg:g[@data-stage='typesafe']/svg:text[@class='pl-detail']",
                namespaces=svg_ns,
            ),
            "Modelo de decisão",
        )
        self.assertIsNotNone(root_el.find(".//svg:text[.='Texto da norma']", svg_ns))
        svg_labels = {el.text for el in root_el.findall(".//svg:text", svg_ns)}
        self.assertTrue(
            {
                "01 · FONTE",
                "02 · EXTRAÇÃO",
                "03 · PROCESSAMENTO",
                "04 · ANÁLISE",
                "05 · PUBLICAÇÃO",
            }.issubset(svg_labels)
        )
        self.assertTrue(
            svg_labels.isdisjoint({"Via PDF", "Via metadados", "VIA DIRETA"})
        )

        arrow = f"pl-{layout}-arrow"
        ai_arrow = f"pl-{layout}-triage-arrow"
        self.assertTrue({arrow, ai_arrow}.issubset(local_ids))
        connectors = [
            (
                path.attrib["data-from"],
                path.attrib["data-to"],
                path.attrib["marker-end"],
            )
            for path in root_el.findall(
                ".//svg:g[@data-layer='connectors']/svg:path[@data-from]", svg_ns
            )
        ]
        self.assertCountEqual(
            connectors,
            [
                ("sapl", "pdf", f"url(#{arrow})"),
                ("pdf", "texto", f"url(#{arrow})"),
                ("sapl", "metadados", f"url(#{arrow})"),
                ("metadados", "regras", f"url(#{arrow})"),
                ("texto", "parser", f"url(#{arrow})"),
                ("parser", "regras", f"url(#{arrow})"),
                ("regras", "lean", f"url(#{arrow})"),
                ("lean", "painel", f"url(#{arrow})"),
                ("texto", "typesafe", f"url(#{ai_arrow})"),
                ("typesafe", "painel", f"url(#{ai_arrow})"),
            ],
        )
        return local_ids

    def test_readme_pipeline_assets(self) -> None:
        repo_root = Path(__file__).resolve().parents[1]
        svg_path = repo_root / "docs" / "pipeline-infographic.svg"
        png_path = repo_root / "docs" / "pipeline-infographic.png"
        dark_png_path = repo_root / "docs" / "pipeline-infographic-dark.png"
        readme_path = repo_root / "README.md"

        self.assertTrue(svg_path.is_file(), f"Missing {svg_path}")
        self.assertTrue(png_path.is_file(), f"Missing {png_path}")
        self.assertTrue(dark_png_path.is_file(), f"Missing {dark_png_path}")

        svg_ns = {"svg": "http://www.w3.org/2000/svg"}
        svg_text = svg_path.read_text(encoding="utf-8")
        self.assertNotIn("sem lean", svg_text.lower())
        self.assertNotIn("stroke-dasharray", svg_text)
        svg_root = ET.fromstring(svg_text)
        style_el = svg_root.find("svg:style", svg_ns)
        self.assertIsNotNone(style_el)
        style_text = style_el.text or ""
        self.assertNotIn(".pl-bg", style_text)
        self.assertNotIn(".pl-frame", style_text)
        self.assertIn("@media (prefers-color-scheme: dark)", style_text)
        self.assertIn("#191815", style_text)
        self.assertIn("#F0AF95", style_text)
        self._assert_pipeline_svg_graph(svg_root, layout="desktop")

        for asset_path in (png_path, dark_png_path):
            png_bytes = asset_path.read_bytes()
            self.assertEqual(png_bytes[:8], b"\x89PNG\r\n\x1a\n")
            self.assertEqual(png_bytes[12:16], b"IHDR")
            width, height = struct.unpack(">II", png_bytes[16:24])
            self.assertEqual(
                (width, height),
                (2 * int(svg_root.attrib["width"]), 2 * int(svg_root.attrib["height"])),
            )
            self.assertIn(png_bytes[25], (2, 6), f"{asset_path.name} must be truecolor")

        readme = readme_path.read_text(encoding="utf-8")
        picture_match = re.search(r"<picture>(.*?)</picture>", readme, re.S)
        self.assertIsNotNone(picture_match)
        picture_html = picture_match.group(1)
        self.assertIn(
            'media="(prefers-color-scheme: dark)" srcset="docs/pipeline-infographic-dark.png"',
            picture_html,
        )
        self.assertIn(
            'media="(prefers-color-scheme: light)" srcset="docs/pipeline-infographic.png"',
            picture_html,
        )
        img_match = re.search(
            r'<img\s+alt="([^"]+)"\s+src="(docs/pipeline-infographic\.png)"\s*/?>',
            picture_html,
        )
        self.assertIsNotNone(img_match)
        alt_text = img_match.group(1).strip()
        self.assertGreaterEqual(len(alt_text), 30)
        self.assertIn("Five layers from SAPL", alt_text)
        self.assertIn("Metadata goes straight to the audit rules", alt_text)
        self.assertIn(
            "TypeSafe Jev decision model scores extracted enacted norm text",
            alt_text,
        )
        self.assertIn("go to the dashboard on separate paths", alt_text)
        self.assertNotIn("no-lean", alt_text.lower())
        pipeline_section_match = re.search(
            r"## From PDFs to auditable findings\n(.*?)\n## ",
            readme,
            re.S,
        )
        self.assertIsNotNone(pipeline_section_match)
        self.assertIn(
            "SAPL catalog metadata goes straight to the rules without PDF text extraction.",
            pipeline_section_match.group(1),
        )
        self.assertNotIn("shortcut", pipeline_section_match.group(1).lower())
        self.assertIn(
            "The public catalog can display these unverified scores. They do not feed Lean 4 proofs or establish AI authorship.",
            pipeline_section_match.group(1),
        )
        self.assertNotIn("no-lean", pipeline_section_match.group(1).lower())
        self.assertNotIn("sem lean", pipeline_section_match.group(1).lower())
        self.assertNotIn("26 audit categories", readme)
        self.assertIn("decoding the quoted excerpt when applicable", readme)
        self.assertIn(
            "checking the rule over analyzer-extracted values in the remaining cases",
            readme,
        )
        self.assertIn("(docs/pipeline-infographic.svg)", readme)
        self.assertIn("(#source-evidence-and-proof-scope)", readme)
        self.assertIn("DataExtraidaConfere", readme)
        self.assertIn("decodificarDataExtenso", readme)
        self.assertIn("dataValida 31 11 1989 = false", readme)

    def test_home_pipeline_example_audit_link_clears_stale_search(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            achados = [
                {
                    "id": "MCR-00001",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://sapl.marechalcandidorondon.pr.leg.br/norma/1001",
                    "norma_alvo": "LO 10/2010",
                    "url_alvo": "https://sapl.marechalcandidorondon.pr.leg.br/norma/10",
                    "detalhe": "Cita norma revogada",
                    "trecho": "Art. 1º Aplica-se a Lei 10/2010.",
                    "teorema": "thm_1",
                },
                {
                    "id": "MCR-01607",
                    "categoria": "data_impossivel",
                    "grau": "certo",
                    "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:1989-11-30;2157",
                    "norma_origem": "LO 2157/1989",
                    "url_origem": "https://sapl.marechalcandidorondon.pr.leg.br/norma/12952",
                    "norma_alvo": "LO 2157/1989",
                    "url_alvo": "https://sapl.marechalcandidorondon.pr.leg.br/norma/12952",
                    "detalhe": "Data inexistente: 31/11/1989",
                    "trecho": "em 31 de novembro de 1989.",
                    "teorema": "data_imp_01607",
                    "evidencias": [
                        {
                            "papel": "data_citada",
                            "tipo_fonte": "texto_extraido",
                            "source_id": 12952,
                            "url": "https://sapl.marechalcandidorondon.pr.leg.br/norma/12952",
                            "snapshot": "txt/12952.txt",
                            "sha256": "ece34b8a1f07fc07c98a832c16310745df4607b73d51728624e18c6ff6f3a201",
                            "trecho_exato": "31 de novembro de 1989",
                            "inicio": 5651,
                            "fim": 5673,
                            "linha_inicio": 145,
                            "linha_fim": 145,
                        }
                    ],
                },
            ]
            resumo = {
                "normas_no_catalogo": 2,
                "normas_com_texto": 2,
                "normas_revogadas_detectadas": 1,
                "total_achados": 2,
                "revogadas": {},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")
            data_dir = root / "data" / "mcr"
            data_dir.mkdir(parents=True)
            catalog = [
                {
                    "source_id": 12952,
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:1989-11-30;2157",
                    "tipo_sigla": "LO",
                    "numero": "2157",
                    "ano": 1989,
                    "data": "1989-11-30",
                    "ementa": "Lei Ordinária 2157/1989.",
                    "url_norma": "https://sapl.marechalcandidorondon.pr.leg.br/norma/12952",
                    "url_pdf": "https://sapl.marechalcandidorondon.pr.leg.br/norma/12952.pdf",
                }
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )

            no_cat_html = docs_dir / "no-cat.html"
            generate_site(res_dir, no_cat_html, data_dir=root / "missing-data")
            self.assertRegex(
                _normalize_html_ws(no_cat_html.read_text(encoding="utf-8")),
                r'<a id="home-pipeline-audit-link" href="\./achados\?categoria=data_impossivel&amp;tipo=LO&amp;ano=1989">\s*Ver achados na auditoria\s*</a>',
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)
            html = site["html"]
            html_norm = _normalize_html_ws(html)
            self.assertIn("<strong>Exemplo real</strong>", html_norm)
            self.assertRegex(
                html_norm,
                r'<a href="https://sapl\.marechalcandidorondon\.pr\.leg\.br/norma/12952" target="_blank" rel="noopener noreferrer">\s*Consultar norma no SAPL\s*</a>',
            )

            link_match = re.search(
                r'<a id="home-pipeline-audit-link" href="([^"]+)">\s*Ver achados na auditoria\s*</a>',
                html_norm,
            )
            self.assertIsNotNone(link_match)
            scoped_href = link_match.group(1)
            self.assertEqual(
                scoped_href, "./achados?lei=12952&amp;categoria=data_impossivel"
            )
            scoped_url = html_unescape(scoped_href).removeprefix(".")

            data_js = site["data_js"]
            js_code = site["app_js"]

            harness = f"""
const assert = require("assert");
const vm = require("vm");

class FakeEl {{
  constructor(id, tag = "DIV") {{
    this.id = id;
    this.tagName = tag;
    this.style = {{}};
    this.dataset = {{}};
    this.attributes = new Map();
    this.listeners = new Map();
    this.children = [];
    this.value = "";
    this.textContent = "";
    this.innerHTML = "";
    this.hidden = false;
    this.open = false;
    this.classList = {{
      _set: new Set(),
      add(...xs) {{ xs.forEach(x => this._set.add(x)); }},
      remove(...xs) {{ xs.forEach(x => this._set.delete(x)); }},
      toggle(x, f) {{ if (f === undefined ? !this._set.has(x) : f) this._set.add(x); else this._set.delete(x); }},
      contains(x) {{ return this._set.has(x); }},
    }};
  }}
  addEventListener(type, fn) {{
    if (!this.listeners.has(type)) this.listeners.set(type, []);
    this.listeners.get(type).push(fn);
  }}
  dispatchEvent(type, ev = {{}}) {{
    const event = Object.assign({{ target: this, currentTarget: this, preventDefault() {{}} }}, ev);
    for (const fn of this.listeners.get(type) || []) fn(event);
  }}
  setAttribute(k, v) {{ this.attributes.set(k, String(v)); }}
  getAttribute(k) {{ return this.attributes.has(k) ? this.attributes.get(k) : null; }}
  removeAttribute(k) {{ this.attributes.delete(k); }}
  querySelector() {{ return null; }}
  querySelectorAll() {{ return []; }}
  appendChild(c) {{ this.children.push(c); return c; }}
  scrollIntoView() {{}}
  focus() {{}}
  close() {{ this.open = false; }}
  showModal() {{ this.open = true; }}
}}

const els = new Map();
function getEl(id, tag = "DIV") {{
  if (!els.has(id)) els.set(id, new FakeEl(id, tag));
  return els.get(id);
}}
for (const id of ["q", "law-q"]) getEl(id, "INPUT");
getEl("site-assets", "SCRIPT").textContent = {json.dumps(site["asset_urls_raw"])};
for (const id of ["audit-cat", "audit-sev", "audit-tipo", "audit-ano", "law-tema", "law-tipo", "law-ano", "law-status", "law-sort"]) getEl(id, "SELECT");
for (const id of ["law-modal"]) getEl(id, "DIALOG");

const winListeners = new Map();
const docListeners = new Map();
const loc = {{ pathname: "/achados", search: "", hash: "" }};
function setLoc(u) {{
  const s = String(u || "/");
  const hIdx = s.indexOf("#");
  const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
  loc.hash = hIdx === -1 ? "" : s.slice(hIdx);
  const qIdx = beforeHash.indexOf("?");
  loc.pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
  loc.search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
}}
const sandbox = {{
  console,
  URLSearchParams,
  Map,
  Set,
  Number,
  String,
  Array,
  Object,
  Math,
  Date,
  RegExp,
  JSON,
  Promise,
  setTimeout,
  clearTimeout,
  requestAnimationFrame: fn => fn(0),
  location: loc,
  history: {{
    replaceState(_s, _t, u) {{ setLoc(u); }},
    pushState(_s, _t, u) {{ setLoc(u); }},
  }},
  window: {{
    addEventListener(type, fn) {{
      if (!winListeners.has(type)) winListeners.set(type, []);
      winListeners.get(type).push(fn);
    }},
    dispatchEvent(type) {{
      for (const fn of winListeners.get(type) || []) fn({{}});
    }},
    matchMedia: () => ({{ matches: false, addEventListener() {{}} }}),
    scrollTo() {{}},
    innerWidth: 1200,
  }},
  document: {{
    getElementById(id) {{ return getEl(id); }},
    querySelector() {{ return null; }},
    querySelectorAll() {{ return []; }},
    createElement(tag) {{ return new FakeEl("", tag.toUpperCase()); }},
    addEventListener(type, fn) {{
      if (!docListeners.has(type)) docListeners.set(type, []);
      docListeners.get(type).push(fn);
    }},
    activeElement: null,
  }},
}};
sandbox.globalThis = sandbox;
vm.createContext(sandbox);
vm.runInContext({json.dumps(data_js)}, sandbox);
vm.runInContext({json.dumps(js_code)}, sandbox);

// 1. Enter a nonmatching search in Audit -> 0 findings
const qEl = getEl("q");
qEl.value = "termo-sem-correspondencia-xyz";
qEl.dispatchEvent("input", {{ target: qEl }});
assert.equal(getEl("match-count").textContent, "0 / 2");
assert.doesNotMatch(getEl("tbody").innerHTML, /31\\/11\\/1989/);

// 2. Return to Home
setLoc("/");
sandbox.window.dispatchEvent("popstate");
assert.equal(getEl("view-home").style.display, "");
assert.equal(getEl("view-findings").style.display, "none");

// 3. Follow the pipeline example's scoped Findings link
setLoc({json.dumps(scoped_url)});
sandbox.window.dispatchEvent("popstate");
assert.equal(getEl("view-findings").style.display, "");
assert.equal(getEl("view-audit").style.display, "none");
assert.equal(qEl.value, "");
assert.equal(getEl("match-count").textContent, "1 / 2");
assert.match(getEl("tbody").innerHTML, /Data inexistente: 31\\/11\\/1989/);
assert.match(getEl("tbody").innerHTML, /LO 2157\\/1989/);
assert.doesNotMatch(getEl("tbody").innerHTML, /MCR-99999/);
"""
            harness_path = root / "harness.js"
            harness_path.write_text(harness, encoding="utf-8")
            res = subprocess.run(
                [node, str(harness_path)],
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(
                res.returncode, 0, f"Node harness failed:\n{res.stderr}\n{res.stdout}"
            )

    def test_auditoria_dropdown_filters_theme_skeleton_and_countup(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            achados = []
            for idx in range(1, 106):
                cat = "remissao_norma_revogada" if idx <= 102 else "lacuna_numeracao"
                tipo = "LO" if idx % 2 == 1 else "LC"
                ano = 2020 if idx <= 103 else 2021
                achados.append(
                    {
                        "id": f"MCR-{idx:05d}",
                        "categoria": cat,
                        "grau": "certo",
                        "urn_origem": f"urn:lex:br;parana;marechal.candido.rondon:municipal:lei:{ano}-01-10;{idx}",
                        "norma_origem": f"{tipo} {idx}/{ano}",
                        "url_origem": f"https://example.org/norma/{idx}",
                        "norma_alvo": "LO 10/2010",
                        "url_alvo": "https://example.org/norma/10",
                        "detalhe": f"Detalhe {idx}",
                        "trecho": f"Art. {idx}º texto.",
                        "teorema": f"thm_{idx}",
                    }
                )
            resumo = {
                "normas_no_catalogo": 120,
                "normas_com_texto": 115,
                "normas_revogadas_detectadas": 12,
                "total_achados": len(achados),
                "normas_por_ano": {"2020": 80, "2021": 40},
                "revogadas": {},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=root / "missing-data")
            site = _load_generated_site(out_html)

            harness = root / "test_redesign_behavior.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import vm from "node:vm";

const basePayload = {json.dumps(site["payload"])};
basePayload.catalog_count = 2;
basePayload.rows[0].origin_law_id = 1001;
const fakeAssets = {{
  laws: "./laws.json?v=00000000",
  search: Object.fromEntries(Array.from({{ length: 64 }}, (_, i) => [i.toString(16).padStart(2, "0"), `./search/${{i.toString(16).padStart(2, "0")}}.json?v=00000000`])),
  txt: {{}},
}};

function runApp(opts = {{}}) {{
  const payloadObj = structuredClone(opts.payload || basePayload);
  const elements = new Map();
  const reducedMotion = !!opts.reducedMotion;
  const rafQueue = [];
  const ioInstances = [];

  function parseCountEls(html) {{
    const found = [];
    const re = /data-count-target="(\\d+)"/g;
    let m;
    while ((m = re.exec(html)) !== null) {{
      const el = {{
        dataset: {{ countTarget: m[1] }},
        textContent: "",
      }};
      found.push(el);
    }}
    return found;
  }}

  function parseClearBtns(html) {{
    const found = [];
    const re = /data-clear="([^"]+)"/g;
    let m;
    while ((m = re.exec(html)) !== null) {{
      const btnListeners = new Map();
      const btn = {{
        dataset: {{ clear: m[1] }},
        addEventListener(type, fn) {{
          if (!btnListeners.has(type)) btnListeners.set(type, []);
          btnListeners.get(type).push(fn);
        }},
        dispatchEvent(type, ev = {{}}) {{
          for (const fn of btnListeners.get(type) || []) fn(ev);
        }},
      }};
      found.push(btn);
    }}
    return found;
  }}

  function makeEl(id) {{
    const listeners = new Map();
    const classes = new Set();
    const attrs = new Map();
    let _innerHTML = "";
    let _countEls = [];
    let _clearBtns = [];
    const el = {{
      id,
      style: {{ display: "", left: "", top: "" }},
      hidden: id === "year-tooltip",
      value: "",
      textContent: "",
      offsetWidth: 100,
      get innerHTML() {{ return _innerHTML; }},
      set innerHTML(v) {{
        _innerHTML = String(v);
        if (id === "home-stats" || id === "stats") _countEls = parseCountEls(_innerHTML);
        if (id === "active-filters") _clearBtns = parseClearBtns(_innerHTML);
      }},
      open: false,
      disabled: false,
      placeholder: "",
      parentElement: {{ clientWidth: 640, clientHeight: 240 }},
      classList: {{
        add(name) {{ classes.add(name); }},
        remove(name) {{ classes.delete(name); }},
        toggle(name, force) {{
          if (force === undefined) {{
            if (classes.has(name)) classes.delete(name);
            else classes.add(name);
          }} else if (force) {{
            classes.add(name);
          }} else {{
            classes.delete(name);
          }}
        }},
        contains(name) {{ return classes.has(name); }},
      }},
      addEventListener(type, fn) {{
        if (!listeners.has(type)) listeners.set(type, []);
        listeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        if (!ev.target) ev.target = el;
        if (!ev.currentTarget) ev.currentTarget = el;
        for (const fn of listeners.get(type) || []) fn(ev);
      }},
      querySelectorAll(sel) {{
        if (sel.includes("[data-count-target]")) return _countEls;
        if (sel.includes("[data-clear]")) return _clearBtns;
        return [];
      }},
      querySelector() {{ return null; }},
      contains(node) {{ return node === el; }},
      setAttribute(k, v) {{ attrs.set(k, String(v)); }},
      getAttribute(k) {{ return attrs.get(k) ?? null; }},
      removeAttribute(k) {{ attrs.delete(k); }},
      getBoundingClientRect() {{ return {{ width: 640, height: 240, left: 0, top: 0 }}; }},
      blur() {{}},
      focus() {{}},
      showModal() {{ el.open = true; }},
      close() {{ el.open = false; }},
    }};
    return el;
  }}

  function getEl(id) {{
    if (!elements.has(id)) elements.set(id, makeEl(id));
    return elements.get(id);
  }}

  getEl("site-assets").textContent = JSON.stringify(fakeAssets);

  const winListeners = new Map();
  const docListeners = new Map();
  const locationObj = {{ pathname: "/", search: "", hash: "" }};
  function setLoc(url) {{
    const s = String(url || "/");
    const hIdx = s.indexOf("#");
    const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
    locationObj.hash = hIdx === -1 ? "" : s.slice(hIdx);
    const qIdx = beforeHash.indexOf("?");
    locationObj.pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
    locationObj.search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
  }}
  if (opts.url) setLoc(opts.url);
  else if (opts.hash) locationObj.hash = opts.hash;
  const timers = [];

  let nowMs = 1000;
  const sandbox = {{
    console,
    URLSearchParams,
    performance: {{ now: () => nowMs }},
    setTimeout(fn, ms) {{
      const entry = {{ id: timers.length + 1, fn, ms, cleared: false }};
      timers.push(entry);
      return entry.id;
    }},
    clearTimeout(id) {{
      const entry = timers.find(t => t.id === id);
      if (entry) entry.cleared = true;
    }},
    requestAnimationFrame(fn) {{
      const id = rafQueue.length + 1;
      rafQueue.push({{ id, fn, cancelled: false }});
      return id;
    }},
    cancelAnimationFrame(id) {{
      const item = rafQueue.find(r => r.id === id);
      if (item) item.cancelled = true;
    }},
    IntersectionObserver: opts.noIO ? undefined : class FakeIO {{
      constructor(cb) {{
        this.cb = cb;
        this.observed = [];
        ioInstances.push(this);
      }}
      observe(el) {{ this.observed.push(el); }}
      unobserve() {{}}
      disconnect() {{ this.observed = []; }}
    }},
    location: locationObj,
    history: {{
      replaceState(_s, _t, url) {{ setLoc(url); }},
      pushState(_s, _t, url) {{ setLoc(url); }},
    }},
    document: {{
      activeElement: null,
      getElementById: getEl,
      addEventListener(type, fn) {{
        if (!docListeners.has(type)) docListeners.set(type, []);
        docListeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        for (const fn of docListeners.get(type) || []) fn(ev);
      }},
    }},
    window: {{
      innerWidth: 1200,
      innerHeight: 800,
      matchMedia(q) {{
        return {{
          matches: q.includes("prefers-reduced-motion") ? reducedMotion : false,
          addEventListener() {{}},
        }};
      }},
      addEventListener(type, fn) {{
        if (!winListeners.has(type)) winListeners.set(type, []);
        winListeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        for (const fn of winListeners.get(type) || []) fn(ev);
      }},
    }},
    fetch: opts.fetch || (async () => ({{ ok: false, status: 404, json: async () => ({{}}) }})),
  }};

  const ctx = vm.createContext(sandbox);
  vm.runInContext(`globalThis.LAW_AUDIT_SITE_DATA = JSON.parse(${{JSON.stringify(JSON.stringify(payloadObj))}});`, ctx);
  vm.runInContext({json.dumps(site["app_js"])}, ctx);
  return {{
    sandbox,
    ctx,
    getEl,
    timers,
    rafQueue,
    ioInstances,
    setNow(v) {{ nowMs = v; }},
    flushRaf(stepMs) {{
      nowMs += stepMs;
      const pending = rafQueue.splice(0, rafQueue.length);
      for (const item of pending) {{
        if (!item.cancelled) item.fn(nowMs);
      }}
    }},
    evalExpr(expr) {{ return vm.runInContext(expr, ctx); }},
  }};
}}

// 1. Count-up stats: IntersectionObserver + rAF count up from 0 and settle at exact fmt() value, with reduced-motion instant fallback
{{
  const app = runApp({{ hash: "#inicio", reducedMotion: false }});
  assert.ok(app.ioInstances.length >= 1);
  const io = app.ioInstances[app.ioInstances.length - 1];
  const targets = app.getEl("home-stats").querySelectorAll("[data-count-target]");
  assert.equal(targets.length, 4);
  io.cb(targets.map(target => ({{ isIntersecting: true, target }})));
  assert.equal(targets[0].textContent, "0");
  app.flushRaf(200);
  const midVal = Number(targets[0].textContent);
  assert.ok(midVal > 0 && midVal < 120, `expected intermediate count-up value, got ${{targets[0].textContent}}`);
  app.flushRaf(600);
  assert.equal(targets[0].textContent, "120");
  assert.equal(targets[1].textContent, "115");
  assert.equal(targets[2].textContent, "12");
  assert.equal(targets[3].textContent, "105");
}}
{{
  const app = runApp({{ hash: "#inicio", reducedMotion: true }});
  const targets = app.getEl("home-stats").querySelectorAll("[data-count-target]");
  assert.equal(targets.length, 4);
  assert.equal(targets[0].textContent, "120");
  assert.equal(targets[3].textContent, "105");
}}
// 3. Achados dropdown filters, pagination (25/page), chips, clear-all, deep links, and search isolation
{{
  const app = runApp({{ url: "/achados" }});
  const curUrl = () => app.sandbox.location.pathname + app.sandbox.location.search + app.sandbox.location.hash;
  const catSel = app.getEl("audit-cat");
  const tipoSel = app.getEl("audit-tipo");
  const anoSel = app.getEl("audit-ano");
  const renderedFindingIds = () =>
    Array.from(
      app.getEl("tbody").innerHTML.matchAll(/<span class="finding-id num"[^>]*>([^<]+)<\\/span>/g),
      m => m[1]
    );
  const allAuditIds = Array.from(app.evalExpr("filteredRows().map(r => r.id)"));
  assert.equal(new Set(allAuditIds).size, 105);
  assert.match(catSel.innerHTML, /remissao_norma_revogada/);
  assert.match(tipoSel.innerHTML, /LO/);
  assert.match(anoSel.innerHTML, /2020/);

  // Initial page 1 (105 rows -> 5 pages at 25/page)
  assert.equal(app.evalExpr("PAGE_SIZE"), 25);
  assert.equal(app.evalExpr("state.page"), 1);
  assert.deepEqual(renderedFindingIds(), allAuditIds.slice(0, 25));
  assert.equal(app.getEl("page-info").textContent, "Página 1 / 5");
  assert.equal(app.getEl("prev-btn").disabled, true);
  assert.equal(app.getEl("next-btn").disabled, false);
  assert.equal(curUrl(), "/achados");

  // Advance to page 2 (105 rows -> 5 pages at 25/page) without changing URL
  app.getEl("next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("state.page"), 2);
  assert.deepEqual(renderedFindingIds(), allAuditIds.slice(25, 50));
  assert.equal(app.getEl("page-info").textContent, "Página 2 / 5");
  assert.equal(app.getEl("prev-btn").disabled, false);
  assert.equal(app.getEl("next-btn").disabled, false);
  assert.equal(curUrl(), "/achados");

  // Previous button returns to page 1 without changing URL
  app.getEl("prev-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("state.page"), 1);
  assert.deepEqual(renderedFindingIds(), allAuditIds.slice(0, 25));
  assert.equal(app.getEl("page-info").textContent, "Página 1 / 5");
  assert.equal(app.getEl("prev-btn").disabled, true);
  assert.equal(app.getEl("next-btn").disabled, false);
  assert.equal(curUrl(), "/achados");

  // Advance to last partial page (page 5 -> 5 rows)
  for (let p = 1; p < 5; p++) app.getEl("next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("state.page"), 5);
  assert.deepEqual(renderedFindingIds(), allAuditIds.slice(100, 105));
  assert.equal(app.getEl("page-info").textContent, "Página 5 / 5");
  assert.equal(app.getEl("prev-btn").disabled, false);
  assert.equal(app.getEl("next-btn").disabled, true);
  assert.equal(curUrl(), "/achados");

  // From page 2, applying a filter with >25 remaining matches (53 LO rows -> 3 pages) resets page to 1
  app.evalExpr("state.page = 2; renderTable();");
  assert.equal(app.evalExpr("state.page"), 2);
  tipoSel.value = "LO";
  tipoSel.dispatchEvent("change", {{ target: tipoSel }});
  assert.equal(app.evalExpr("state.page"), 1);
  assert.deepEqual(renderedFindingIds(), Array.from(app.evalExpr("filteredRows().slice(0, 25).map(r => r.id)")));
  assert.equal(app.getEl("page-info").textContent, "Página 1 / 3");
  assert.equal(app.getEl("prev-btn").disabled, true);
  assert.equal(app.getEl("next-btn").disabled, false);

  // Empty page renders 0 cards, Página 1 / 1, and disables both pager buttons
  app.getEl("q").value = "sem-correspondencia-xyz";
  app.getEl("q").dispatchEvent("input", {{ target: app.getEl("q") }});
  assert.deepEqual(renderedFindingIds(), []);
  assert.match(app.getEl("tbody").innerHTML, /Nenhum achado encontrado/);
  assert.equal(app.getEl("page-info").textContent, "Página 1 / 1");
  assert.equal(app.getEl("prev-btn").disabled, true);
  assert.equal(app.getEl("next-btn").disabled, true);

  // Reset filters and advance to page 2 before testing category filter reset
  app.getEl("clear-all").dispatchEvent("click");
  app.getEl("next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("state.page"), 2);

  // Changing dropdown resets page to 1 and filters rows
  catSel.value = "lacuna_numeracao";
  catSel.dispatchEvent("change", {{ target: catSel }});
  assert.equal(app.evalExpr("state.page"), 1);
  assert.equal(app.evalExpr("state.cat"), "lacuna_numeracao");
  assert.match(app.getEl("active-filters").innerHTML, /lacuna_numeracao|Lacuna/i);

  tipoSel.value = "LO";
  tipoSel.dispatchEvent("change", {{ target: tipoSel }});
  anoSel.value = "2021";
  anoSel.dispatchEvent("change", {{ target: anoSel }});
  assert.equal(app.evalExpr("state.tipo"), "LO");
  assert.equal(app.evalExpr("state.ano"), 2021);

  // Clear all resets dropdowns and search
  app.getEl("q").value = "Detalhe";
  app.getEl("q").dispatchEvent("input", {{ target: app.getEl("q") }});
  app.getEl("clear-all").dispatchEvent("click");
  assert.equal(app.evalExpr("state.cat"), "");
  assert.equal(app.evalExpr("state.tipo"), "");
  assert.equal(app.evalExpr("state.ano"), 0);
  assert.equal(app.evalExpr("state.q"), "");
  assert.equal(catSel.value, "");
  assert.equal(tipoSel.value, "");
  assert.equal(anoSel.value, "0");

  // Legacy #auditoria?... deep-link canonicalization to /achados?... & query parsing
  app.sandbox.location.hash = "#auditoria?categoria=lacuna_numeracao&tipo=LC&ano=2021";
  app.sandbox.window.dispatchEvent("hashchange");
  assert.equal(app.evalExpr("activeView"), "findings");
  assert.equal(app.evalExpr("state.cat"), "lacuna_numeracao");
  assert.equal(app.evalExpr("state.tipo"), "LC");
  assert.equal(app.evalExpr("state.ano"), 2021);
  assert.equal(curUrl(), "/achados?cat=lacuna_numeracao&tipo=LC&ano=2021");

  // Invalid query params canonicalize cleanly to /achados
  app.sandbox.location.hash = "#auditoria?categoria=nao_existe&ano=abc";
  app.sandbox.window.dispatchEvent("hashchange");
  assert.equal(app.evalExpr("activeView"), "findings");
  assert.equal(app.evalExpr("state.cat"), "");
  assert.equal(app.evalExpr("state.ano"), 0);
  assert.equal(curUrl(), "/achados");

  // Law-scoped deep link preserves ?lei= when changing Achados dropdowns and restores on reload
  app.sandbox.navigateRoute("/achados?lei=1001");
  assert.equal(app.evalExpr("state.lei"), 1001);
  catSel.value = "lacuna_numeracao";
  catSel.dispatchEvent("change", {{ target: catSel }});
  tipoSel.value = "LO";
  tipoSel.dispatchEvent("change", {{ target: tipoSel }});
  assert.equal(app.evalExpr("state.lei"), 1001);
  const scopedUrl = curUrl();
  assert.equal(scopedUrl, "/achados?lei=1001&cat=lacuna_numeracao&tipo=LO");

  const reloaded = runApp({{ url: scopedUrl }});
  const reloadedUrl = () => reloaded.sandbox.location.pathname + reloaded.sandbox.location.search + reloaded.sandbox.location.hash;
  assert.equal(reloaded.evalExpr("state.lei"), 1001);
  assert.equal(reloaded.evalExpr("state.cat"), "lacuna_numeracao");
  assert.equal(reloaded.evalExpr("state.tipo"), "LO");

  const leiClearBtn = reloaded.getEl("active-filters").querySelectorAll("button[data-clear]").find(
    b => b.dataset.clear === "lei"
  );
  assert.ok(leiClearBtn);
  leiClearBtn.dispatchEvent("click");
  assert.equal(reloaded.evalExpr("state.lei"), 0);
  assert.equal(reloadedUrl(), "/achados?cat=lacuna_numeracao&tipo=LO");
  reloaded.getEl("clear-all").dispatchEvent("click");
  assert.equal(reloadedUrl(), "/achados");

  // Isolation between Achados #q and Catálogo #law-q
  app.getEl("q").value = "audit-only";
  app.getEl("q").dispatchEvent("input", {{ target: app.getEl("q") }});
  app.getEl("law-q").value = "catalog-only";
  assert.equal(app.evalExpr("state.q"), "audit-only");
  assert.notEqual(app.evalExpr("catState.q"), "audit-only");
}}

// 4. Catálogo skeleton loading, error state, and full-text search race condition + failed shard retry
{{
  const pendingFetches = [];
  const fetchMock = url => new Promise((resolve, reject) => {{
    pendingFetches.push({{ url, resolve, reject }});
  }});
  const app = runApp({{ url: "/catalogo", fetch: fetchMock }});

  // Initial load shows 5-column skeleton and aria-busy="true"
  assert.equal(app.getEl("catalog-results").getAttribute("aria-busy"), "true");
  assert.match(app.getEl("law-tbody").innerHTML, /skeleton-row/);

  // Resolve laws.json
  assert.equal(pendingFetches[0].url, fakeAssets.laws.replace(/^\\./, ""));
  pendingFetches[0].resolve({{
    ok: true,
    json: async () => ([
      {{ id: 1, t: "LO", n: "100", y: 2020, d: "2020-01-10", e: "Alpha", c: "tributos", r: false, a: 1, h: true, u: "https://example.org/1" }},
      {{ id: 2, t: "LC", n: "200", y: 2021, d: "2021-02-10", e: "Beta", c: "obras", r: false, a: 0, h: true, u: "https://example.org/2" }},
    ]),
  }});
  await new Promise(r => setImmediate(r));
  assert.equal(app.getEl("catalog-results").getAttribute("aria-busy"), "false");
  assert.equal(app.getEl("cat-law-meta").textContent, "2 leis");
  assert.match(app.getEl("law-tbody").innerHTML, /Alpha/);

  // Trigger query 1 ("tributo"), fire its debounced timer so shard fetch starts
  const lawQ = app.getEl("law-q");
  lawQ.value = "tributo";
  lawQ.dispatchEvent("input", {{ target: lawQ }});
  const t1 = app.timers.find(t => !t.cleared);
  assert.ok(t1);
  t1.fn();
  assert.equal(pendingFetches.length, 2);
  const slowShard = pendingFetches[1];

  // Clear #law-q to blank before slowShard resolves
  lawQ.value = "";
  lawQ.dispatchEvent("input", {{ target: lawQ }});
  assert.equal(app.evalExpr("catState.ftBusy"), false);

  // Settle slowShard late -> must NOT overwrite ftIds or leave ftBusy true
  slowShard.resolve({{ ok: true, json: async () => ({{ tributo: [1] }}) }});
  await new Promise(r => setImmediate(r));
  assert.equal(app.evalExpr("catState.ftIds"), null);
  assert.equal(app.evalExpr("catState.ftBusy"), false);

  // Failed shard fetch sets ftError ("busca no texto indisponível") and is NOT cached so retry succeeds
  lawQ.value = "zelador";
  lawQ.dispatchEvent("input", {{ target: lawQ }});
  const t2 = app.timers.findLast(t => !t.cleared);
  t2.fn();
  const failShard = pendingFetches[pendingFetches.length - 1];
  failShard.reject(new Error("network"));
  await new Promise(r => setImmediate(r));
  assert.equal(app.evalExpr("catState.ftError"), true);
  assert.match(app.getEl("cat-law-meta").textContent, /busca no texto indisponível/i);

  // Retry same token -> must issue a new fetch rather than using a cached empty shard
  const beforeRetryCount = pendingFetches.length;
  lawQ.value = "zelador";
  lawQ.dispatchEvent("input", {{ target: lawQ }});
  const t3 = app.timers.findLast(t => !t.cleared);
  t3.fn();
  assert.equal(pendingFetches.length, beforeRetryCount + 1);
  pendingFetches[pendingFetches.length - 1].resolve({{ ok: true, json: async () => ({{ zelador: [2] }}) }});
  await new Promise(r => setImmediate(r));
  assert.equal(app.evalExpr("catState.ftError"), false);
  assert.equal(app.evalExpr("catState.ftIds.has(2)"), true);
  assert.equal(app.getEl("cat-law-meta").textContent, "1 / 2 leis");
}}

// 5. Catálogo pagination (25/page): full, partial, empty, disabled states, unchanged hash, and filter reset with >25 matches
{{
  const laws55 = Array.from({{ length: 55 }}, (_, idx) => ({{
    id: idx + 1,
    t: idx < 35 ? "LO" : "LC",
    n: String(100 + idx),
    y: idx < 35 ? 2020 : 2021,
    d: `${{idx < 35 ? 2020 : 2021}}-01-${{String((idx % 28) + 1).padStart(2, "0")}}`,
    e: `Ementa lei ${{idx + 1}}`,
    c: idx < 35 ? "tributos" : "obras",
    r: false,
    f: 0,
    x: 1,
    u: `https://example.org/${{idx + 1}}`,
  }}));
  const fetchMock = async url => {{
    if (url === fakeAssets.laws.replace(/^\\./, "")) return {{ ok: true, json: async () => laws55 }};
    throw new Error(`unexpected fetch: ${{url}}`);
  }};
  const app = runApp({{ url: "/catalogo", fetch: fetchMock }});
  const curUrl = () => app.sandbox.location.pathname + app.sandbox.location.search + app.sandbox.location.hash;
  await new Promise(r => setImmediate(r));

  const renderedLawIds = () =>
    Array.from(
      app.getEl("law-tbody").innerHTML.matchAll(/<tr class="law-row" data-open-id="(\\d+)">/g),
      m => Number(m[1])
    );
  const rangeIds = (start, end) => Array.from({{ length: end - start + 1 }}, (_, i) => start + i);
  assert.equal(app.evalExpr("catState.pageSize"), undefined);

  // Page 1 of 3 (25 rows: IDs 1..25)
  assert.equal(app.evalExpr("catState.page"), 1);
  assert.deepEqual(renderedLawIds(), rangeIds(1, 25));
  assert.equal(app.getEl("law-page-info").textContent, "Página 1 / 3");
  assert.equal(app.getEl("law-prev-btn").disabled, true);
  assert.equal(app.getEl("law-next-btn").disabled, false);
  assert.equal(curUrl(), "/catalogo");

  // Page 2 of 3 (25 rows: IDs 26..50), URL unchanged
  app.getEl("law-next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("catState.page"), 2);
  assert.deepEqual(renderedLawIds(), rangeIds(26, 50));
  assert.equal(app.getEl("law-page-info").textContent, "Página 2 / 3");
  assert.equal(app.getEl("law-prev-btn").disabled, false);
  assert.equal(app.getEl("law-next-btn").disabled, false);
  assert.equal(curUrl(), "/catalogo");

  // Page 3 of 3 (last partial page -> 5 rows: IDs 51..55), URL unchanged
  app.getEl("law-next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("catState.page"), 3);
  assert.deepEqual(renderedLawIds(), rangeIds(51, 55));
  assert.equal(app.getEl("law-page-info").textContent, "Página 3 / 3");
  assert.equal(app.getEl("law-prev-btn").disabled, false);
  assert.equal(app.getEl("law-next-btn").disabled, true);
  assert.equal(curUrl(), "/catalogo");

  // Previous button returns to page 2 (IDs 26..50) without changing URL
  app.getEl("law-prev-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("catState.page"), 2);
  assert.deepEqual(renderedLawIds(), rangeIds(26, 50));
  assert.equal(app.getEl("law-page-info").textContent, "Página 2 / 3");
  assert.equal(app.getEl("law-prev-btn").disabled, false);
  assert.equal(app.getEl("law-next-btn").disabled, false);
  assert.equal(curUrl(), "/catalogo");

  // Filter from page 2 with >25 remaining matches (35 LO laws -> 2 pages) resets to page 1
  const lawTipo = app.getEl("law-tipo");
  lawTipo.value = "LO";
  lawTipo.dispatchEvent("change", {{ target: lawTipo }});
  assert.equal(app.evalExpr("catState.page"), 1);
  assert.deepEqual(renderedLawIds(), rangeIds(1, 25));
  assert.equal(app.getEl("law-page-info").textContent, "Página 1 / 2");
  assert.equal(app.getEl("law-prev-btn").disabled, true);
  assert.equal(app.getEl("law-next-btn").disabled, false);
  assert.equal(curUrl(), "/catalogo");

  // Empty page renders 0 rows, Página 1 / 1, and disables both buttons
  const lawStatus = app.getEl("law-status");
  lawStatus.value = "revogada";
  lawStatus.dispatchEvent("change", {{ target: lawStatus }});
  assert.equal(app.evalExpr("catState.page"), 1);
  assert.deepEqual(renderedLawIds(), []);
  assert.match(app.getEl("law-tbody").innerHTML, /Nenhuma lei encontrada/);
  assert.equal(app.getEl("law-page-info").textContent, "Página 1 / 1");
  assert.equal(app.getEl("law-prev-btn").disabled, true);
  assert.equal(app.getEl("law-next-btn").disabled, true);
}}
""",
                encoding="utf-8",
            )
            res = subprocess.run([node, str(harness)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_catalog_sort_options_headers_select_pagination_and_hash(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            (data_dir / "txt").mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            catalog = [
                {
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-02-10;100",
                    "source_id": 101,
                    "tipo_sigla": "LO",
                    "numero": "100",
                    "ano": 2020,
                    "data": "2020-02-10",
                    "ementa": "Lei de teste.",
                    "url_norma": "https://example.org/norma/101",
                    "url_pdf": None,
                },
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )
            (data_dir / "txt" / "101.txt").write_text(
                "Art. 1º Texto da lei.", encoding="utf-8"
            )
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 1,
                        "normas_com_texto": 1,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": 0,
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)
            html = site["html"]

            # Markup & accessibility checks
            self.assertIn('<label for="law-sort">Ordenar por</label>', html)
            self.assertIn('<select id="law-sort">', html)
            for opt_val in (
                "",
                "achados:desc",
                "achados:asc",
                "data:desc",
                "data:asc",
                "norma:asc",
                "norma:desc",
            ):
                self.assertIn(f'<option value="{opt_val}">', html)
            html_norm = _normalize_html_ws(html)
            for key, label in (
                ("norma", "Norma"),
                ("data", "Data"),
                ("achados", "Achados"),
            ):
                self.assertRegex(
                    html_norm,
                    rf'<th scope="col"[^>]*id="cat-th-{key}" aria-sort="none">\s*'
                    rf'<button class="sort-btn" id="cat-sort-{key}" type="button" data-sort-key="{key}">\s*'
                    rf"<span>{label}</span>\s*"
                    rf'<span class="sort-ind" aria-hidden="true"></span>\s*'
                    rf"</button>\s*</th>",
                )
            self.assertIn('<th scope="col">Ementa</th>', html)
            self.assertIn('<th scope="col">Situação</th>', html)
            self.assertNotIn("↗", html)
            self.assertNotIn("→", html)

            harness = root / "test_catalog_sort.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import vm from "node:vm";

const dataSrc = {json.dumps(site["data_js"])};
const scriptSrc = {json.dumps(site["app_js"])};
const assetUrls = {json.dumps(site["asset_urls"])};
const assetUrlsRaw = {json.dumps(site["asset_urls_raw"])};

// 12 rows covering all comparator tie-breakers (multi-page >25 behavior is tested in block 1b).
const fixtureLaws = [
  {{ id: 20, t: "LO",  n: "10",  y: 2021, d: "2021-06-15", e: "LO 10/2021",   c: "tributos", r: false, f: 3, x: 1, u: "https://ex/20" }},
  {{ id: 10, t: "LO",  n: "10",  y: 2021, d: "2021-06-15", e: "LO 10/2021 b", c: "tributos", r: false, f: 3, x: 1, u: "https://ex/10" }},
  {{ id: 15, t: "LO",  n: "10",  y: 2020, d: "2020-03-10", e: "LO 10/2020",   c: "obras",    r: false, f: 0, x: 1, u: "https://ex/15" }},
  {{ id: 5,  t: "LO",  n: "2",   y: 2022, d: "2022-05-01", e: "LO 2/2022",    c: "obras",    r: true,  f: 1, x: 1, u: "https://ex/5"  }},
  {{ id: 30, t: "LC",  n: "15",  y: 2022, d: "",           e: "LC sem data",  c: "tributos", r: false, f: 2, x: 1, u: "https://ex/30" }},
  {{ id: 8,  t: "LC",  n: "3",   y: 2019, d: "2019",       e: "LC data ano",  c: "tributos", r: false, f: 0, x: 1, u: "https://ex/8"  }},
  {{ id: 4,  t: "ELO", n: "1",   y: 2023, d: "2023-01-02", e: "ELO 1/2023",   c: "saude",    r: false, f: 4, x: 1, u: "https://ex/4"  }},
  {{ id: 18, t: "LOM", n: "S/N", y: 1990, d: "1990-04-05", e: "LOM 1990",     c: "saude",    r: false, f: 5, x: 1, u: "https://ex/18" }},
  {{ id: 22, t: "LO",  n: "2-A", y: 2022, d: "2022-05-01", e: "LO 2-A/2022",  c: "tributos", r: false, f: 0, x: 1, u: "https://ex/22" }},
  {{ id: 25, t: "LC",  n: "100", y: 2024, d: null,         e: "LC null data", c: "obras",    r: false, f: 1, x: 1, u: "https://ex/25" }},
  {{ id: 11, t: "LO",  n: "50",  y: 2025, d: "2025-12-01", e: "Mais recente", c: "tributos", r: false, f: 2, x: 1, u: "https://ex/11" }},
  {{ id: 12, t: "LO",  n: "51",  y: 2024, d: "2024-08-20", e: "Mais achados", c: "tributos", r: false, f: 9, x: 1, u: "https://ex/12" }},
];
const originalOrder = fixtureLaws.map(l => l.id);

function runApp(opts = {{}}) {{
  const elements = new Map();
  const winListeners = new Map();
  const docListeners = new Map();
  const timers = [];
  let viewEnterCount = 0;

  function makeEl(id) {{
    const listeners = new Map();
    const classes = new Set();
    const attrs = new Map();
    const el = {{
      id,
      style: {{ display: "" }},
      hidden: false,
      value: "",
      textContent: "",
      innerHTML: "",
      offsetWidth: 100,
      open: false,
      disabled: false,
      placeholder: "",
      parentElement: {{ clientWidth: 640, clientHeight: 240 }},
      classList: {{
        add(name) {{ classes.add(name); }},
        remove(name) {{ classes.delete(name); }},
        toggle(name, force) {{
          if (id === "view-catalog" && name === "view-enter" && force) viewEnterCount++;
          if (force === undefined) {{
            if (classes.has(name)) classes.delete(name);
            else classes.add(name);
          }} else if (force) {{
            classes.add(name);
          }} else {{
            classes.delete(name);
          }}
        }},
        contains(name) {{ return classes.has(name); }},
      }},
      addEventListener(type, fn) {{
        if (!listeners.has(type)) listeners.set(type, []);
        listeners.get(type).push(fn);
      }},
      dispatchEvent(type, ev = {{}}) {{
        if (!ev.target) ev.target = el;
        if (!ev.currentTarget) ev.currentTarget = el;
        for (const fn of listeners.get(type) || []) fn(ev);
      }},
      querySelectorAll() {{ return []; }},
      querySelector() {{ return null; }},
      contains(node) {{ return node === el; }},
      setAttribute(k, v) {{ attrs.set(k, String(v)); }},
      getAttribute(k) {{ return attrs.get(k) ?? null; }},
      removeAttribute(k) {{ attrs.delete(k); }},
      getBoundingClientRect() {{ return {{ width: 640, height: 240, left: 0, top: 0 }}; }},
      blur() {{}},
      focus() {{}},
      showModal() {{ el.open = true; }},
      close() {{ el.open = false; }},
    }};
    return el;
  }}

  function getEl(id) {{
    if (!elements.has(id)) elements.set(id, makeEl(id));
    return elements.get(id);
  }}

  getEl("site-assets").textContent = assetUrlsRaw;
  const locationObj = {{ pathname: "/catalogo", search: "", hash: "" }};
  function setLoc(url) {{
    const s = String(url || "/");
    const hIdx = s.indexOf("#");
    const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
    locationObj.hash = hIdx === -1 ? "" : s.slice(hIdx);
    const qIdx = beforeHash.indexOf("?");
    locationObj.pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
    locationObj.search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
  }}
  if (opts.url) setLoc(opts.url);
  else if (opts.hash) locationObj.hash = opts.hash;

  const sandbox = {{
    console,
    URLSearchParams,
    performance: {{ now: () => 1000 }},
    setTimeout(fn, ms) {{
      const entry = {{ id: timers.length + 1, fn, ms, cleared: false }};
      timers.push(entry);
      return entry.id;
    }},
    clearTimeout(id) {{
      const entry = timers.find(t => t.id === id);
      if (entry) entry.cleared = true;
    }},
    requestAnimationFrame(fn) {{ return 1; }},
    cancelAnimationFrame() {{}},
    location: locationObj,
    history: {{
      replaceState(_s, _t, url) {{ setLoc(url); }},
      pushState(_s, _t, url) {{ setLoc(url); }},
    }},
    document: {{
      activeElement: null,
      documentElement: makeEl("html"),
      getElementById: getEl,
      addEventListener(type, fn) {{
        if (!docListeners.has(type)) docListeners.set(type, []);
        docListeners.get(type).push(fn);
      }},
    }},
    window: {{
      matchMedia() {{ return {{ matches: false }}; }},
      addEventListener(type, fn) {{
        if (!winListeners.has(type)) winListeners.set(type, []);
        winListeners.get(type).push(fn);
      }},
    }},
    fetch: opts.fetch,
  }};

  const ctx = vm.createContext(sandbox);
  vm.runInContext(dataSrc, ctx);
  vm.runInContext(scriptSrc, ctx);

  function firePopState() {{
    for (const fn of winListeners.get("popstate") || []) fn();
  }}
  function curUrl() {{
    return (locationObj.pathname || "/") + (locationObj.search || "") + (locationObj.hash || "");
  }}
  function renderedIds() {{
    return Array.from(
      getEl("law-tbody").innerHTML.matchAll(/<tr class="law-row" data-open-id="(\\d+)">/g),
      m => Number(m[1])
    );
  }}
  function allSortedIds() {{
    const p1 = renderedIds();
    if (!getEl("law-next-btn").disabled) {{
      getEl("law-next-btn").dispatchEvent("click");
      const p2 = renderedIds();
      getEl("law-prev-btn").dispatchEvent("click");
      return [...p1, ...p2];
    }}
    return p1;
  }}

  return {{
    sandbox,
    getEl,
    timers,
    setLoc,
    curUrl,
    firePopState,
    renderedIds,
    allSortedIds,
    getViewEnterCount: () => viewEnterCount,
    evalExpr: expr => vm.runInContext(expr, ctx),
  }};
}}

// 1. Default order, header clicks, select sync, pagination reset, comparators, tie-breakers, and no re-fetch
{{
  let lawsFetchCount = 0;
  const app = runApp({{
    url: "/catalogo",
    fetch: async url => {{
      if (url === assetUrls.laws.replace(/^\\./, "")) {{
        lawsFetchCount++;
        return {{ ok: true, json: async () => structuredClone(fixtureLaws) }};
      }}
      throw new Error(`unexpected fetch: ${{url}}`);
    }},
  }});
  await new Promise(r => setImmediate(r));

  assert.equal(lawsFetchCount, 1);
  assert.equal(app.getViewEnterCount(), 1);
  assert.deepEqual(app.allSortedIds(), originalOrder);
  assert.equal(app.getEl("law-sort").value, "");
  assert.equal(app.getEl("cat-th-norma").getAttribute("aria-sort"), "none");
  assert.equal(app.getEl("cat-th-data").getAttribute("aria-sort"), "none");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "none");

  // Clicking Achados header sorts globally, no re-fetch, no view-enter replay
  app.getEl("cat-sort-achados").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=achados&dir=desc");
  assert.equal(app.evalExpr("catState.page"), 1);
  assert.equal(lawsFetchCount, 1);
  assert.equal(app.getViewEnterCount(), 1);
  assert.equal(app.getEl("law-sort").value, "achados:desc");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "descending");
  assert.equal(app.getEl("cat-th-data").getAttribute("aria-sort"), "none");
  assert.equal(app.getEl("cat-th-norma").getAttribute("aria-sort"), "none");
  // Achados desc: 9(12), 5(18), 4(4), 3(10,20), 2(11,30), 1(5,25), 0(8,15,22)
  assert.deepEqual(app.allSortedIds(), [12, 18, 4, 10, 20, 11, 30, 5, 25, 8, 15, 22]);

  // Clicking active Achados header toggles to ascending (ties STILL id ascending!)
  app.getEl("cat-sort-achados").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=achados&dir=asc");
  assert.equal(app.getEl("law-sort").value, "achados:asc");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "ascending");
  assert.deepEqual(app.allSortedIds(), [8, 15, 22, 5, 25, 11, 30, 10, 20, 4, 18, 12]);

  // Clicking Data defaults to desc; missing/non-ISO dates (8, 25, 30) placed LAST in id-asc order
  app.getEl("cat-sort-data").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=data&dir=desc");
  assert.equal(app.getEl("law-sort").value, "data:desc");
  assert.equal(app.getEl("cat-th-data").getAttribute("aria-sort"), "descending");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "none");
  // Dated desc: 2025-12-01(11), 2024-08-20(12), 2023-01-02(4), 2022-05-01(5,22), 2021-06-15(10,20), 2020-03-10(15), 1990-04-05(18); Missing: 8,25,30
  assert.deepEqual(app.allSortedIds(), [11, 12, 4, 5, 22, 10, 20, 15, 18, 8, 25, 30]);

  // Clicking Data again toggles to asc; missing/non-ISO dates STILL LAST in id-asc order
  app.getEl("cat-sort-data").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=data&dir=asc");
  assert.equal(app.getEl("law-sort").value, "data:asc");
  assert.equal(app.getEl("cat-th-data").getAttribute("aria-sort"), "ascending");
  assert.deepEqual(app.allSortedIds(), [18, 15, 10, 20, 5, 22, 4, 12, 11, 8, 25, 30]);

  // Clicking Norma defaults to asc: ELO < LC < LO < LOM, numeric n (2 < 10), year (2020 < 2021), tie id asc
  app.getEl("cat-sort-norma").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=norma&dir=asc");
  assert.equal(app.getEl("law-sort").value, "norma:asc");
  assert.equal(app.getEl("cat-th-norma").getAttribute("aria-sort"), "ascending");
  // ELO 1/2023(4); LC 3/2019(8), 15/2022(30), 100/2024(25); LO 2/2022(5,22), 10/2020(15), 10/2021(10,20), 50/2025(11), 51/2024(12); LOM 0/1990(18)
  assert.deepEqual(app.allSortedIds(), [4, 8, 30, 25, 5, 22, 15, 10, 20, 11, 12, 18]);

  // Clicking Norma again toggles to desc; ties (5,22) and (10,20) remain id asc!
  app.getEl("cat-sort-norma").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=norma&dir=desc");
  assert.equal(app.getEl("law-sort").value, "norma:desc");
  assert.equal(app.getEl("cat-th-norma").getAttribute("aria-sort"), "descending");
  assert.deepEqual(app.allSortedIds(), [18, 12, 11, 10, 20, 15, 5, 22, 25, 30, 8, 4]);

  // Select control sets explicit direction and clears back to source order
  const sortSel = app.getEl("law-sort");
  sortSel.value = "data:desc";
  sortSel.dispatchEvent("change", {{ target: sortSel }});
  assert.equal(app.curUrl(), "/catalogo?sort=data&dir=desc");
  assert.equal(app.getEl("cat-th-data").getAttribute("aria-sort"), "descending");
  assert.equal(app.renderedIds()[0], 11);

  sortSel.value = "";
  sortSel.dispatchEvent("change", {{ target: sortSel }});
  assert.equal(app.curUrl(), "/catalogo");
  assert.equal(app.getEl("cat-th-data").getAttribute("aria-sort"), "none");
  assert.deepEqual(app.allSortedIds(), originalOrder);

  // Underlying catState.laws array was never mutated
  assert.deepEqual(app.evalExpr("catState.laws.map(l => l.id)"), originalOrder);
}}

// 1b. Multi-page (>25 rows): sorting from page 2 resets to page 1 globally, and re-clicking active Catálogo tab preserves page 2
{{
  const fillerLaws = Array.from({{ length: 15 }}, (_, i) => ({{
    id: 100 + i,
    t: "LO",
    n: String(200 + i),
    y: 2018,
    d: "2018-01-01",
    e: `Filler ${{i}}`,
    c: "obras",
    r: false,
    f: 0,
    x: 1,
    u: `https://ex/${{100 + i}}`,
  }}));
  // 27 rows: highest achados (id 12, f=9) and newest date (id 11) sit on page 2
  const laws27 = [...fillerLaws, ...fixtureLaws];
  let lawsFetchCount = 0;
  const app = runApp({{
    url: "/catalogo",
    fetch: async url => {{
      if (url === assetUrls.laws.replace(/^\\./, "")) {{
        lawsFetchCount++;
        return {{ ok: true, json: async () => structuredClone(laws27) }};
      }}
      throw new Error(`unexpected fetch: ${{url}}`);
    }},
  }});
  await new Promise(r => setImmediate(r));

  app.getEl("law-next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("catState.page"), 2);
  assert.deepEqual(app.renderedIds(), [11, 12]);
  app.getEl("cat-sort-achados").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=achados&dir=desc");
  assert.equal(app.evalExpr("catState.page"), 1);
  assert.equal(app.renderedIds()[0], 12);
  assert.equal(lawsFetchCount, 1);
  assert.equal(app.getViewEnterCount(), 1);

  // Re-clicking active Catálogo tab on page 2 preserves URL, sort controls, page, and rows
  app.getEl("law-next-btn").dispatchEvent("click");
  assert.equal(app.evalExpr("catState.page"), 2);
  const page2Ids = app.renderedIds();
  assert.equal(page2Ids.length, 2);
  app.getEl("tab-catalog").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?sort=achados&dir=desc");
  assert.equal(app.evalExpr("catState.page"), 2);
  assert.equal(app.getEl("law-sort").value, "achados:desc");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "descending");
  assert.deepEqual(app.renderedIds(), page2Ids);
  assert.equal(app.getViewEnterCount(), 1);
}}

// 2. Pre-fetch URL sync, Back/Forward, bad key/dir handling, and unrelated param preservation
{{
  let resolveLaws;
  const app = runApp({{
    url: "/catalogo?foo=bar&sort=achados&dir=desc",
    fetch: url => {{
      if (url === assetUrls.laws.replace(/^\\./, "")) {{
        return new Promise(r => {{ resolveLaws = r; }});
      }}
      throw new Error(`unexpected fetch: ${{url}}`);
    }},
  }});

  // Before laws.json resolves, select and aria-sort are already synced
  assert.equal(app.getEl("law-sort").value, "achados:desc");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "descending");
  assert.equal(app.getEl("cat-th-norma").getAttribute("aria-sort"), "none");

  resolveLaws({{ ok: true, json: async () => structuredClone(fixtureLaws) }});
  await new Promise(r => setImmediate(r));
  assert.equal(app.renderedIds()[0], 12);

  // Changing sort preserves unrelated params (foo=bar)
  app.getEl("cat-sort-norma").dispatchEvent("click");
  assert.equal(app.curUrl(), "/catalogo?foo=bar&sort=norma&dir=asc");
  assert.equal(app.renderedIds()[0], 4);

  // Clearing sort removes only sort & dir, keeping foo=bar
  const sortSel = app.getEl("law-sort");
  sortSel.value = "";
  sortSel.dispatchEvent("change", {{ target: sortSel }});
  assert.equal(app.curUrl(), "/catalogo?foo=bar");
  assert.deepEqual(app.allSortedIds(), originalOrder);

  // Invalid sort key falls back to source order; valid key with missing/bad dir uses default
  app.setLoc("/catalogo?sort=bogus&dir=asc");
  app.firePopState();
  assert.equal(app.evalExpr("catState.sort"), "");
  assert.equal(app.getEl("law-sort").value, "");
  assert.deepEqual(app.allSortedIds(), originalOrder);

  app.setLoc("/catalogo?sort=data");
  app.firePopState();
  assert.equal(app.evalExpr("catState.sort"), "data");
  assert.equal(app.evalExpr("catState.dir"), "desc");
  assert.equal(app.getEl("law-sort").value, "data:desc");
  assert.equal(app.renderedIds()[0], 11);

  app.setLoc("/catalogo?sort=norma&dir=invalid");
  app.firePopState();
  assert.equal(app.evalExpr("catState.sort"), "norma");
  assert.equal(app.evalExpr("catState.dir"), "asc");
  assert.equal(app.getEl("law-sort").value, "norma:asc");
  assert.equal(app.renderedIds()[0], 4);
}}

// 3. Sorting with active filters and pending full-text search
{{
  let resolveShard;
  let lawsFetchCount = 0;
  const app = runApp({{
    url: "/catalogo",
    fetch: url => {{
      if (url === assetUrls.laws.replace(/^\\./, "")) {{
        lawsFetchCount++;
        return Promise.resolve({{ ok: true, json: async () => structuredClone(fixtureLaws) }});
      }}
      if (url.startsWith("/search/")) {{
        return new Promise(r => {{ resolveShard = r; }});
      }}
      throw new Error(`unexpected fetch: ${{url}}`);
    }},
  }});
  await new Promise(r => setImmediate(r));

  // Filter to LO only and start full-text search
  const tipoSel = app.getEl("law-tipo");
  tipoSel.value = "LO";
  tipoSel.dispatchEvent("change", {{ target: tipoSel }});
  const lawQ = app.getEl("law-q");
  lawQ.value = "tributo";
  lawQ.dispatchEvent("input", {{ target: lawQ }});
  app.timers[app.timers.length - 1].fn();
  assert.equal(app.evalExpr("catState.ftBusy"), true);

  // Change sort while full-text shard is in flight -> no new laws.json fetch
  app.getEl("cat-sort-achados").dispatchEvent("click");
  assert.equal(lawsFetchCount, 1);
  assert.equal(app.evalExpr("catState.ftBusy"), true);

  // Resolve full-text shard with LO IDs 15 (f=0), 5 (f=1), 12 (f=9) and LC ID 30 (filtered out by tipo=LO)
  resolveShard({{ ok: true, json: async () => ({{ tributo: [15, 5, 12, 30] }}) }});
  await new Promise(r => setImmediate(r));
  assert.equal(app.evalExpr("catState.ftBusy"), false);
  // Only LO matches rendered, in active achados:desc order: 12 (f=9), 5 (f=1), 15 (f=0)
  assert.deepEqual(app.renderedIds(), [12, 5, 15]);
}}

// 4. Failed initial laws.json load retries when re-clicking active Catálogo tab and preserves active sort
{{
  let attempt = 0;
  const app = runApp({{
    url: "/catalogo?sort=achados&dir=desc",
    fetch: async url => {{
      if (url === assetUrls.laws.replace(/^\\./, "")) {{
        attempt++;
        if (attempt === 1) throw new Error("network down");
        return {{ ok: true, json: async () => structuredClone(fixtureLaws) }};
      }}
      throw new Error(`unexpected fetch: ${{url}}`);
    }},
  }});
  await new Promise(r => setImmediate(r));

  assert.equal(attempt, 1);
  assert.equal(app.evalExpr("catState.laws"), null);
  assert.equal(app.evalExpr("catState.loading"), false);
  assert.match(app.getEl("law-tbody").innerHTML, /Não foi possível carregar laws\\.json/);

  // Re-click active Catálogo tab -> retries fetch and renders sorted rows
  app.getEl("tab-catalog").dispatchEvent("click");
  await new Promise(r => setImmediate(r));
  assert.equal(attempt, 2);
  assert.equal(app.curUrl(), "/catalogo?sort=achados&dir=desc");
  assert.equal(app.getEl("law-sort").value, "achados:desc");
  assert.equal(app.getEl("cat-th-achados").getAttribute("aria-sort"), "descending");
  assert.equal(app.renderedIds()[0], 12);
}}
""",
                encoding="utf-8",
            )
            res = subprocess.run([node, str(harness)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_catalog_colgroup_widths_fit_sortable_headers(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            (data_dir / "txt").mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            (data_dir / "catalog.json").write_text("[]", encoding="utf-8")
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 0,
                        "normas_com_texto": 0,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": 0,
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)
            html = site["html"]

            self.assertRegex(
                site["styles_css"], r"\.table-scroll\s*\{\s*overflow-x:\s*auto;\s*\}"
            )
            self.assertIn("min-width: 760px;", site["styles_css"])
            self.assertIn("table-layout: fixed;", site["styles_css"])

            colgroup_match = re.search(
                r'<div class="table-scroll" id="catalog-results"[^>]*>\s*<table>\s*<colgroup>(.*?)</colgroup>',
                _normalize_html_ws(html),
                re.S,
            )
            self.assertIsNotNone(colgroup_match)
            cols = re.findall(
                r"<col(?:\s+style=\"width:\s*(\d+)px\")?\s*/>", colgroup_match.group(1)
            )
            self.assertEqual(len(cols), 7)
            norma_w, data_w, ementa_w, situacao_w, qualidade_w, ia_w, achados_w = cols
            self.assertEqual(ementa_w, "")
            self.assertGreaterEqual(int(norma_w), 104)
            self.assertGreaterEqual(int(data_w), 96)
            self.assertGreaterEqual(int(situacao_w), 100)
            self.assertGreaterEqual(int(qualidade_w), 150)
            self.assertGreaterEqual(int(ia_w), 120)
            self.assertGreaterEqual(int(achados_w), 112)

    def test_link_arrows_removed_and_catalog_norma_link_styling(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data" / "mcr"
            (data_dir / "txt").mkdir(parents=True)
            res_dir = root / "resultados"
            res_dir.mkdir(parents=True)
            docs_dir = root / "docs"

            catalog = [
                {
                    "source_id": 101,
                    "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                    "tipo_sigla": "LO",
                    "numero": "100",
                    "ano": 2020,
                    "data": "2020-01-10",
                    "ementa": "Dispõe sobre tributos municipais.",
                    "assunto": "tributos",
                    "url_norma": "https://example.org/norma/101",
                    "url_pdf": "https://example.org/norma/101.pdf",
                }
            ]
            (data_dir / "catalog.json").write_text(
                json.dumps(catalog), encoding="utf-8"
            )
            (data_dir / "txt" / "101.txt").write_text(
                "Art. 1º Texto da Lei 100/2020.", encoding="utf-8"
            )
            achados = [
                {
                    "id": "MCR-00001",
                    "categoria": "remissao_norma_revogada",
                    "grau": "certo",
                    "urn_origem": catalog[0]["urn"],
                    "norma_origem": "LO 100/2020",
                    "url_origem": "https://example.org/norma/101",
                    "norma_alvo": "LO 10/2010",
                    "url_alvo": "https://example.org/norma/10",
                    "detalhe": "Cita norma revogada",
                    "trecho": "Art. 1º Aplica-se a Lei 10/2010.",
                    "teorema": "thm_1",
                }
            ]
            resumo = {
                "normas_no_catalogo": 1,
                "normas_com_texto": 1,
                "normas_revogadas_detectadas": 1,
                "total_achados": 1,
                "revogadas": {},
            }
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")
            (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)
            site = _load_generated_site(out_html)
            html = site["html"]

            # Exact anchor labels without ↗ and consistent rel="noopener noreferrer"
            html_norm = _normalize_html_ws(html)
            self.assertIn(
                '<a href="https://sapl.marechalcandidorondon.pr.leg.br/" target="_blank" rel="noopener noreferrer">'
                '<abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr></a>',
                html_norm,
            )
            self.assertIn(
                '<a href="https://lean-lang.org/" target="_blank" rel="noopener noreferrer"><i>Lean 4</i></a>',
                html_norm,
            )
            self.assertRegex(
                html_norm,
                r'<a href="[^"]+" target="_blank" rel="noopener noreferrer">\s*Ver provas em Lean 4\.36\s*</a>',
            )
            foot_match = re.search(
                r'<footer class="site-foot">(.*?)</footer>', html, re.S
            )
            self.assertIsNotNone(foot_match)
            foot_html = _normalize_html_ws(foot_match.group(1))
            self.assertRegex(
                foot_html,
                r'<a href="https://sapl\.marechalcandidorondon\.pr\.leg\.br/" target="_blank" rel="noopener noreferrer">\s*'
                r'<abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr> da Câmara Municipal\s*</a>',
            )
            self.assertRegex(
                foot_html,
                r'<a href="[^"]+" target="_blank" rel="noopener noreferrer">\s*GitHub\s*</a>',
            )
            self.assertIn(
                '<span>Por <a href="https://caarlos0.dev" target="_blank" rel="noopener noreferrer">Carlos Becker</a></span>',
                foot_html,
            )
            self.assertRegex(
                html_norm,
                r'<a class="badge-btn" id="modal-sapl" href="#" target="_blank" rel="noopener noreferrer" '
                r'aria-label="Abrir norma no SAPL \(Sistema de Apoio ao Processo Legislativo\)" '
                r'title="Sistema de Apoio ao Processo Legislativo">\s*SAPL\s*</a>',
            )
            self.assertRegex(
                html_norm,
                r'<a class="badge-btn" id="modal-pdf" href="#" target="_blank" rel="noopener noreferrer" '
                r'aria-label="Abrir documento oficial em PDF" title="Documento oficial em PDF">\s*PDF\s*</a>',
            )
            self.assertNotIn('rel="noopener"', html)
            self.assertNotIn("↗", html)
            self.assertNotIn("→", html)

            # Scoped CSS removes link underline/hover color for Catálogo NORMA anchor while preserving :focus-visible
            css = site["styles_css"]
            self.assertRegex(
                css,
                r":focus-visible\s*\{[^}]*outline:\s*2px solid var\(--accent\);",
            )
            global_hover_idx = css.index("a:hover {")
            catalog_rule_match = re.search(
                r"a\.catalog-law-link,\s*a\.catalog-law-link:hover\s*\{([^}]*)\}",
                css,
                re.S,
            )
            self.assertIsNotNone(catalog_rule_match)
            self.assertGreater(catalog_rule_match.start(), global_hover_idx)
            catalog_rule_body = catalog_rule_match.group(1)
            self.assertIn("color: inherit;", catalog_rule_body)
            self.assertIn("text-decoration: none;", catalog_rule_body)
            self.assertIn("transition: none;", catalog_rule_body)

            laws_json = (docs_dir / "laws.json").read_text(encoding="utf-8")
            txt_2020_json = (docs_dir / "txt" / "2020.json").read_text(encoding="utf-8")

            harness = root / "test_links_and_catalog_click.mjs"
            harness.write_text(
                f"""
import assert from "node:assert/strict";
import vm from "node:vm";

const elements = new Map();
function makeEl(id) {{
  const listeners = new Map();
  const classes = new Set();
  const attrs = new Map();
  const el = {{
    id,
    style: {{ display: "" }},
    value: "",
    textContent: "",
    innerHTML: "",
    open: false,
    disabled: false,
    placeholder: "",
    parentElement: {{ clientWidth: 600 }},
    children: [],
    dataset: {{}},
    appendChild(child) {{ el.children.push(child); return child; }},
    classList: {{
      toggle(name, force) {{
        if (force) classes.add(name);
        else classes.delete(name);
      }},
      contains(name) {{ return classes.has(name); }},
    }},
    addEventListener(type, fn) {{
      if (!listeners.has(type)) listeners.set(type, []);
      listeners.get(type).push(fn);
    }},
    dispatchEvent(type, ev = {{}}) {{
      for (const fn of listeners.get(type) || []) fn(ev);
    }},
    contains() {{ return true; }},
    querySelectorAll() {{ return []; }},
    setAttribute(k, v) {{ attrs.set(k, v); }},
    getAttribute(k) {{ return attrs.get(k) || null; }},
    removeAttribute(k) {{ attrs.delete(k); }},
    getBoundingClientRect() {{ return {{ width: 600 }}; }},
    blur() {{}},
    focus() {{}},
    showModal() {{ el.open = true; }},
    close() {{
      if (!el.open) return;
      el.open = false;
      el.dispatchEvent("close");
    }},
  }};
  return el;
}}

function getEl(id) {{
  if (!elements.has(id)) elements.set(id, makeEl(id));
  return elements.get(id);
}}

getEl("site-assets").textContent = {json.dumps(site["asset_urls_raw"])};

const locationObj = {{ pathname: "/achados", search: "", hash: "" }};
const sandbox = {{
  console,
  URLSearchParams,
  setTimeout,
  clearTimeout,
  location: locationObj,
  history: {{
    replaceState(_s, _t, url) {{
      const s = String(url || "/");
      const qIdx = s.indexOf("?");
      locationObj.pathname = (qIdx === -1 ? s : s.slice(0, qIdx)) || "/";
      locationObj.search = qIdx === -1 ? "" : s.slice(qIdx);
      locationObj.hash = "";
    }},
  }},
  document: {{
    activeElement: null,
    getElementById: getEl,
    createElement: tag => makeEl(tag),
    addEventListener() {{}},
  }},
  window: {{
    addEventListener() {{}},
    getSelection() {{ return ""; }},
  }},
  fetch: async (url) => {{
    if (url === {json.dumps(site["asset_urls"]["laws"].removeprefix("."))}) {{
      return {{ ok: true, json: async () => JSON.parse({json.dumps(laws_json)}) }};
    }}
    if (url === {json.dumps(site["asset_urls"]["txt"]["2020"].removeprefix("."))}) {{
      return {{ ok: true, json: async () => JSON.parse({json.dumps(txt_2020_json)}) }};
    }}
    return {{ ok: false, status: 404, json: async () => ({{}}) }};
  }},
}};

const ctx = vm.createContext(sandbox);
vm.runInContext({json.dumps(site["data_js"])}, ctx);
vm.runInContext({json.dumps(site["app_js"])}, ctx);

// 1. Audit table row has no → and uses a modal path link in the Norma cell for cataloged origin
const auditHtml = getEl("tbody").innerHTML;
assert.doesNotMatch(auditHtml, /→/);
assert.match(
  auditHtml,
  /<tr class="finding-row"[^>]*data-open-id="101" data-finding-id="MCR-00001" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/101">[\\s\\S]*?<a class="finding-row-link finding-norm num" href="\\/achados\\?norma=101&amp;achado=MCR-00001" data-open-id="101" data-finding-id="MCR-00001" data-sapl-url="https:\\/\\/example\\.org\\/norma\\/101" title="LO 100\\/2020" aria-label="LO 100\\/2020 \\(MCR-00001\\)">LO 100\\/2020<\\/a>/
);

// 2. Catálogo renders NORMA anchor with catalog-law-link class
vm.runInContext("setView('catalog')", ctx);
await vm.runInContext("loadCatalog()", ctx);
await new Promise(r => setImmediate(r));
const catalogHtml = getEl("law-tbody").innerHTML;
assert.match(
  catalogHtml,
  /<a class="catalog-law-link" href="https:\\/\\/example\\.org\\/norma\\/101" data-open-id="101">LO 100\\/2020<\\/a>/
);

// 3. Delegated click on NORMA anchor and on a non-interactive cell both open the same modal
const lawTbody = getEl("law-tbody");
const modal = getEl("law-modal");

const normaLink = {{
  dataset: {{ openId: "101" }},
  textContent: "LO 100/2020",
  getAttribute(name) {{ return name === "href" ? "https://example.org/norma/101" : null; }},
  closest(sel) {{ return sel === "a[data-open-id]" || sel === "a, button" ? normaLink : null; }},
}};
const rowEl = {{
  dataset: {{ openId: "101" }},
  querySelector(sel) {{ return sel === "a[data-open-id]" ? normaLink : null; }},
}};
const nonInteractiveCell = {{
  closest(sel) {{
    if (sel === "tr[data-open-id]") return rowEl;
    return null;
  }},
}};

let anchorPrevented = false;
lawTbody.dispatchEvent("click", {{
  button: 0,
  defaultPrevented: false,
  metaKey: false,
  ctrlKey: false,
  shiftKey: false,
  altKey: false,
  currentTarget: lawTbody,
  target: normaLink,
  preventDefault() {{ anchorPrevented = true; }},
}});
await new Promise(r => setImmediate(r));
assert.equal(anchorPrevented, true);
assert.equal(modal.open, true);
const titleFromAnchor = getEl("modal-title").textContent;
assert.equal(titleFromAnchor, "LO 100/2020 · 2020-01-10");

modal.close();
assert.equal(modal.open, false);
getEl("modal-title").textContent = "";

lawTbody.dispatchEvent("click", {{
  button: 0,
  defaultPrevented: false,
  metaKey: false,
  ctrlKey: false,
  shiftKey: false,
  altKey: false,
  currentTarget: lawTbody,
  target: nonInteractiveCell,
  preventDefault() {{}},
}});
await new Promise(r => setImmediate(r));
assert.equal(modal.open, true);
assert.equal(getEl("modal-title").textContent, titleFromAnchor);
""",
                encoding="utf-8",
            )
            res = subprocess.run([node, str(harness)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_home_method_copy_qualifies_optional_source_evidence_for_legacy_findings(
        self,
    ):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            results_dir = root / "resultados"
            results_dir.mkdir(parents=True, exist_ok=True)
            out = root / "docs" / "index.html"
            legacy_finding = {
                "id": "MCR-00001",
                "categoria": "salto_numeracao_artigo",
                "grau": "certo",
                "urn_origem": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2020-01-10;100",
                "norma_origem": "LO 100/2020",
                "norma_origem_id": 1001,
                "url_origem": "https://example.org/1001",
                "detalhe": "Salto de Art. 1 para Art. 3",
                "trecho": "Art. 1º texto.",
                "teorema": "thm_1",
            }
            (results_dir / "achados.json").write_text(
                json.dumps([legacy_finding]),
                encoding="utf-8",
            )
            (results_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 1,
                        "normas_com_texto": 1,
                        "normas_revogadas_detectadas": 0,
                        "total_achados": 1,
                        "normas_por_ano": {"2020": 1},
                        "revogadas": {},
                    }
                ),
                encoding="utf-8",
            )
            generate_site(results_dir, out, data_dir=root / "missing-data")
            html = out.read_text(encoding="utf-8")
            home_start = html.index('id="view-home"')
            home_end = html.index('id="view-audit"')
            home_html = _normalize_html_ws(html[home_start:home_end])
            self.assertIn("decide +kernel", home_html)
            self.assertIn("Quando disponíveis no artefato", home_html)
            self.assertNotIn("com trecho e hash da fonte.", home_html)


if __name__ == "__main__":
    unittest.main()
