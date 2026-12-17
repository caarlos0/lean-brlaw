"""City registry validation and offline CLI isolation."""

from __future__ import annotations

import contextlib
import io
import json
import tempfile
import unittest
import urllib.request
from pathlib import Path
from unittest import mock

from scripts import city_config, gen_lean, gen_site, quorum, run_mcr, screen_ai_drafting
from scripts.city_config import (
    city_from_registry,
    lean_module_prefix_for_slug,
    load_active_cities,
    load_city,
    load_registry,
)
from scripts.sources.sapl import (
    NormaMeta,
    SaplConfig,
    extract_texto_articulado_html,
    fetch_texto_articulado_norma_ids,
    iter_normas,
)

REGISTRY = city_config.REGISTRY_PATH.read_text(encoding="utf-8")
SYNTHETIC_PLANNED_TOML = (
    "[cities.pln]\n"
    'status = "planned"\n'
    'name = "Cidade Planejada"\n'
    'uf = "PR"\n'
    "ibge = 4199998\n"
    'source_label = "SAPL (planejado)"\n'
    'source_url = "https://sapl.pln.example/"\n'
)


class TestCityConfig(unittest.TestCase):
    def test_default_snapshot_and_planned_cities(self) -> None:
        registry = load_registry()
        self.assertEqual(registry.hub_url, "https://lean.caarlos0.dev/")
        city = city_from_registry(registry)
        self.assertEqual(city, load_city())
        self.assertEqual(city.slug, "mcr")
        self.assertEqual(city.lean_module_prefix, "Mcr")
        self.assertEqual(lean_module_prefix_for_slug("foz-do-iguacu"), "FozDoIguacu")
        self.assertEqual(
            [c.slug for c in load_active_cities()],
            [
                "mcr",
                "gua",
                "sth",
                "mer",
                "ero",
                "nsr",
                "tol",
                "cac",
                "mis",
                "foz",
                "pbg",
                "ido",
            ],
        )
        gua = load_city("gua")
        self.assertEqual(gua.slug, "gua")
        self.assertEqual(gua.lean_module_prefix, "Gua")
        self.assertEqual(gua.ibge, 4108809)
        self.assertEqual(gua.source_label, "SAPL")
        self.assertEqual(gua.source_url, "https://sapl.guaira.pr.leg.br/")
        self.assertEqual(gua.sapl.base_url, "https://sapl.guaira.pr.leg.br")
        self.assertEqual(gua.sapl.municipio, "Guaíra")
        self.assertEqual(gua.act_type_ids, (1, 2, 6, 8))
        self.assertEqual(gua.default_act_type_id, 2)
        self.assertEqual(gua.organic_law_source_id, 1704)
        self.assertEqual(gua.organic_law_amendment_ids, (1401, 1294, 1293, 1292, 1291))
        self.assertEqual(len(gua.legislaturas), 18)
        self.assertEqual(len(gua.prefeitos), 14)
        ero = load_city("ero")
        self.assertEqual(ero.slug, "ero")
        self.assertEqual(ero.lean_module_prefix, "Ero")
        self.assertEqual(ero.ibge, 4107538)
        self.assertEqual(ero.source_label, "SAPL")
        self.assertEqual(ero.source_url, "https://sapl.entreriosdooeste.pr.leg.br/")
        self.assertEqual(ero.sapl.base_url, "https://sapl.entreriosdooeste.pr.leg.br")
        self.assertEqual(ero.sapl.municipio, "Entre Rios do Oeste")
        self.assertEqual(ero.organic_law_source_id, 226)
        self.assertEqual(len(ero.legislaturas), 9)
        self.assertEqual(len(ero.prefeitos), 8)
        self.assertEqual(city.ibge, 4114609)
        self.assertEqual(city.adapter, "sapl")
        self.assertEqual(city.source_label, "SAPL")
        self.assertEqual(
            city.source_url, "https://sapl.marechalcandidorondon.pr.leg.br/"
        )
        self.assertEqual(
            city.sapl.base_url, "https://sapl.marechalcandidorondon.pr.leg.br"
        )
        self.assertEqual(city.sapl.municipio, "Marechal Cândido Rondon")
        self.assertEqual(city.sapl.delay_seconds, 0.2)
        self.assertEqual(city.organic_law_source_id, 8885)
        self.assertEqual(len(city.legislaturas), 16)
        self.assertEqual(len(city.prefeitos), 15)
        self.assertEqual(city.date_overrides[11292].data_efetiva, "2024-12-18")
        self.assertEqual(city.quality_exempt_mixed_case, {"PreviMCR"})

        sth = load_city("sth")
        self.assertEqual(sth.slug, "sth")
        self.assertEqual(sth.lean_module_prefix, "Sth")
        self.assertEqual(sth.ibge, 4123501)
        self.assertEqual(sth.sapl.base_url, "https://sapl.santahelena.pr.leg.br")
        self.assertEqual(dict(sth.sapl.tipo_sigla_aliases), {"LEI": "LO"})
        self.assertEqual(sth.organic_law_source_id, 707)
        self.assertEqual(len(sth.legislaturas), 8)
        self.assertEqual(len(sth.prefeitos), 8)

        mer = load_city("mer")
        self.assertEqual(mer.slug, "mer")
        self.assertEqual(mer.lean_module_prefix, "Mer")
        self.assertEqual(mer.adapter, "prefeitura_sapl")
        self.assertFalse(mer.is_sapl_only)
        self.assertIsNotNone(mer.prefeitura)
        self.assertEqual(mer.ibge, 4115853)
        self.assertEqual(mer.sapl.base_url, "https://sapl.mercedes.pr.leg.br")
        self.assertEqual(len(mer.legislaturas), 9)
        self.assertEqual(len(mer.prefeitos), 7)
        self.assertEqual(mer.organic_law_source_id, 1476)
        self.assertEqual(len(mer.organic_law_amendment_ids), 21)

        nsr = load_city("nsr")
        self.assertEqual(nsr.slug, "nsr")
        self.assertEqual(nsr.lean_module_prefix, "Nsr")
        self.assertEqual(nsr.ibge, 4117222)
        self.assertEqual(nsr.adapter, "prefeitura_html")
        self.assertFalse(nsr.is_sapl_only)
        self.assertIsNone(nsr.sapl)
        self.assertIsNotNone(nsr.prefeitura_html)
        assert nsr.prefeitura_html is not None
        self.assertEqual(
            nsr.prefeitura_html.base_url, "https://novasantarosa.pr.gov.br"
        )
        self.assertEqual(nsr.prefeitura_html.municipio, "Nova Santa Rosa")
        self.assertEqual(nsr.prefeitura_html.estado, "Paraná")
        self.assertEqual(nsr.organic_law_source_id, 452429049)
        self.assertEqual(len(nsr.legislaturas), 12)
        self.assertEqual(len(nsr.prefeitos), 10)
        self.assertEqual(len(nsr.prefeitura_html.sections), 6)

        tol = load_city("tol")
        self.assertEqual(tol.slug, "tol")
        self.assertEqual(tol.lean_module_prefix, "Tol")
        self.assertEqual(tol.ibge, 4127700)
        self.assertEqual(tol.source_label, "SAPL")
        self.assertEqual(tol.source_url, "https://sapl.toledo.pr.leg.br/")
        self.assertEqual(tol.sapl.base_url, "https://sapl.toledo.pr.leg.br")
        self.assertEqual(tol.sapl.municipio, "Toledo")
        self.assertEqual(tol.act_type_ids, (1, 2, 7))
        self.assertEqual(tol.default_act_type_id, 1)
        self.assertEqual(dict(tol.sapl.tipo_sigla_aliases), {"Lei": "LO", "LR": "LO"})
        self.assertEqual(tol.organic_law_source_id, 2334)
        self.assertEqual(len(tol.organic_law_amendment_ids), 17)
        self.assertEqual(len(tol.legislaturas), 18)
        self.assertEqual(len(tol.prefeitos), 18)

        cac = load_city("cac")
        self.assertEqual(cac.slug, "cac")
        self.assertEqual(cac.lean_module_prefix, "Cac")
        self.assertEqual(cac.ibge, 4104808)
        self.assertEqual(cac.source_label, "SAPL")
        self.assertEqual(cac.source_url, "https://sapl.cascavel.pr.leg.br/")
        self.assertEqual(cac.sapl.base_url, "https://sapl.cascavel.pr.leg.br")
        self.assertEqual(cac.sapl.municipio, "Cascavel")
        self.assertEqual(cac.act_type_ids, (3, 6, 7, 8, 9))
        self.assertEqual(cac.default_act_type_id, 8)
        self.assertIsNone(cac.organic_law_source_id)
        self.assertEqual(cac.organic_law_amendment_ids, (469, 407, 385, 350))
        self.assertEqual(len(cac.legislaturas), 7)
        self.assertEqual(len(cac.prefeitos), 5)

        mis = load_city("mis")
        self.assertEqual(mis.slug, "mis")
        self.assertEqual(mis.lean_module_prefix, "Mis")
        self.assertEqual(mis.ibge, 4116059)
        self.assertEqual(mis.adapter, "sapl")
        self.assertTrue(mis.is_sapl_only)
        self.assertEqual(mis.source_label, "SAPL da Câmara (cobertura parcial)")
        self.assertEqual(mis.source_url, "https://sapl.missal.pr.leg.br/")
        self.assertEqual(mis.hostname, "mis.lean.caarlos0.dev")
        self.assertEqual(mis.sapl.base_url, "https://sapl.missal.pr.leg.br")
        self.assertEqual(mis.sapl.municipio, "Missal")
        self.assertEqual(dict(mis.sapl.tipo_sigla_aliases), {"DEC": "DL"})
        self.assertEqual(mis.act_type_ids, (4, 5, 6, 9, 10))
        self.assertEqual(mis.default_act_type_id, 5)
        self.assertEqual(mis.organic_law_source_id, 890)
        self.assertEqual(mis.organic_law_amendment_ids, ())
        self.assertEqual(len(mis.legislaturas), 11)
        self.assertEqual(len(mis.prefeitos), 9)

        foz = load_city("foz")
        self.assertEqual(foz.slug, "foz")
        self.assertEqual(foz.lean_module_prefix, "Foz")
        self.assertEqual(foz.ibge, 4108304)
        self.assertEqual(foz.adapter, "sapl")
        self.assertTrue(foz.is_sapl_only)
        self.assertEqual(foz.source_label, "SAPL")
        self.assertEqual(foz.source_url, "https://sapl.fozdoiguacu.pr.leg.br/")
        self.assertEqual(foz.hostname, "foz.lean.caarlos0.dev")
        self.assertEqual(foz.sapl.base_url, "https://sapl.fozdoiguacu.pr.leg.br")
        self.assertEqual(foz.sapl.municipio, "Foz do Iguaçu")
        self.assertEqual(dict(foz.sapl.tipo_sigla_aliases), {"LEI": "LO", "DE": "DEC"})
        self.assertEqual(dict(foz.sapl.tipo_id_sigla_aliases), {4: "ELO", 12: "LOM"})
        self.assertEqual(foz.act_type_ids, (1, 2, 3, 4, 5, 6, 11, 12))
        self.assertEqual(foz.default_act_type_id, 2)
        self.assertEqual(foz.organic_law_source_id, 2306)
        self.assertEqual(len(foz.organic_law_amendment_ids), 63)
        self.assertEqual(len(foz.legislaturas), 19)
        self.assertEqual(len(foz.prefeitos), 24)

        pbg = load_city("pbg")
        self.assertEqual(pbg.slug, "pbg")
        self.assertEqual(pbg.lean_module_prefix, "Pbg")
        self.assertEqual(pbg.ibge, 4118451)
        self.assertEqual(pbg.adapter, "google_drive")
        self.assertFalse(pbg.is_sapl_only)
        self.assertIsNone(pbg.sapl)
        self.assertIsNotNone(pbg.google_drive)
        assert pbg.google_drive is not None
        self.assertEqual(pbg.google_drive.municipio, "Pato Bragado")
        self.assertEqual(len(pbg.google_drive.sections), 2)
        self.assertEqual(pbg.source_label, "Câmara de Pato Bragado (cobertura parcial)")
        self.assertEqual(pbg.source_url, "https://camarapatobragado.atende.net/")
        self.assertEqual(pbg.hostname, "pbg.lean.caarlos0.dev")
        self.assertEqual(pbg.act_type_ids, (1, 2))
        self.assertEqual(pbg.default_act_type_id, 1)
        self.assertIsNone(pbg.organic_law_source_id)
        self.assertEqual(pbg.organic_law_amendment_ids, ())
        self.assertEqual(len(pbg.legislaturas), 9)
        self.assertEqual(len(pbg.prefeitos), 7)

        ido = load_city("ido")
        self.assertEqual(ido.slug, "ido")
        self.assertEqual(ido.lean_module_prefix, "Ido")
        self.assertEqual(ido.uf, "SC")
        self.assertEqual(ido.ibge, 4207650)
        self.assertEqual(ido.adapter, "dom_sc")
        self.assertFalse(ido.is_sapl_only)
        self.assertIsNone(ido.sapl)
        self.assertIsNotNone(ido.dom_sc)
        assert ido.dom_sc is not None
        self.assertEqual(ido.dom_sc.municipio, "Iporã do Oeste")
        self.assertEqual(ido.dom_sc.municipality_id, 102)
        self.assertIsNotNone(ido.dom_sc.camara_resolucoes)
        self.assertEqual(
            ido.source_label, "DOM/SC e Câmara de Iporã do Oeste (cobertura parcial)"
        )
        self.assertEqual(
            ido.source_url,
            "https://edicao.dom.sc.gov.br/?r=site/munView&id=102",
        )
        self.assertEqual(ido.hostname, "ido.lean.caarlos0.dev")
        self.assertEqual(ido.act_type_ids, (1, 2, 3, 4, 5, 6, 7))
        self.assertEqual(ido.default_act_type_id, 2)
        self.assertEqual(ido.organic_law_source_id, 1986905)
        self.assertEqual(ido.organic_law_amendment_ids, (2670825, 8706960))
        self.assertEqual(len(ido.legislaturas), 10)
        self.assertEqual(len(ido.prefeitos), 10)

        self.assertEqual(dict(registry.planned), {})
        with tempfile.TemporaryDirectory() as tmp:
            planned_path = Path(tmp) / "cities.toml"
            planned_path.write_text(
                REGISTRY + "\n" + SYNTHETIC_PLANNED_TOML, encoding="utf-8"
            )
            with self.assertRaisesRegex(ValueError, "planned"):
                load_city("pln", path=planned_path)
        with self.assertRaisesRegex(ValueError, "Unknown city"):
            load_city("mrc")

    def test_malformed_registry_is_rejected_before_selection(self) -> None:
        override = REGISTRY.split("[[cities.mcr.date_overrides]]", 1)[1].split(
            "[cities.gua]", 1
        )[0]
        cases = (
            (
                'hub_url = "https://lean.caarlos0.dev/"\n',
                "",
                "Missing fields: \\['hub_url'\\]",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "http://lean.caarlos0.dev/"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://lean.caarlos0.dev"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://lean.caarlos0.dev/hub/"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://lean.caarlos0.dev/?a=1"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://lean.caarlos0.dev/#top"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://lean.caarlos0.dev:443/"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://user@lean.caarlos0.dev/"',
                "Invalid URL for registry.hub_url",
            ),
            (
                'hub_url = "https://lean.caarlos0.dev/"',
                'hub_url = "https://Lean.caarlos0.dev/"',
                "Invalid canonical HTTPS root URL for registry.hub_url",
            ),
            (
                'default_city = "mcr"',
                'default_city = "pln"',
                "must name an active city",
            ),
            ("[cities.cac]", '[cities."../cac"]', "Invalid city slug"),
            ('status = "planned"', 'status = "draft"', "status must be"),
            ("ibge = 4104808", "ibge = 4114609", "Duplicate IBGE"),
            ("ibge = 4104808", 'ibge = "4104808"', "seven-digit integer"),
            ('uf = "PR"', 'state = "PR"', "Missing fields.*uf.*unknown fields.*state"),
            ("default_act_type_id = 2", "default_act_type_id = true", "expected int"),
            (
                "organic_law_source_id = 8885",
                "organic_law_source_id = 0",
                "Invalid or duplicate organic_law_source_id",
            ),
            (
                "organic_law_source_id = 8885",
                "organic_law_source_id = 10732",
                "Invalid or duplicate organic_law_source_id",
            ),
            ("[1, 2, 3, 11]", "[1, 2, 2, 11]", "Duplicate act_type_ids"),
            (
                'base_url = "https://sapl.marechalcandidorondon.pr.leg.br"',
                'base_url = "file:///etc/passwd"',
                "Invalid URL",
            ),
            (
                'captured_at = "2026-12-11"',
                'captured_at = "2026-02-30"',
                "Invalid captured_at date",
            ),
            (
                'data_inicio = "1965-12-02"',
                'data_inicio = "1965-12-01"',
                "Overlapping legislature",
            ),
            (
                'fontes = ["prefeitura", "unioeste", "lamb_posse"]',
                'fontes = ["missing"]',
                "Unknown mayor source",
            ),
            (
                'data_efetiva = "2024-12-18"',
                'data_efetiva = "2024-02-30"',
                "Invalid override effective date",
            ),
            (
                "[cities.gua]",
                "[[cities.mcr.date_overrides]]" + override + "[cities.gua]",
                "Duplicate override source_id",
            ),
            (
                'tipo_sigla_aliases = { LEI = "LO" }',
                'tipo_sigla_aliases = { LEI = "" }',
                "SAPL tipo_sigla_aliases must map non-empty strings",
            ),
            (
                'source_url = "https://sapl.pln.example/"',
                'source_url = "javascript:alert(1)"',
                "Invalid URL",
            ),
            (
                'source_label = "SAPL (planejado)"\n',
                "",
                "Missing fields: \\['source_label'\\]",
            ),
            ("ibge = 4104808", "ibge = 4104808\nibge = 4104808", "Cannot overwrite"),
            (
                "[cities.cac]",
                '[cities.a1]\nstatus = "planned"\nname = "A1"\nuf = "PR"\nibge = 4190001\nsource_label = "Portal"\nsource_url = "https://a1.example/"\n\n[cities.a-1]\nstatus = "planned"\nname = "A-1"\nuf = "PR"\nibge = 4190002\nsource_label = "Portal"\nsource_url = "https://a-1.example/"\n\n[cities.cac]',
                "Duplicate Lean module prefix 'A1'",
            ),
            (
                "[cities.cac]",
                '[cities.foobar]\nstatus = "planned"\nname = "Foobar"\nuf = "PR"\nibge = 4190001\nsource_label = "Portal"\nsource_url = "https://foobar.example/"\n\n[cities.foo-bar]\nstatus = "planned"\nname = "Foo Bar"\nuf = "PR"\nibge = 4190002\nsource_label = "Portal"\nsource_url = "https://foo-bar.example/"\n\n[cities.cac]',
                "Duplicate Lean module prefix 'FooBar'",
            ),
            (
                "[cities.cac]",
                '[cities.mcr-root]\nstatus = "planned"\nname = "MCR Root"\nuf = "PR"\nibge = 4190001\nsource_label = "Portal"\nsource_url = "https://mcr-root.example/"\n\n[cities.cac]',
                "collides with 'mcr'",
            ),
            (
                "[cities.cac]",
                '[cities.mcr-faixas]\nstatus = "planned"\nname = "MCR Faixas"\nuf = "PR"\nibge = 4190001\nsource_label = "Portal"\nsource_url = "https://mcr-faixas.example/"\n\n[cities.cac]',
                "collides with 'mcr'",
            ),
            (
                "[cities.cac]",
                '[cities.foo-root]\nstatus = "planned"\nname = "Foo Root"\nuf = "PR"\nibge = 4190001\nsource_label = "Portal"\nsource_url = "https://foo-root.example/"\n\n[cities.foo]\nstatus = "planned"\nname = "Foo"\nuf = "PR"\nibge = 4190002\nsource_label = "Portal"\nsource_url = "https://foo.example/"\n\n[cities.cac]',
                "collides with 'foo-root'",
            ),
            (
                'tipo_id_sigla_aliases = { "4" = "ELO", "12" = "LOM" }',
                'tipo_id_sigla_aliases = { "04" = "ELO" }',
                "SAPL tipo_id_sigla_aliases must map positive integer strings",
            ),
            (
                'tipo_id_sigla_aliases = { "4" = "ELO", "12" = "LOM" }',
                'tipo_id_sigla_aliases = { "4" = "   " }',
                "SAPL tipo_id_sigla_aliases must map positive integer strings",
            ),
            (
                'tipo_id_sigla_aliases = { "4" = "ELO", "12" = "LOM" }',
                'tipo_id_sigla_aliases = { "99" = "ELO" }',
                "SAPL tipo_id_sigla_aliases key 99 must be in act_type_ids",
            ),
        )
        base_registry = REGISTRY + "\n" + SYNTHETIC_PLANNED_TOML
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "cities.toml"
            for old, new, error in cases:
                with self.subTest(error=error):
                    self.assertIn(old, base_registry)
                    path.write_text(
                        base_registry.replace(old, new, 1), encoding="utf-8"
                    )
                    with self.assertRaisesRegex(ValueError, error) as ctx:
                        load_city("mcr", path=path)
                    self.assertIn(str(path), str(ctx.exception))

    def test_city_paths_isolate_overlapping_source_ids(self) -> None:
        mcr_section = REGISTRY[
            REGISTRY.index("[cities.mcr]") : REGISTRY.index("[cities.gua]")
        ]
        other_section = (
            mcr_section.replace("cities.mcr", "cities.alt")
            .replace("4114609", "4199999")
            .replace("mcr.lean", "alt.lean")
            .replace("Marechal Cândido Rondon", "Cidade Alternativa")
            .replace("sapl.marechalcandidorondon.pr.leg.br", "sapl.alt.example")
            .replace('["PreviMCR"]', "[]")
            .replace('["parana", "marechal", "candido", "rondon"]', "[]")
            .replace('"2024-12-18"', '"2025-02-01"')
        )
        with (
            tempfile.TemporaryDirectory() as tmp,
            contextlib.redirect_stdout(io.StringIO()),
        ):
            root = Path(tmp)
            path = root / "cities.toml"
            path.write_text(REGISTRY + "\n" + other_section, encoding="utf-8")
            rules = root / "quorum.json"
            rules.write_text(
                '{"membros": 9, "regras_por_tipo": {"LC": "maioriaAbsoluta"}}',
                encoding="utf-8",
            )
            with (
                mock.patch.object(city_config, "REGISTRY_PATH", path),
                mock.patch.object(run_mcr, "iter_normas") as fetch,
                mock.patch.object(
                    screen_ai_drafting, "collect_normas_for_years", return_value=[]
                ) as collect,
                mock.patch.dict("os.environ", {"TYPESAFE_AI_API_KEY": "test-only"}),
            ):
                for slug, argv, term in (
                    ("mcr", [], 15),
                    ("alt", ["--city", "alt"], 16),
                ):
                    city = load_city(slug)
                    endpoint = city.sapl.base_url
                    sid = 11292
                    fetch.return_value = [
                        NormaMeta(
                            urn=f"urn:{slug}:11292",
                            source_id=sid,
                            tipo_id=2,
                            tipo_sigla="LC",
                            tipo_descricao="Lei Complementar",
                            numero="5553",
                            ano=2025,
                            data="2025-01-18",
                            data_publicacao=None,
                            ementa=slug,
                            url_norma=f"{endpoint}/norma/{sid}",
                            url_pdf=None,
                        )
                    ]
                    data_dir = root / "data" / slug
                    results = root / "resultados" / slug
                    txt = data_dir / "txt"
                    txt.mkdir(parents=True)
                    (txt / f"{sid}.txt").write_text(
                        "Art. 1º PreviMCR PreviMCR.\n", encoding="utf-8"
                    )

                    run_mcr.main([*argv, "--skip-download", "--no-ocr"], repo_root=root)
                    fetch.assert_called_with(city.sapl, tipo_ids=[2], limit=None)
                    self.assertEqual(
                        json.loads((data_dir / "catalog.json").read_text())[0][
                            "ementa"
                        ],
                        slug,
                    )
                    summary = json.loads((results / "resumo.json").read_text())
                    history = summary["achados_por_legislatura"]
                    self.assertEqual(
                        [
                            r["numero"]
                            for r in history["legislaturas"]
                            if r["normas_catalogo"]
                        ],
                        [term],
                    )

                    gen_site.main(argv, repo_root=root)
                    laws = json.loads((root / "docs" / "laws.json").read_text())
                    self.assertEqual(
                        [(law["id"], law["e"]) for law in laws], [(sid, slug)]
                    )
                    self.assertEqual("mixed_case" in laws[0]["q"]["r"], slug == "alt")
                    self.assertIn(
                        city.hostname, (root / "docs" / "index.html").read_text()
                    )

                    quorum.main([*argv, "--quorum-config", str(rules)], repo_root=root)
                    report = json.loads((results / "quorum.json").read_text())
                    self.assertEqual(
                        report["registros"][0]["url_norma"], f"{endpoint}/norma/{sid}"
                    )

                    with mock.patch.object(
                        gen_lean, "generate_lean", return_value=0
                    ) as generate:
                        gen_lean.main(argv, repo_root=root)
                        generate.assert_called_once_with(
                            results / "achados.json",
                            root,
                            module_name=city.lean_module_prefix,
                        )

                    self.assertEqual(screen_ai_drafting.main(argv, repo_root=root), 0)
                    self.assertTrue((results / "ai_drafting.json").is_file())
                    self.assertEqual(
                        collect.call_args.kwargs["catalog_path"],
                        data_dir / "catalog.json",
                    )

                self.assertEqual(
                    json.loads((root / "data/mcr/catalog.json").read_text())[0][
                        "ementa"
                    ],
                    "mcr",
                )
                self.assertFalse((root / "resultados/achados.json").exists())

    def test_skip_fetch_fails_fast_when_catalog_missing(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for slug in ("mcr", "mer", "nsr"):
                with self.subTest(city=slug):
                    catalog_path = root / "data" / slug / "catalog.json"
                    stdout = io.StringIO()
                    with (
                        mock.patch.object(
                            urllib.request.OpenerDirector,
                            "open",
                            side_effect=AssertionError("unexpected HTTP request"),
                        ) as http_open,
                        contextlib.redirect_stdout(stdout),
                        self.assertRaises(SystemExit) as ctx,
                    ):
                        run_mcr.main(
                            [
                                "--city",
                                slug,
                                "--skip-fetch",
                                "--skip-download",
                                "--no-ocr",
                                "--dry-run",
                            ],
                            repo_root=root,
                        )
                    http_open.assert_not_called()
                    self.assertIsInstance(ctx.exception.code, str)
                    msg = str(ctx.exception.code)
                    self.assertIn("--skip-fetch", msg)
                    self.assertIn(str(catalog_path), msg)
                    self.assertIn("without --skip-fetch", msg)
                    self.assertEqual(stdout.getvalue(), "")
                    self.assertFalse(catalog_path.exists())
                    self.assertFalse((root / "resultados" / slug).exists())

    def test_skip_fetch_uses_cached_catalog_without_http(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            catalog_path = root / "data" / "mcr" / "catalog.json"
            catalog_path.parent.mkdir(parents=True)
            catalog_path.write_text("[]", encoding="utf-8")
            stdout = io.StringIO()
            with (
                mock.patch.object(
                    urllib.request.OpenerDirector,
                    "open",
                    side_effect=AssertionError("unexpected HTTP request"),
                ) as http_open,
                contextlib.redirect_stdout(stdout),
            ):
                run_mcr.main(
                    [
                        "--city",
                        "mcr",
                        "--skip-fetch",
                        "--skip-download",
                        "--no-ocr",
                        "--dry-run",
                    ],
                    repo_root=root,
                )
            http_open.assert_not_called()
            output = stdout.getvalue()
            payload = json.loads(output[output.index("{") :])
            self.assertTrue(payload["dry_run"])
            self.assertEqual(payload["entries"], [])
            self.assertFalse((root / "resultados" / "mcr").exists())

    def test_sapl_tipo_sigla_aliases_and_texto_articulado(self) -> None:
        from scripts.parse_norma import parse_norma_text

        cfg = SaplConfig(
            base_url="https://sapl.santahelena.pr.leg.br",
            municipio="Santa Helena",
            estado="Paraná",
            tipo_sigla_aliases={"LEI": "LO"},
        )
        fake_tipos = {1: ("LEI", "Lei Ordinária")}
        fake_page = {
            "results": [
                {
                    "id": 2157,
                    "tipo": 1,
                    "numero": "2951",
                    "ano": 2022,
                    "data": "2022-05-10",
                    "data_publicacao": "2022-05-11",
                    "ementa": "Autoriza abertura de crédito.",
                    "texto_integral": None,
                }
            ],
            "pagination": {"next_page": None},
        }
        with (
            mock.patch("scripts.sources.sapl.fetch_tipos", return_value=fake_tipos),
            mock.patch("scripts.sources.sapl._get_json", return_value=fake_page),
        ):
            normas = list(iter_normas(cfg, tipo_ids=[1]))
        self.assertEqual(len(normas), 1)
        self.assertEqual(normas[0].tipo_sigla, "LO")
        self.assertEqual(
            normas[0].urn,
            "urn:lex:br;parana;santa.helena:municipal:lei:2022-05-10;2951",
        )

        mis_cfg = load_city("mis").sapl
        assert mis_cfg is not None
        mis_tipos = {6: ("DEC", "Decreto Legislativo")}
        mis_page = {
            "results": [
                {
                    "id": 893,
                    "tipo": 6,
                    "numero": "149",
                    "ano": 2026,
                    "data": "2026-12-03",
                    "data_publicacao": "2026-12-03",
                    "ementa": "Aprova contas.",
                    "texto_integral": None,
                }
            ],
            "pagination": {"next_page": None},
        }
        with (
            mock.patch("scripts.sources.sapl.fetch_tipos", return_value=mis_tipos),
            mock.patch("scripts.sources.sapl._get_json", return_value=mis_page),
        ):
            mis_normas = list(iter_normas(mis_cfg, tipo_ids=[6]))
        self.assertEqual(len(mis_normas), 1)
        self.assertEqual(mis_normas[0].tipo_sigla, "DL")
        self.assertEqual(
            mis_normas[0].urn,
            "urn:lex:br;parana;missal:municipal:decreto.legislativo:2026-12-03;149",
        )

        foz_cfg = load_city("foz").sapl
        assert foz_cfg is not None
        foz_tipos = {
            2: ("LEI", "Lei Ordinária"),
            4: ("LOM", "Emenda à Lei Orgânica Municipal"),
            11: ("DE", "Decreto Executivo"),
            12: ("LOM", "Lei Orgânica do Município"),
        }
        foz_pages = {
            "tipo=2": {
                "results": [
                    {
                        "id": 100,
                        "tipo": 2,
                        "numero": "5000",
                        "ano": 2024,
                        "data": "2024-03-15",
                        "data_publicacao": "2024-03-16",
                        "ementa": "Lei ordinária.",
                        "texto_integral": None,
                    }
                ],
                "pagination": {"next_page": None},
            },
            "tipo=4": {
                "results": [
                    {
                        "id": 3270,
                        "tipo": 4,
                        "numero": "1",
                        "ano": 1990,
                        "data": "1990-04-06",
                        "data_publicacao": "1990-04-06",
                        "ementa": "Emenda à Lei Orgânica.",
                        "texto_integral": None,
                    }
                ],
                "pagination": {"next_page": None},
            },
            "tipo=11": {
                "results": [
                    {
                        "id": 200,
                        "tipo": 11,
                        "numero": "10",
                        "ano": 2024,
                        "data": "2024-04-01",
                        "data_publicacao": "2024-04-02",
                        "ementa": "Decreto Executivo.",
                        "texto_integral": None,
                    }
                ],
                "pagination": {"next_page": None},
            },
            "tipo=12": {
                "results": [
                    {
                        "id": 2306,
                        "tipo": 12,
                        "numero": "1",
                        "ano": 1990,
                        "data": "1990-04-06",
                        "data_publicacao": "1990-04-06",
                        "ementa": "Lei Orgânica do Município.",
                        "texto_integral": None,
                    }
                ],
                "pagination": {"next_page": None},
            },
        }

        def _foz_get_json(url: str) -> dict[str, object]:
            for key, page in foz_pages.items():
                if key in url:
                    return page
            raise AssertionError(f"Unexpected URL {url}")

        with (
            mock.patch("scripts.sources.sapl.fetch_tipos", return_value=foz_tipos),
            mock.patch("scripts.sources.sapl._get_json", side_effect=_foz_get_json),
        ):
            foz_normas = list(iter_normas(foz_cfg, tipo_ids=[2, 4, 11, 12]))
        self.assertEqual(
            [n.tipo_sigla for n in foz_normas], ["LO", "ELO", "DEC", "LOM"]
        )
        self.assertEqual(
            [n.urn for n in foz_normas],
            [
                "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2024-03-15;5000",
                "urn:lex:br;parana;foz.do.iguacu:municipal:emenda.lei.organica:1990-04-06;1",
                "urn:lex:br;parana;foz.do.iguacu:municipal:decreto:2024-04-01;10",
                "urn:lex:br;parana;foz.do.iguacu:municipal:lei.organica:1990-04-06;1",
            ],
        )
        self.assertNotEqual(foz_normas[1].urn, foz_normas[3].urn)

        precedence_cfg = SaplConfig(
            base_url="https://sapl.fozdoiguacu.pr.leg.br",
            municipio="Foz do Iguaçu",
            estado="Paraná",
            tipo_sigla_aliases={"LOM": "WRONG"},
            tipo_id_sigla_aliases={4: "ELO"},
        )
        with (
            mock.patch("scripts.sources.sapl.fetch_tipos", return_value=foz_tipos),
            mock.patch("scripts.sources.sapl._get_json", side_effect=_foz_get_json),
        ):
            prec_normas = list(iter_normas(precedence_cfg, tipo_ids=[4, 12]))
        self.assertEqual([n.tipo_sigla for n in prec_normas], ["ELO", "WRONG"])

        ta_html = """
        <div class="cp">
          <div class="cp-linha-vigencias"><a class="vigencia-active">10/05/2022</a></div>
          <div class="dpt">
            <div class="dptt">Art. 1º Fica alterado o art. 2º da Lei 100/2020.</div>
            <div class="bloco_alteracao">
              <div class="caput">Art. 2º Nova redação do art. 2º.</div>
              <div class="caput">Art. 2º Duplicado dentro do bloco de alteração.</div>
            </div>
            <div class="desativado"><div class="dptt">Art. 1º Redação antiga desativada.</div></div>
            <div class="dptt">Art. 2º Esta Lei entra em vigor na data de sua publicação.</div>
            <div class="anexo">
              <div class="dptt">Anexo I</div>
              <div class="dptt">I - item do anexo</div>
              <div class="dptt">I - item duplicado no anexo</div>
            </div>
          </div>
        </div>
        """
        extracted = extract_texto_articulado_html(ta_html)
        assert extracted is not None
        self.assertNotIn("Redação antiga desativada", extracted)
        self.assertNotIn("10/05/2022", extracted)
        self.assertIn('"Art. 2º Nova redação do art. 2º."', extracted)
        self.assertIn("ANEXO I", extracted)

        parsed = parse_norma_text(extracted)
        self.assertEqual([a.numero for a in parsed.artigo_ocorrencias], [1, 2])
        self.assertEqual(parsed.artigo_ocorrencias[1].incisos, [])

        ta_pages = [
            {
                "results": [{"id": 2, "sigla": "NJ"}],
                "pagination": {"links": {"next": None}},
            },
            {
                "results": [
                    {"object_id": 10, "privacidade": 0},
                    {"object_id": 99, "privacidade": 1},
                ],
                "pagination": {
                    "links": {
                        "next": (
                            "https://sapl.santahelena.pr.leg.br"
                            "/api/compilacao/textoarticulado/?page=2"
                        )
                    }
                },
            },
            {
                "results": [
                    {"object_id": 20, "privacidade": 0},
                ],
                "pagination": {"links": {"next": None}},
            },
        ]
        with mock.patch("scripts.sources.sapl.http_get_json", side_effect=ta_pages):
            self.assertEqual(fetch_texto_articulado_norma_ids(cfg), {10, 20})

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            pdf_dir = root / "pdf"
            txt_dir = root / "txt"
            pdf_dir.mkdir()
            txt_dir.mkdir()
            meta = NormaMeta(
                urn="urn:lex:br;parana;santa.helena:municipal:lei:2022-05-10;2951",
                source_id=2157,
                tipo_id=1,
                tipo_sigla="LO",
                tipo_descricao="Lei Ordinária",
                numero="2951",
                ano=2022,
                data="2022-05-10",
                data_publicacao="2022-05-11",
                ementa="Autoriza abertura de crédito.",
                url_norma="https://sapl.santahelena.pr.leg.br/norma/2157",
                url_pdf=None,
            )
            urn, text, status = run_mcr._process_one(
                meta,
                pdf_dir=pdf_dir,
                txt_dir=txt_dir,
                skip_download=False,
                ocr=False,
                ocr_max_pages=0,
                ta_fetcher=lambda m: (
                    f"Art. 1º Texto articulado da norma {m.source_id}.\n"
                ),
            )
            self.assertEqual(urn, meta.urn)
            self.assertEqual(status, "sapl_ta")
            assert text is not None
            self.assertIn("Texto articulado da norma 2157", text)
            self.assertIn(
                "Texto articulado da norma 2157", (txt_dir / "2157.txt").read_text()
            )
