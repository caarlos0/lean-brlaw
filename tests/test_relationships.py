"""Unit and integration tests for provenance-first norm relationship tracking."""

from __future__ import annotations

import json
import shutil
import subprocess
import tempfile
import unittest
import urllib.error
from pathlib import Path
from unittest import mock

from scripts.analyze import analyze_corpus, write_results
from scripts.city_config import load_city
from scripts.gen_site import generate_site
from scripts.parse_norma import parse_norma_text
from scripts.relationships import (
    RELATIONSHIPS_SCHEMA_VERSION,
    build_relationships,
    classify_sapl_tipo_vinculo,
    write_relationships,
)
from scripts.sources.sapl import (
    RELACIONADAS_SCHEMA_VERSION,
    NormaMeta,
    SaplConfig,
    fetch_normas_relacionadas,
    fetch_tipos_vinculo,
    load_relacionadas_cache_data,
    save_catalog,
    save_relacionadas_cache,
)
from tests._fixtures import _load_generated_site

REPO_ROOT = Path(__file__).resolve().parent.parent


def _mk_meta(
    sid: int,
    tipo_sigla: str,
    numero: str,
    ano: int,
    data: str | None = None,
) -> NormaMeta:
    date_iso = data or f"{ano}-06-15"
    tipo_id = 2 if tipo_sigla == "LC" else 1
    tipo_desc = "Lei Complementar" if tipo_sigla == "LC" else "Lei Ordinária"
    urn_kind = "lei.complementar" if tipo_sigla == "LC" else "lei"
    return NormaMeta(
        urn=f"urn:lex:br;parana;marechal.candido.rondon:municipal:{urn_kind}:{date_iso};{numero}",
        source_id=sid,
        tipo_id=tipo_id,
        tipo_sigla=tipo_sigla,
        tipo_descricao=tipo_desc,
        numero=numero,
        ano=ano,
        data=date_iso,
        data_publicacao=date_iso,
        ementa=f"{tipo_desc} nº {numero}/{ano}",
        url_norma=f"https://sapl.example.org/norma/{sid}",
        url_pdf=f"https://sapl.example.org/media/{sid}.pdf",
    )


class TestSaplRelacionadasCache(unittest.TestCase):
    def test_fetch_tipos_vinculo_and_normas_relacionadas_paginated(self) -> None:
        cfg = SaplConfig(
            base_url="https://sapl.example.org",
            estado="parana",
            municipio="marechal.candido.rondon",
            delay_seconds=0.0,
        )
        responses = {
            "https://sapl.example.org/api/norma/tipovinculonormajuridica/?format=json&page_size=100": {
                "results": [
                    {
                        "id": 1,
                        "sigla": "A",
                        "descricao_ativa": "Altera o(a)",
                        "descricao_passiva": "Alterado(a) pelo(a)",
                        "revoga_integralmente": False,
                    },
                    {
                        "id": 2,
                        "sigla": "R",
                        "descricao_ativa": "Revoga integralmente o(a)",
                        "descricao_passiva": "Revogado(a) integralmente pelo(a)",
                        "revoga_integralmente": True,
                    },
                ],
                "pagination": {"links": {"next": None}},
            },
            "https://sapl.example.org/api/norma/normarelacionada/?format=json&page_size=100": {
                "results": [
                    {
                        "id": 10,
                        "norma_principal": 8905,
                        "norma_relacionada": 1973,
                        "tipo_vinculo": 1,
                        "resumo": "Acrescenta parágrafo",
                    }
                ],
                "pagination": {
                    "links": {
                        "next": "https://sapl.example.org/api/norma/normarelacionada/?page=2"
                    }
                },
            },
            "https://sapl.example.org/api/norma/normarelacionada/?page=2": {
                "results": [
                    {
                        "id": 11,
                        "norma_principal": 8901,
                        "norma_relacionada": 1715,
                        "tipo_vinculo": 2,
                        "resumo": None,
                    }
                ],
                "pagination": {"links": {"next": None}},
            },
        }

        def fake_get_json(url: str, **_kwargs):
            return responses[url]

        with mock.patch("scripts.sources.sapl._get_json", side_effect=fake_get_json):
            errs: list[dict[str, str]] = []
            tipos = fetch_tipos_vinculo(cfg, errors_out=errs)
            self.assertEqual(errs, [])
            self.assertEqual(len(tipos), 2)

            bundle = fetch_normas_relacionadas(cfg)
            self.assertEqual(bundle["schema_version"], RELACIONADAS_SCHEMA_VERSION)
            self.assertTrue(bundle["completo"])
            self.assertEqual(bundle["errors"], [])
            self.assertEqual(len(bundle["tipos_vinculo"]), 2)
            self.assertEqual(len(bundle["normas_relacionadas"]), 2)
            self.assertEqual(bundle["normas_relacionadas"][0]["norma_principal"], 8905)
            self.assertEqual(
                bundle["normas_relacionadas"][0]["norma_relacionada"], 1973
            )

        with tempfile.TemporaryDirectory() as tmp:
            cache_path = Path(tmp) / "relacionadas.json"
            save_relacionadas_cache(bundle, cache_path)
            loaded = load_relacionadas_cache_data(cache_path)
            self.assertIsNotNone(loaded)
            assert loaded is not None
            self.assertEqual(
                loaded["normas_relacionadas"], bundle["normas_relacionadas"]
            )

    def test_fetch_normas_relacionadas_marks_incomplete_on_error(self) -> None:
        cfg = SaplConfig(
            base_url="https://sapl.example.org",
            estado="parana",
            municipio="marechal.candido.rondon",
            delay_seconds=0.0,
        )
        with mock.patch(
            "scripts.sources.sapl._get_json",
            side_effect=urllib.error.URLError("boom"),
        ):
            bundle = fetch_normas_relacionadas(cfg)
        self.assertFalse(bundle["completo"])
        self.assertTrue(bundle["errors"])

    def test_load_relacionadas_cache_defensive_on_missing_or_corrupt(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            self.assertIsNone(load_relacionadas_cache_data(root / "missing.json"))
            bad_json = root / "bad.json"
            bad_json.write_text("{not valid json", encoding="utf-8")
            self.assertIsNone(load_relacionadas_cache_data(bad_json))
            wrong_ver = root / "wrong_ver.json"
            wrong_ver.write_text(json.dumps({"schema_version": 99}), encoding="utf-8")
            self.assertIsNone(load_relacionadas_cache_data(wrong_ver))


class TestExplicitTextRelationshipExtraction(unittest.TestCase):
    def test_ordinal_paragraph_and_ocr_article_heading(self) -> None:
        text = (
            "LEI Nº 4.907, DE 16 DE DEZEMBRO DE 2016.\n"
            "EMENTA: ALTERA A LEI Nº 4.879/2016.\n"
            "O Prefeito sanciona a seguinte LEI:\n"
            "Ar. 1º - Fica acrescentado Parágrafo Sexto no art. 4. da Lei Municipal 4.879/2016.\n"
            "Art. 3º - Revogam-se as disposições em contrário.\n"
        )
        parsed = parse_norma_text(text)
        self.assertEqual(len(parsed.relacoes_texto), 1)
        rel = parsed.relacoes_texto[0]
        self.assertEqual(rel.acao, "acrescenta")
        self.assertEqual(rel.escopo, "dispositivo")
        self.assertEqual(
            (rel.target_tipo, rel.target_numero, rel.target_ano), ("LO", "4879", 2016)
        )
        self.assertEqual(rel.dispositivo, "art.4:par.6")
        self.assertEqual(len(parsed.clausulas_genericas_relacao), 1)

    def test_mixed_generic_revocation_clause_and_header_skip(self) -> None:
        text = (
            "LEI COMPLEMENTAR Nº 14, DE 30 DE DEZEMBRO DE 1997.\n"
            "(Revogada pela Lei Complementar nº 26/2002)\n"
            "O Prefeito sanciona a seguinte LEI COMPLEMENTAR:\n"
            "Art. 11 - Esta Lei entra em vigor na data de sua publicação, revogadas as disposições em contrário, "
            "especialmente a Lei nº 2965, de 18 de abril de 1995; a Lei nº 3008, de 10 de novembro de 1995; "
            "e o artigo 3º da Lei Complementar nº 04, de 08 de julho de 1996.\n"
        )
        parsed = parse_norma_text(text)
        self.assertEqual(len(parsed.clausulas_genericas_relacao), 1)
        got = {
            (
                r.acao,
                r.escopo,
                r.target_tipo,
                r.target_numero,
                r.target_ano,
                r.dispositivo,
                r.from_mixed_generic_clause,
            )
            for r in parsed.relacoes_texto
        }
        self.assertIn(("revoga_integral", "norma", "LO", "2965", 1995, "", True), got)
        self.assertIn(("revoga_integral", "norma", "LO", "3008", 1995, "", True), got)
        self.assertIn(
            ("revoga_parcial", "dispositivo", "LC", "4", 1996, "art.3", True), got
        )
        # Header editorial note must never become an operative relationship
        self.assertFalse(
            any(
                r.target_numero == "26" and r.target_ano == 2002
                for r in parsed.relacoes_texto
            )
        )

    def test_negative_controls_never_fabricate_relationships(self) -> None:
        text = (
            "LEI Nº 6.000, DE 10 DE MAIO DE 2024.\n"
            "EMENTA: Revoga a Lei nº 100/2000.\n"
            "O Prefeito sanciona a seguinte LEI:\n"
            "Art. 1º Ficam mantidos os critérios instituídos pela Lei nº 101/2001 e conforme a Lei nº 102/2002.\n"
            "Art. 2º Esta Lei não revoga a Lei nº 103/2003, nem altera a Lei Federal nº 8.666/1993.\n"
            'Art. 3º O anexo reproduz o texto: "Fica revogada a Lei nº 104/2004."\n'
            "Art. 4º Fica revogado o dispositivo não numerado da Lei nº 105/2005.\n"
            "Art. 5º Revogam-se as disposições em contrário.\n"
        )
        parsed = parse_norma_text(text)
        targets = {
            (r.target_numero, r.target_ano, r.acao, r.escopo)
            for r in parsed.relacoes_texto
        }
        # Ementa, passive refs, negated refs, federal law, and quoted repeal must all be skipped
        for blocked in ("100", "101", "102", "103", "8666", "104"):
            self.assertFalse(
                any(t[0] == blocked for t in targets),
                f"Unexpected relationship extracted for blocked citation {blocked}: {targets}",
            )
        # Unparsed device cue must NEVER fall back to whole-norm repeal
        self.assertIn(("105", 2005, "revoga_parcial", "dispositivo"), targets)
        self.assertNotIn(("105", 2005, "revoga_integral", "norma"), targets)
        self.assertEqual(len(parsed.clausulas_genericas_relacao), 1)

    def test_real_mcr_control_texts_when_cached(self) -> None:
        txt_dir = REPO_ROOT / "data" / "mcr" / "txt"
        if not (txt_dir / "8905.txt").is_file():
            self.skipTest("MCR cached texts not present")

        # LO 4907/2016 -> acrescenta dispositivo art.4.par.6 on LO 4879/2016
        p4907 = parse_norma_text((txt_dir / "8905.txt").read_text(encoding="utf-8"))
        self.assertTrue(
            any(
                r.acao == "acrescenta"
                and r.escopo == "dispositivo"
                and r.target_tipo == "LO"
                and r.target_numero == "4879"
                and r.target_ano == 2016
                and r.dispositivo == "art.4:par.6"
                for r in p4907.relacoes_texto
            ),
            p4907.relacoes_texto,
        )
        self.assertFalse(any(r.acao == "revoga_integral" for r in p4907.relacoes_texto))

        # LO 4903/2016 -> revoga_integral LO 4663/2014 + altera LO 4638/2014
        p4903 = parse_norma_text((txt_dir / "8901.txt").read_text(encoding="utf-8"))
        self.assertTrue(
            any(
                r.acao == "revoga_integral"
                and r.escopo == "norma"
                and r.target_numero == "4663"
                and r.target_ano == 2014
                for r in p4903.relacoes_texto
            ),
            p4903.relacoes_texto,
        )
        self.assertTrue(
            any(
                r.acao == "altera"
                and r.escopo == "norma"
                and r.target_numero == "4638"
                and r.target_ano == 2014
                for r in p4903.relacoes_texto
            ),
            p4903.relacoes_texto,
        )

        # LO 5492/2024 -> generic revocation clause only, zero edges
        p5492 = parse_norma_text((txt_dir / "11113.txt").read_text(encoding="utf-8"))
        self.assertEqual(p5492.relacoes_texto, [])
        self.assertEqual(len(p5492.clausulas_genericas_relacao), 1)

        # LC 14/1997 -> mixed Art. 11 targets (2 whole-norm + 1 device) and no header LC 26/2002
        plc14 = parse_norma_text((txt_dir / "14496.txt").read_text(encoding="utf-8"))
        mixed = {
            (
                r.acao,
                r.escopo,
                r.target_tipo,
                r.target_numero,
                r.target_ano,
                r.dispositivo,
            )
            for r in plc14.relacoes_texto
            if r.from_mixed_generic_clause
        }
        self.assertIn(("revoga_integral", "norma", "LO", "2965", 1995, ""), mixed)
        self.assertIn(("revoga_integral", "norma", "LO", "3008", 1995, ""), mixed)
        self.assertIn(
            ("revoga_parcial", "dispositivo", "LC", "4", 1996, "art.3"), mixed
        )
        self.assertFalse(
            any(
                r.target_numero == "26" and r.target_ano == 2002
                for r in plc14.relacoes_texto
            )
        )

        # LO 5364/2022 -> acrescenta dispositivo art.9 on LO 4609/2013
        p5364 = parse_norma_text((txt_dir / "10718.txt").read_text(encoding="utf-8"))
        self.assertTrue(
            any(
                r.acao == "acrescenta"
                and r.escopo == "dispositivo"
                and r.target_numero == "4609"
                and r.target_ano == 2013
                and r.dispositivo == "art.9"
                for r in p5364.relacoes_texto
            ),
            p5364.relacoes_texto,
        )


class TestBuildRelationshipsAndProvenance(unittest.TestCase):
    def test_provenance_separation_directionality_and_determinism(self) -> None:
        city = load_city("mcr")
        assert city.sapl is not None
        m_4879 = _mk_meta(1973, "LO", "4879", 2016, "2016-09-29")
        m_4907 = _mk_meta(8905, "LO", "4907", 2016, "2016-12-16")
        m_4663 = _mk_meta(1715, "LO", "4663", 2014, "2014-05-08")
        m_4903 = _mk_meta(8901, "LO", "4903", 2016, "2016-12-08")

        parsed = {
            m_4879.urn: parse_norma_text("Art. 1º Norma original."),
            m_4907.urn: parse_norma_text(
                "Art. 1º Fica acrescentado Parágrafo Sexto no art. 4. da Lei Municipal 4.879/2016.\n"
                "Art. 2º Revogam-se as disposições em contrário."
            ),
            m_4663.urn: parse_norma_text("Art. 1º Norma revogada."),
            m_4903.urn: parse_norma_text("Art. 1º Fica revogada a Lei nº 4.663/2014."),
        }
        sapl_snapshot = {
            "schema_version": RELACIONADAS_SCHEMA_VERSION,
            "base_url": city.sapl.base_url,
            "capturado_em": "2026-04-01T00:00:00+00:00",
            "completo": True,
            "tipos_vinculo": [
                {
                    "id": 1,
                    "sigla": "A",
                    "descricao_ativa": "Altera o(a)",
                    "descricao_passiva": "Alterado(a) pelo(a)",
                    "revoga_integralmente": False,
                },
                {
                    "id": 2,
                    "sigla": "R",
                    "descricao_ativa": "Revoga integralmente o(a)",
                    "descricao_passiva": "Revogado(a) integralmente pelo(a)",
                    "revoga_integralmente": True,
                },
            ],
            "normas_relacionadas": [
                {
                    "id": 501,
                    "norma_principal": 8905,
                    "norma_relacionada": 1973,
                    "tipo_vinculo": 1,
                    "resumo": None,
                },
                {
                    "id": 502,
                    "norma_principal": 8901,
                    "norma_relacionada": 1715,
                    "tipo_vinculo": 2,
                    "resumo": None,
                },
            ],
            "errors": [],
        }

        report_a = build_relationships(
            [m_4879, m_4907, m_4663, m_4903],
            parsed,
            city=city,
            relacionadas=sapl_snapshot,
        )
        report_b = build_relationships(
            [m_4903, m_4663, m_4907, m_4879],
            parsed,
            city=city,
            relacionadas=sapl_snapshot,
        )
        self.assertEqual(report_a, report_b)
        self.assertEqual(report_a["schema_version"], RELATIONSHIPS_SCHEMA_VERSION)
        self.assertEqual(
            report_a["sources"]["sapl_normarelacionada"]["fetched_at"],
            "2026-04-01T00:00:00+00:00",
        )
        self.assertEqual(
            report_a["sources"]["sapl_normarelacionada"]["status"], "loaded"
        )
        self.assertEqual(report_a["summary"]["by_source"]["explicit_text"], 2)
        self.assertEqual(report_a["summary"]["by_source"]["sapl_normarelacionada"], 2)
        self.assertEqual(report_a["summary"]["total_relationships"], 4)
        self.assertEqual(report_a["summary"]["generic_revocations"], 1)
        self.assertEqual(report_a["summary"]["candidate_conflicts"], 0)

        # Verify SAPL directionality: principal (8905) is source, relacionada (1973) is target
        sapl_4907 = [
            r
            for r in report_a["relationships"]
            if r["provenance"] == "sapl_normarelacionada" and r["source_id"] == 8905
        ]
        self.assertEqual(len(sapl_4907), 1)
        self.assertEqual(sapl_4907[0]["target_id"], 1973)
        self.assertEqual(sapl_4907[0]["kind"], "altera")

        # Verify existing analyze_corpus results and resumo.revogadas are completely unaffected
        achados, resumo = analyze_corpus(
            [m_4879, m_4907, m_4663, m_4903], parsed, city=city
        )
        self.assertIn(str(m_4663.source_id), resumo["revogadas"])
        self.assertNotIn(str(m_4879.source_id), resumo["revogadas"])
        self.assertTrue(isinstance(achados, list))

    def test_snapshot_status_guards_and_ambiguous_key(self) -> None:
        mcr = load_city("mcr")
        nsr = load_city("nsr")  # prefeitura_html (no SAPL)
        m1 = _mk_meta(10, "LO", "100", 2020)
        m2_a = _mk_meta(20, "LO", "200", 2019, "2019-01-10")
        m2_b = _mk_meta(21, "LO", "200", 2019, "2019-02-10")
        parsed = {
            m1.urn: parse_norma_text("Art. 1º Fica revogada a Lei nº 200/2019."),
        }

        rep_nsr = build_relationships([m1, m2_a, m2_b], parsed, city=nsr)
        self.assertEqual(
            rep_nsr["sources"]["sapl_normarelacionada"]["status"], "not_supported"
        )
        # Ambiguous catalog key must stay unresolved instead of guessing
        self.assertEqual(len(rep_nsr["relationships"]), 1)
        self.assertFalse(rep_nsr["relationships"][0]["target_resolved"])
        self.assertIsNone(rep_nsr["relationships"][0]["target_urn"])
        self.assertEqual(
            rep_nsr["relationships"][0]["evidence"].get("resolution_note"),
            "ambiguous_catalog_key",
        )

        # Mismatched base_url must not load SAPL rows
        rep_mismatch = build_relationships(
            [m1],
            parsed,
            city=mcr,
            relacionadas={
                "schema_version": 1,
                "base_url": "https://other-city.sapl.example.org",
                "completo": True,
                "tipos_vinculo": [],
                "normas_relacionadas": [],
            },
        )
        self.assertEqual(
            rep_mismatch["sources"]["sapl_normarelacionada"]["status"],
            "source_mismatch",
        )

        # Incomplete snapshot must not claim loaded
        assert mcr.sapl is not None
        rep_incomplete = build_relationships(
            [m1],
            parsed,
            city=mcr,
            relacionadas={
                "schema_version": 1,
                "base_url": mcr.sapl.base_url,
                "completo": False,
                "tipos_vinculo": [],
                "normas_relacionadas": [],
            },
        )
        self.assertEqual(
            rep_incomplete["sources"]["sapl_normarelacionada"]["status"],
            "incomplete",
        )

    def test_classify_sapl_tipo_vinculo(self) -> None:
        self.assertEqual(
            classify_sapl_tipo_vinculo(
                {"revoga_integralmente": True, "descricao_ativa": "X"}
            ),
            "revoga_integral",
        )
        self.assertEqual(
            classify_sapl_tipo_vinculo(
                {
                    "revoga_integralmente": False,
                    "descricao_ativa": "Revoga parcialmente o(a)",
                }
            ),
            "revoga_parcial",
        )
        self.assertEqual(
            classify_sapl_tipo_vinculo(
                {"revoga_integralmente": False, "descricao_ativa": "Altera o(a)"}
            ),
            "altera",
        )
        self.assertEqual(
            classify_sapl_tipo_vinculo(
                {"revoga_integralmente": False, "descricao_ativa": "Regulamenta o(a)"}
            ),
            "regulamenta",
        )
        self.assertEqual(
            classify_sapl_tipo_vinculo(
                {"revoga_integralmente": False, "descricao_ativa": "Compila o(a)"}
            ),
            "outro",
        )

    def test_advisor_regression_parser_and_resolution_edge_cases(self) -> None:
        mcr = load_city("mcr")

        # 1a. Toledo LO 2222/2016: plural list must reject prose gap before first number
        tol_text = (
            "Art. 95. Revogam-se as leis municipais que contrariem o disposto neste "
            "Plano, em especial os dispositivos da Lei nº 1.821/1999.\n"
        )
        tol_parsed = parse_norma_text(tol_text)
        self.assertEqual(
            [
                (r.acao, r.escopo, r.target_numero, r.target_ano)
                for r in tol_parsed.relacoes_texto
            ],
            [("revoga_parcial", "dispositivo", "1821", 1999)],
        )

        # 1b. Mercedes LC 51/2019: relative "que regulamenta" + federal plural laws rejected
        mer_text = (
            "Art. 5º Observar o Decreto Federal nº 5.296/04, que regulamenta as leis "
            "federais de acessibilidade nº 10.048 e nº 10.098/00.\n"
        )
        mer_parsed = parse_norma_text(mer_text)
        self.assertEqual(mer_parsed.relacoes_texto, [])

        # 2. Guaíra LC 3/2008: year period breaks sentence and editorial attribution is ignored
        gua_text = (
            "Art. 10. Texto alterado pela lei municipal 1774 de 24/05/2012. "
            "Inclusão feita pelo Art. 30. - Lei Complementar nº 4, de 17 de dezembro de 2015.\n"
        )
        gua_parsed = parse_norma_text(gua_text)
        self.assertEqual(gua_parsed.relacoes_texto, [])

        # 3. NSR LO 1865/2017: "nº." does not split sentence and both targets are extracted
        nsr_text = (
            "Art. 1º Fica revogada integralmente a Lei nº. 1.851, de 13 de outubro de 2016 "
            "e a Lei nº. 1.852, de 09 de novembro de 2016.\n"
        )
        nsr_parsed = parse_norma_text(nsr_text)
        self.assertEqual(
            [
                (r.acao, r.escopo, r.target_numero, r.target_ano, r.target_data)
                for r in nsr_parsed.relacoes_texto
            ],
            [
                ("revoga_integral", "norma", "1851", 2016, "2016-10-13"),
                ("revoga_integral", "norma", "1852", 2016, "2016-11-09"),
            ],
        )

        # 4. MCR LC 14/1997: cited date mismatch keeps target unresolved
        m_src = _mk_meta(14, "LC", "14", 1997, "1997-12-30")
        m_lo3008 = _mk_meta(3008, "LO", "3008", 1995, "1995-08-31")
        m_lo3008.data_publicacao = None
        m_lo2965 = _mk_meta(2965, "LO", "2965", 1995, "1995-04-18")
        m_lo2965.data_publicacao = None
        lc14_text = (
            "Art. 2º Revogam-se as disposições em contrário, em especial a Lei nº 2.965, "
            "de 18 de abril de 1995, e a Lei nº 3.008, de 10 de novembro de 1995.\n"
            "Art. 3º Revogam-se as disposições em contrário.\n"
        )
        p_src = parse_norma_text(lc14_text)
        rep = build_relationships(
            [m_src, m_lo3008, m_lo2965], {m_src.urn: p_src}, city=mcr
        )
        rels_by_label = {r["target_label"]: r for r in rep["relationships"]}
        self.assertTrue(rels_by_label["LO 2965/1995"]["target_resolved"])
        self.assertEqual(rels_by_label["LO 2965/1995"]["target_urn"], m_lo2965.urn)
        self.assertFalse(rels_by_label["LO 3008/1995"]["target_resolved"])
        self.assertIsNone(rels_by_label["LO 3008/1995"]["target_urn"])
        self.assertIsNone(rels_by_label["LO 3008/1995"]["target_id"])
        self.assertEqual(
            rels_by_label["LO 3008/1995"]["evidence"]["cited_date"], "1995-11-10"
        )
        self.assertEqual(
            rels_by_label["LO 3008/1995"]["evidence"]["resolution_note"],
            "date_mismatch",
        )

        # 5. Per-clause has_explicit_named_targets: Art. 2º True, Art. 3º False
        self.assertEqual(len(rep["generic_revocations"]), 2)
        self.assertTrue(rep["generic_revocations"][0]["has_explicit_named_targets"])
        self.assertFalse(rep["generic_revocations"][1]["has_explicit_named_targets"])

    def test_sapl_cache_does_not_promote_string_booleans_or_missing_completo(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            cache_path = Path(tmp) / "relacionadas.json"
            cache_path.write_text(
                json.dumps(
                    {
                        "schema_version": 1,
                        "base_url": "https://sapl.example.gov.br",
                        "tipos_vinculo": [
                            {
                                "id": 1,
                                "sigla": "R",
                                "descricao_ativa": "Altera o(a)",
                                "descricao_passiva": "Alterado(a) pelo(a)",
                                "revoga_integralmente": "false",
                                "devolve_vigencia": "false",
                            }
                        ],
                        "normas_relacionadas": [],
                    }
                ),
                encoding="utf-8",
            )
            loaded = load_relacionadas_cache_data(cache_path)
            self.assertIsNotNone(loaded)
            assert loaded is not None
            self.assertFalse(loaded["completo"])
            self.assertFalse(loaded["tipos_vinculo"][0]["revoga_integralmente"])
            self.assertFalse(loaded["tipos_vinculo"][0]["devolve_vigencia"])


class TestRelationshipsSiteAndModal(unittest.TestCase):
    def test_site_emits_and_cleans_relationships_asset_and_modal_renders(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            data_dir = root / "data"
            txt_dir = data_dir / "txt"
            txt_dir.mkdir(parents=True)
            res_dir = root / "resultados"
            docs_dir = root / "docs"

            m1 = _mk_meta(101, "LO", "4907", 2016, "2016-12-16")
            m2 = _mk_meta(102, "LO", "4879", 2016, "2016-09-29")
            m3 = _mk_meta(103, "LO", "5492", 2024, "2024-06-05")
            save_catalog([m1, m2, m3], data_dir / "catalog.json")
            (txt_dir / "101.txt").write_text(
                "Art. 1º Fica revogada a Lei nº 4.879/2016.\n", encoding="utf-8"
            )
            (txt_dir / "102.txt").write_text("Art. 1º Norma alvo.\n", encoding="utf-8")
            # Intentionally omit 103.txt so law 103 has law.x == false

            write_results(
                [], {"total_normas": 3, "total_achados": 0, "revogadas": {}}, res_dir
            )
            report = {
                "schema_version": 1,
                "city": "mcr",
                "sources": {
                    "explicit_text": {"status": "evaluated"},
                    "sapl_normarelacionada": {"status": "loaded"},
                },
                "summary": {},
                "relationships": [
                    {
                        "id": "rel_1",
                        "source_urn": m1.urn,
                        "source_label": "LO 4907/2016",
                        "source_id": 101,
                        "target_urn": m2.urn,
                        "target_label": "LO 4879/2016",
                        "target_id": 102,
                        "target_resolved": True,
                        "kind": "revoga_integral",
                        "scope": "norma",
                        "dispositivo": "",
                        "provenance": "explicit_text",
                        "evidence": {"trecho": "Fica revogada a Lei nº 4.879/2016."},
                    },
                    {
                        "id": "rel_2",
                        "source_urn": m1.urn,
                        "source_label": "LO 4907/2016",
                        "source_id": 101,
                        "target_urn": m2.urn,
                        "target_label": "LO 4879/2016",
                        "target_id": 102,
                        "target_resolved": True,
                        "kind": "revoga_integral",
                        "scope": "norma",
                        "dispositivo": "",
                        "provenance": "sapl_normarelacionada",
                        "evidence": {
                            "sapl_descricao_ativa": "Revoga integralmente o(a)",
                            "sapl_descricao_passiva": "Revogado(a) integralmente pelo(a)",
                        },
                    },
                ],
                "generic_revocations": [
                    {
                        "id": "gen_1",
                        "source_urn": m3.urn,
                        "source_label": "LO 5492/2024",
                        "source_id": 103,
                        "clause": "Revogam-se as disposições em contrário.",
                        "span": None,
                        "provenance": "explicit_text",
                        "has_explicit_named_targets": False,
                        "candidates": [],
                    },
                    {
                        "id": "gen_3",
                        "source_urn": m3.urn,
                        "source_label": "LO 5492/2024",
                        "source_id": 103,
                        "clause": "Revogam-se as disposições em contrário, em especial a Lei nº 1/2000.",
                        "span": None,
                        "provenance": "explicit_text",
                        "has_explicit_named_targets": True,
                        "candidates": [],
                    },
                    {
                        "id": "gen_2",
                        "source_urn": m1.urn,
                        "source_label": "LO 4907/2016",
                        "source_id": 101,
                        "clause": "Revogam-se as disposições em contrário.",
                        "span": None,
                        "provenance": "explicit_text",
                        "has_explicit_named_targets": False,
                        "candidates": [
                            {
                                "target_urn": m2.urn,
                                "target_label": "LO 4879/2016",
                                "target_id": 102,
                                "status": "candidate_conflict_unverified",
                                "provenance": "candidate_conflict",
                                "reason": "Sobreposição temática não verificada",
                            }
                        ],
                    },
                ],
            }
            write_relationships(report, res_dir)

            generate_site(res_dir, docs_dir / "index.html", data_dir=data_dir)
            site = _load_generated_site(docs_dir / "index.html")
            self.assertIn("relationships", site["asset_urls"])
            rel_asset_path = docs_dir / "assets" / "relationships.json"
            self.assertTrue(rel_asset_path.is_file())

            # laws.json must keep its existing schema (r strictly from resumo.revogadas)
            laws_data = json.loads((docs_dir / "laws.json").read_text(encoding="utf-8"))
            self.assertTrue(all(not item.get("r") for item in laws_data))

            # Run Node VM check against real generated app.js + data.js + relationships.json
            harness = root / "modal_rel_test.js"
            harness.write_text(
                f"""
const fs = require("fs");
const vm = require("vm");
const assert = require("assert");

const html = fs.readFileSync({json.dumps(str(docs_dir / "index.html"))}, "utf8");
const dataSrc = fs.readFileSync({json.dumps(str(docs_dir / "assets" / "data.js"))}, "utf8");
const appSrc = fs.readFileSync({json.dumps(str(docs_dir / "assets" / "app.js"))}, "utf8");
const lawsData = JSON.parse(fs.readFileSync({json.dumps(str(docs_dir / "laws.json"))}, "utf8"));
const relData = JSON.parse(fs.readFileSync({json.dumps(str(rel_asset_path))}, "utf8"));
const txt2016 = JSON.parse(fs.readFileSync({json.dumps(str(docs_dir / "txt" / "2016.json"))}, "utf8"));

const siteAssetsMatch = html.match(/<script id="site-assets" type="application\\/json">([^<]+)<\\/script>/);
assert.ok(siteAssetsMatch, "missing site-assets manifest");

const elements = new Map();
function makeEl(id, tag = "DIV") {{
  const attrs = new Map();
  const classes = new Set();
  const listeners = new Map();
  const el = {{
    id,
    tagName: tag,
    hidden: false,
    open: false,
    innerHTML: "",
    textContent: "",
    value: "",
    className: "",
    style: {{}},
    dataset: {{}},
    children: [],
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
    appendChild: (c) => {{ el.children.push(c); return c; }},
    querySelector: () => null,
    querySelectorAll: () => [],
    focus: () => {{}},
    showModal: () => {{ el.open = true; }},
    close: () => {{ el.open = false; }},
  }};
  return el;
}}
function getEl(id, tag = "DIV") {{
  if (!elements.has(id)) elements.set(id, makeEl(id, tag));
  return elements.get(id);
}}

getEl("site-assets", "SCRIPT").textContent = siteAssetsMatch[1];
for (const id of [
  "law-tema", "law-tipo", "law-ano", "law-status", "law-qualidade", "law-sort",
  "audit-cat", "audit-sev", "audit-tipo", "audit-ano",
]) getEl(id, "SELECT");
for (const id of ["law-q", "audit-q"]) getEl(id, "INPUT");
for (const id of ["law-prev-btn", "law-next-btn", "modal-close"]) getEl(id, "BUTTON");
getEl("law-modal", "DIALOG");
getEl("modal-quality", "SECTION").hidden = true;
getEl("modal-ai", "SECTION").hidden = true;
getEl("modal-relationships", "SECTION").hidden = true;
getEl("modal-findings", "SECTION").hidden = true;
getEl("modal-sidebar", "ASIDE").hidden = true;

let failRelFetch = false;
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
  fetch: async (url) => {{
    const u = String(url);
    if (u.includes("relationships.json")) {{
      if (failRelFetch) return {{ ok: false, status: 503 }};
      return {{ ok: true, json: async () => relData }};
    }}
    if (u.includes("laws.json")) return {{ ok: true, json: async () => lawsData }};
    if (u.includes("2016.json")) return {{ ok: true, json: async () => txt2016 }};
    return {{ ok: false, status: 404 }};
  }},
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
vm.runInContext(appSrc, context);

(async () => {{
  const flush = () => new Promise((r) => setTimeout(r, 15));

  // 1. Outbound dual-provenance grouped + candidate conflict badge
  await vm.runInContext("openLawModal(101, {{ fromCatalog: true }})", context);
  await flush();
  const relEl = getEl("modal-relationships");
  assert.equal(relEl.hidden, false);
  assert.equal(getEl("modal-sidebar").hidden, false);
  assert.match(relEl.innerHTML, /Altera ou revoga \\(1\\)/);
  assert.match(relEl.innerHTML, /Texto expresso/);
  assert.match(relEl.innerHTML, /Registrado no SAPL/);
  assert.match(relEl.innerHTML, /Possível conflito \\(não verificado\\)/);
  assert.match(relEl.innerHTML, /data-open-id="102"/);
  assert.match(relEl.innerHTML, /href="\\/achados\\?norma=102"/);
  assert.doesNotMatch(relEl.innerHTML, /href="#norma-/);
  assert.doesNotMatch(relEl.innerHTML, /[↗→←⇒⇐»]/);

  // 2. Inbound view on target norm 102
  await vm.runInContext("openLawModal(102, {{ fromCatalog: true }})", context);
  await flush();
  assert.equal(relEl.hidden, false);
  assert.match(relEl.innerHTML, /Alterada ou revogada por \\(1\\)/);
  assert.match(relEl.innerHTML, /data-open-id="101"/);
  assert.match(relEl.innerHTML, /href="\\/achados\\?norma=101"/);

  // 3. Norm without extracted text (law.x == false) still renders both standalone and mixed generic notices
  await vm.runInContext("openLawModal(103, {{ fromCatalog: true }})", context);
  await flush();
  assert.equal(relEl.hidden, false);
  assert.match(relEl.innerHTML, /Revogação genérica \\(2\\)/);
  assert.match(relEl.innerHTML, /Sem alvo identificado nas fontes consultadas/);
  assert.match(relEl.innerHTML, /Alvos nomeados listados acima; sem conflitos adicionais identificados/);

  // 4. openFindingOnlyModal resets #modal-relationships
  vm.runInContext('openFindingOnlyModal({{ id: "MCR-1", categoria: "data_impossivel", norma_origem: "LO 1/2020" }})', context);
  assert.equal(relEl.hidden, true);
  assert.equal(relEl.innerHTML, "");

  // 5. Fetch error shows explicit error notice instead of empty state
  vm.runInContext("relationshipsLoadPromise = null;", context);
  failRelFetch = true;
  await vm.runInContext("openLawModal(103, {{ fromCatalog: true }})", context);
  await flush();
  assert.equal(relEl.hidden, false);
  assert.match(relEl.innerHTML, /Não foi possível carregar as relações normativas/);
}})().catch((err) => {{
  console.error(err);
  process.exit(1);
}});
""",
                encoding="utf-8",
            )
            proc = subprocess.run(
                [node, str(harness)], capture_output=True, text=True, check=False
            )
            self.assertEqual(
                proc.returncode,
                0,
                f"Node modal relationships test failed:\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}",
            )

            # Deleting resultados/relationships.json must remove stale assets/relationships.json
            (res_dir / "relationships.json").unlink()
            generate_site(res_dir, docs_dir / "index.html", data_dir=data_dir)
            site_after = _load_generated_site(docs_dir / "index.html")
            self.assertNotIn("relationships", site_after["asset_urls"])
            self.assertFalse(rel_asset_path.exists())


if __name__ == "__main__":
    unittest.main()
