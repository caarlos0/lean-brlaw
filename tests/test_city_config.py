"""City registry validation and offline CLI isolation."""

from __future__ import annotations

import contextlib
import io
import json
import tempfile
import unittest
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
from scripts.sources.sapl import NormaMeta

REGISTRY = city_config.REGISTRY_PATH.read_text(encoding="utf-8")


class TestCityConfig(unittest.TestCase):
    def test_default_snapshot_and_planned_cities(self) -> None:
        registry = load_registry()
        self.assertEqual(registry.hub_url, "https://lean.caarlos0.dev/")
        city = city_from_registry(registry)
        self.assertEqual(city, load_city())
        self.assertEqual(city.slug, "mcr")
        self.assertEqual(city.lean_module_prefix, "Mcr")
        self.assertEqual(lean_module_prefix_for_slug("foz-do-iguacu"), "FozDoIguacu")
        self.assertEqual([c.slug for c in load_active_cities()], ["mcr", "cac"])
        self.assertEqual(city.ibge, 4114609)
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

        for slug in ("mer", "nsr", "tol"):
            with self.subTest(slug=slug), self.assertRaisesRegex(ValueError, "planned"):
                load_city(slug)
        with self.assertRaisesRegex(ValueError, "Unknown city"):
            load_city("mrc")

    def test_malformed_registry_is_rejected_before_selection(self) -> None:
        override = REGISTRY.split("[[cities.mcr.date_overrides]]", 1)[1].split(
            "[cities.mer]", 1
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
                'default_city = "mer"',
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
                "[cities.mer]",
                "[[cities.mcr.date_overrides]]" + override + "[cities.mer]",
                "Duplicate override source_id",
            ),
            (
                'source_url = "https://camaramercedes.atende.net/transparencia/item/legislacao-municipal"',
                'source_url = "javascript:alert(1)"',
                "Invalid URL",
            ),
            (
                'source_label = "IPM Atende"\n',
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
        )
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "cities.toml"
            for old, new, error in cases:
                with self.subTest(error=error):
                    self.assertIn(old, REGISTRY)
                    path.write_text(REGISTRY.replace(old, new, 1), encoding="utf-8")
                    with self.assertRaisesRegex(ValueError, error) as ctx:
                        load_city("mcr", path=path)
                    self.assertIn(str(path), str(ctx.exception))

    def test_city_paths_isolate_overlapping_source_ids(self) -> None:
        mcr_section = REGISTRY[
            REGISTRY.index("[cities.mcr]") : REGISTRY.index("[cities.mer]")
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
