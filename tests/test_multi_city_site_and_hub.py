"""Tests for multi-city static site builds, CityRegistry, and lean.caarlos0.dev hub."""

from __future__ import annotations

import contextlib
import hashlib
import io
import json
import re
import shutil
import struct
import tempfile
import unittest
import xml.etree.ElementTree as ET
from html.parser import HTMLParser
from pathlib import Path
from unittest import mock

from scripts import city_config, gen_hub, gen_site
from scripts.city_config import load_city, load_registry
from tests._fixtures import _HeadParser, _load_generated_site

REGISTRY_TEXT = city_config.REGISTRY_PATH.read_text(encoding="utf-8")


def _alt_city_toml(
    *,
    slug: str = "alt",
    name: str = "Cidade Alternativa",
    ibge: int = 4199999,
    repo_url: str | None = None,
) -> str:
    mcr_section = REGISTRY_TEXT[
        REGISTRY_TEXT.index("[cities.mcr]") : REGISTRY_TEXT.index("[cities.mer]")
    ]
    section = (
        mcr_section.replace("cities.mcr", f"cities.{slug}")
        .replace("4114609", str(ibge))
        .replace("mcr.lean", f"{slug}.lean")
        .replace("Marechal Cândido Rondon", name)
        .replace("sapl.marechalcandidorondon.pr.leg.br", f"sapl.{slug}.example")
        .replace('["PreviMCR"]', "[]")
        .replace('["parana", "marechal", "candido", "rondon"]', "[]")
    )
    if repo_url is not None:
        section = section.replace(
            f'hostname = "{slug}.lean.caarlos0.dev"\n',
            f'hostname = "{slug}.lean.caarlos0.dev"\nrepo_url = "{repo_url}"\n',
            1,
        )
    return section


def _assert_valid_png(
    tc: unittest.TestCase, path: Path, expected_size: tuple[int, int]
) -> bytes:
    tc.assertTrue(path.is_file(), f"missing {path}")
    raw = path.read_bytes()
    tc.assertEqual(raw[:8], b"\x89PNG\r\n\x1a\n")
    tc.assertEqual(raw[12:16], b"IHDR")
    width, height = struct.unpack(">II", raw[16:24])
    tc.assertEqual((width, height), expected_size)
    return raw


def _assert_valid_social_png(tc: unittest.TestCase, path: Path) -> bytes:
    return _assert_valid_png(tc, path, (1200, 630))


class TestCityRegistryAndMultiCitySite(unittest.TestCase):
    def test_load_registry_exposes_active_and_planned_metadata(self) -> None:
        registry = load_registry()
        self.assertEqual(registry.default_city, "mcr")
        self.assertEqual(tuple(registry.active.keys()), ("mcr",))
        self.assertEqual(
            tuple(registry.planned.keys()),
            ("mer", "nsr", "tol", "cac"),
        )
        self.assertEqual(
            registry.order,
            ("mcr", "mer", "nsr", "tol", "cac"),
        )
        self.assertEqual(
            [
                (c.slug, c.name, c.uf, c.ibge, c.source_label, c.source_url)
                for c in registry.active_cities()
            ],
            [
                (
                    "mcr",
                    "Marechal Cândido Rondon",
                    "PR",
                    4114609,
                    "SAPL",
                    "https://sapl.marechalcandidorondon.pr.leg.br/",
                ),
            ],
        )
        self.assertEqual(
            [
                (c.slug, c.name, c.uf, c.ibge, c.source_label, c.source_url)
                for c in registry.planned_cities()
            ],
            [
                (
                    "mer",
                    "Mercedes",
                    "PR",
                    4115853,
                    "IPM Atende",
                    "https://camaramercedes.atende.net/transparencia/item/legislacao-municipal",
                ),
                (
                    "nsr",
                    "Nova Santa Rosa",
                    "PR",
                    4117222,
                    "IPM Atende",
                    "https://camaranovasantarosa.atende.net/transparencia/item/legislacao-municipal",
                ),
                (
                    "tol",
                    "Toledo",
                    "PR",
                    4127700,
                    "SAPL (legado)",
                    "https://www.toledo.pr.gov.br/sapl/generico/norma_juridica_pesquisar_form?incluir=0",
                ),
                (
                    "cac",
                    "Cascavel",
                    "PR",
                    4104808,
                    "SAPL / Dados Abertos",
                    "https://www.camaracascavel.pr.gov.br/dados-abertos/leis-municipais/",
                ),
            ],
        )

    def test_load_registry_rejects_reserved_hub_slug_and_bad_planned_metadata(
        self,
    ) -> None:
        cases = (
            (
                "[cities.cac]",
                "[cities.hub]",
                "Reserved city slug",
            ),
            (
                'name = "Cascavel"\n',
                "",
                "Missing fields: \\['name'\\]",
            ),
            (
                'name = "Cascavel"\nuf = "PR"',
                'name = "Cascavel"\nuf = "pr"',
                "Invalid UF",
            ),
        )
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "cities.toml"
            for old, new, err in cases:
                with self.subTest(err=err):
                    path.write_text(
                        REGISTRY_TEXT.replace(old, new, 1), encoding="utf-8"
                    )
                    with self.assertRaisesRegex(ValueError, err):
                        load_registry(path=path)

    def test_generate_site_nested_build_dir_resolves_repo_root_and_city_config(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT
                + "\n"
                + _alt_city_toml(repo_url="https://example.org/org/custom-repo/"),
                encoding="utf-8",
            )
            alt_city = load_city("alt", path=reg_path)
            self.assertEqual(alt_city.site_dir(root), root / "build" / "sites" / "alt")
            self.assertEqual(
                alt_city.proof_base_url,
                "https://example.org/org/custom-repo/blob/main/BrLaw/Achados",
            )

            # Theorem fixture and catalog live under repo_root (not out_path.parent.parent).
            achados_lean_dir = root / "BrLaw" / "Achados"
            achados_lean_dir.mkdir(parents=True)
            (achados_lean_dir / "Alt_shard.lean").write_text(
                "theorem alt_thm_1 : True := by decide\n",
                encoding="utf-8",
            )

            data_dir = root / "data" / "alt"
            txt_dir = data_dir / "txt"
            txt_dir.mkdir(parents=True)
            (txt_dir / "501.txt").write_text(
                "Art. 1º Lei da Cidade Alternativa.\n", encoding="utf-8"
            )
            (data_dir / "catalog.json").write_text(
                json.dumps(
                    [
                        {
                            "source_id": 501,
                            "urn": "urn:lex:br;parana;alt:municipal:lei:2024-01-10;10",
                            "tipo_sigla": "LO",
                            "numero": "10",
                            "ano": 2024,
                            "data": "2024-01-10",
                            "ementa": "Norma de teste.",
                            "url_norma": "https://sapl.alt.example/norma/501",
                            "url_pdf": "https://sapl.alt.example/norma/501.pdf",
                        }
                    ]
                ),
                encoding="utf-8",
            )

            res_dir = root / "resultados" / "alt"
            res_dir.mkdir(parents=True)
            (res_dir / "achados.json").write_text(
                json.dumps(
                    [
                        {
                            "id": "ALT-00001",
                            "categoria": "remissao_norma_revogada",
                            "grau": "certo",
                            "urn_origem": "urn:lex:br;parana;alt:municipal:lei:2024-01-10;10",
                            "norma_origem": "LO 10/2024",
                            "url_origem": "https://sapl.alt.example/norma/501",
                            "norma_alvo": "LO 1/1990",
                            "url_alvo": "https://sapl.alt.example/norma/1",
                            "detalhe": "Cita norma revogada",
                            "trecho": "Art. 1º Aplica-se a Lei 1/1990.",
                            "teorema": "alt_thm_1",
                            "evidencia": "kernel_verified",
                        },
                        {
                            "id": "ALT-00002",
                            "categoria": "data_impossivel",
                            "grau": "certo",
                            "urn_origem": "urn:lex:br;parana;alt:municipal:lei:2024-01-10;10",
                            "norma_origem": "LO 2157/1989",
                            "url_origem": "https://evil.example/norma/12952",
                            "norma_alvo": "LO 2157/1989",
                            "url_alvo": "https://evil.example/norma/12952",
                            "detalhe": "Data inexistente",
                            "trecho": "em 31 de novembro de 1989.",
                            "teorema": "unmatched_thm",
                            "evidencia": "structurally_checked",
                        },
                    ]
                ),
                encoding="utf-8",
            )
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 1,
                        "normas_com_texto": 1,
                        "total_achados": 2,
                    }
                ),
                encoding="utf-8",
            )

            out_dir = root / "build" / "sites" / "alt"
            out_index = out_dir / "index.html"
            count = gen_site.generate_site(
                res_dir,
                out_index,
                city=alt_city,
                repo_root=root,
            )
            self.assertEqual(count, 2)

            site = _load_generated_site(out_index)
            html = site["html"]
            payload = site["payload"]

            # Route shells and fallback exist inside build/sites/alt/.
            for route in gen_site.SITE_ROUTE_ENTRYPOINTS:
                self.assertTrue((out_dir / route / "index.html").is_file())
            self.assertTrue((out_dir / "404.html").is_file())

            # Zero hardcoded MCR strings in rendered HTML, data.js, app.js, and favicon.
            favicon_text = (out_dir / "favicon.svg").read_text(encoding="utf-8")
            for label, text in (
                ("html", html),
                ("data_js", site["data_js"]),
                ("app_js", site["app_js"]),
                ("favicon", favicon_text),
            ):
                with self.subTest(artifact=label):
                    self.assertNotIn("Marechal", text)
                    self.assertNotIn("marechalcandidorondon", text)
                    self.assertNotIn("MCR_SITE_DATA", text)

            self.assertIn(
                "<h1>Auditoria da legislação de Cidade Alternativa</h1>", html
            )
            self.assertIn(
                '<link rel="canonical" href="https://alt.lean.caarlos0.dev/" />', html
            )
            self.assertIn(
                'content="https://alt.lean.caarlos0.dev/social-card.png"', html
            )
            self.assertIn('href="https://example.org/org/custom-repo"', html)
            # Cross-origin url_origem must not leak into the pipeline example link.
            self.assertNotIn("https://evil.example/norma/12952", html)
            self.assertIn('href="https://sapl.alt.example/"', html)

            # Explicit repo_root resolved both catalog and Lean proof shard.
            self.assertEqual(payload["schema_version"], 1)
            self.assertEqual(payload["catalog_count"], 1)
            rows_by_id = {row["id"]: row for row in payload["rows"]}
            self.assertEqual(
                rows_by_id["ALT-00001"]["url_prova"],
                "https://example.org/org/custom-repo/blob/main/BrLaw/Achados/Alt_shard.lean#L1",
            )
            self.assertEqual(rows_by_id["ALT-00002"]["url_prova"], "")

            # Favicon and neutral social card emitted into build/sites/alt/.
            self.assertIn(
                'aria-label="Legislação Municipal de Cidade Alternativa"',
                favicon_text,
            )
            root_el = ET.fromstring(favicon_text)
            self.assertTrue(root_el.tag.endswith("}svg") or root_el.tag == "svg")
            alt_png = _assert_valid_social_png(self, out_dir / "social-card.png")
            mcr_master = (gen_site.SOCIAL_CARDS_DIR / "mcr.png").read_bytes()
            self.assertNotEqual(alt_png, mcr_master)

    def test_social_card_sequence_mcr_alt_mcr_preserves_mcr_master(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            mcr = load_city("mcr", path=reg_path)
            alt = load_city("alt", path=reg_path)

            res_dir = root / "resultados"
            res_dir.mkdir()
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 0,
                        "normas_com_texto": 0,
                        "total_achados": 0,
                    }
                ),
                encoding="utf-8",
            )
            shared_index = root / "docs" / "index.html"
            mcr_master = (gen_site.SOCIAL_CARDS_DIR / "mcr.png").read_bytes()

            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            first_mcr = _assert_valid_social_png(
                self, root / "docs" / "social-card.png"
            )
            self.assertEqual(first_mcr, mcr_master)

            gen_site.generate_site(res_dir, shared_index, city=alt, repo_root=root)
            alt_png = _assert_valid_social_png(self, root / "docs" / "social-card.png")
            self.assertNotEqual(alt_png, mcr_master)

            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            second_mcr = _assert_valid_social_png(
                self, root / "docs" / "social-card.png"
            )
            self.assertEqual(second_mcr, mcr_master)

    def test_gen_site_cli_out_dir_all_cities_and_mutual_exclusion(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            for slug in ("mcr", "alt"):
                res_dir = root / "resultados" / slug
                res_dir.mkdir(parents=True)
                (res_dir / "achados.json").write_text("[]", encoding="utf-8")
                (res_dir / "resumo.json").write_text(
                    json.dumps(
                        {
                            "normas_no_catalogo": 1,
                            "normas_com_texto": 1,
                            "total_achados": 0,
                        }
                    ),
                    encoding="utf-8",
                )

            with (
                mock.patch.object(city_config, "REGISTRY_PATH", reg_path),
                contextlib.redirect_stdout(io.StringIO()),
                contextlib.redirect_stderr(io.StringIO()),
            ):
                with self.assertRaises(SystemExit):
                    gen_site.main(["--city", "mcr", "--all-cities"], repo_root=root)

                # Default target remains docs/index.html.
                gen_site.main([], repo_root=root)
                self.assertTrue((root / "docs" / "index.html").is_file())

                # Single-city --out-dir targets exact directory.
                gen_site.main(
                    ["--city", "alt", "--out-dir", "custom-out"],
                    repo_root=root,
                )
                self.assertTrue((root / "custom-out" / "index.html").is_file())

                # --all-cities builds every active city under build/sites/<slug>/.
                gen_site.main(["--all-cities"], repo_root=root)
                self.assertTrue(
                    (root / "build" / "sites" / "mcr" / "index.html").is_file()
                )
                self.assertTrue(
                    (root / "build" / "sites" / "alt" / "index.html").is_file()
                )
                self.assertFalse((root / "build" / "sites" / "mer").exists())

    @staticmethod
    def _write_empty_results(res_dir: Path) -> None:
        res_dir.mkdir(parents=True, exist_ok=True)
        (res_dir / "achados.json").write_text("[]", encoding="utf-8")
        (res_dir / "resumo.json").write_text(
            json.dumps(
                {
                    "normas_no_catalogo": 0,
                    "normas_com_texto": 0,
                    "total_achados": 0,
                }
            ),
            encoding="utf-8",
        )

    def _assert_nav_flag(self, html: str, expected_src: str, expected_alt: str) -> None:
        nav_match = re.search(
            r'<nav class="nav-pill"[^>]*>(.*?)</nav>', html, flags=re.S
        )
        self.assertIsNotNone(nav_match)
        assert nav_match is not None
        nav_body = nav_match.group(1)
        links_pos = nav_body.index('<div class="nav-links">')
        before_links = nav_body[:links_pos]
        imgs = re.findall(r"<img\b[^>]*>", before_links)
        self.assertEqual(len(imgs), 1, before_links)
        img_tag = imgs[0]
        self.assertIn('class="nav-city-flag"', img_tag)
        self.assertIn(f'src="{expected_src}"', img_tag)
        self.assertIn(f'alt="{expected_alt}"', img_tag)
        self.assertIn('width="28"', img_tag)
        self.assertIn('height="20"', img_tag)
        self.assertNotIn("tabindex", img_tag)
        self.assertNotIn("<a ", before_links)
        self.assertNotIn("<button", before_links)
        self.assertEqual(html.count('class="nav-city-flag"'), 1)

    def test_generate_site_renders_mcr_png_flag_on_all_five_routes_and_isolated_bundle(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados" / "mcr"
            self._write_empty_results(res_dir)
            out_dir = root / "build" / "sites" / "mcr"
            out_index = out_dir / "index.html"

            gen_site.generate_site(
                res_dir, out_index, city=load_city("mcr"), repo_root=root
            )

            expected_bytes = (gen_site.CITY_FLAGS_DIR / "mcr.png").read_bytes()
            expected_hash = hashlib.sha256(expected_bytes).hexdigest()[:8]
            emitted_flags = sorted(
                p.name for p in (out_dir / "assets" / "flags").iterdir()
            )
            self.assertEqual(emitted_flags, ["mcr.png"])
            self.assertEqual(
                (out_dir / "assets" / "flags" / "mcr.png").read_bytes(),
                expected_bytes,
            )

            site = _load_generated_site(out_index)
            self.assertNotIn("flags", json.dumps(site["asset_urls"]))
            self._assert_nav_flag(
                site["html"],
                f"./assets/flags/mcr.png?v={expected_hash}",
                "Bandeira de Marechal Cândido Rondon",
            )
            for route in gen_site.SITE_ROUTE_ENTRYPOINTS:
                with self.subTest(route=route):
                    route_html = (out_dir / route / "index.html").read_text(
                        encoding="utf-8"
                    )
                    self._assert_nav_flag(
                        route_html,
                        f"../assets/flags/mcr.png?v={expected_hash}",
                        "Bandeira de Marechal Cândido Rondon",
                    )

            fallback_404 = (out_dir / "404.html").read_text(encoding="utf-8")
            self.assertNotIn("nav-city-flag", fallback_404)
            head = _HeadParser()
            head.feed(site["html"])
            links_by_rel = {lnk.get("rel"): lnk for lnk in head.links}
            self.assertEqual(
                links_by_rel["canonical"],
                {"rel": "canonical", "href": "https://mcr.lean.caarlos0.dev/"},
            )
            self.assertEqual(
                links_by_rel["icon"],
                {"rel": "icon", "href": "./favicon.svg", "type": "image/svg+xml"},
            )

    def test_generate_site_renders_alternate_city_svg_flag_and_rejects_ambiguous(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT
                + "\n"
                + _alt_city_toml(name="Cidade <Alternativa> & Cia"),
                encoding="utf-8",
            )
            alt_city = load_city("alt", path=reg_path)
            res_dir = root / "resultados" / "alt"
            self._write_empty_results(res_dir)

            flags_dir = root / "flags"
            flags_dir.mkdir()
            shutil.copy2(gen_site.CITY_FLAGS_DIR / "mcr.png", flags_dir / "mcr.png")
            svg_bytes = (
                b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3 2">'
                b'<rect width="3" height="2" fill="#2d6a4f"/></svg>\n'
            )
            (flags_dir / "alt.svg").write_bytes(svg_bytes)
            expected_hash = hashlib.sha256(svg_bytes).hexdigest()[:8]

            out_dir = root / "build" / "sites" / "alt"
            gen_site.generate_site(
                res_dir,
                out_dir / "index.html",
                city=alt_city,
                repo_root=root,
                flags_dir=flags_dir,
            )

            emitted_flags = sorted(
                p.name for p in (out_dir / "assets" / "flags").iterdir()
            )
            self.assertEqual(emitted_flags, ["alt.svg"])
            self.assertEqual(
                (out_dir / "assets" / "flags" / "alt.svg").read_bytes(), svg_bytes
            )

            expected_alt = "Bandeira de Cidade &lt;Alternativa&gt; &amp; Cia"
            self._assert_nav_flag(
                (out_dir / "index.html").read_text(encoding="utf-8"),
                f"./assets/flags/alt.svg?v={expected_hash}",
                expected_alt,
            )
            for route in gen_site.SITE_ROUTE_ENTRYPOINTS:
                with self.subTest(route=route):
                    self._assert_nav_flag(
                        (out_dir / route / "index.html").read_text(encoding="utf-8"),
                        f"../assets/flags/alt.svg?v={expected_hash}",
                        expected_alt,
                    )

            # Ambiguous .svg + .png fails fast without emitting output.
            (flags_dir / "alt.png").write_bytes(b"\x89PNG\r\n\x1a\n")
            ambiguous_out = root / "build" / "sites" / "alt-ambiguous"
            with self.assertRaisesRegex(ValueError, "Ambiguous municipal flag"):
                gen_site.generate_site(
                    res_dir,
                    ambiguous_out / "index.html",
                    city=alt_city,
                    repo_root=root,
                    flags_dir=flags_dir,
                )
            self.assertFalse(ambiguous_out.exists())

    def test_generate_site_omits_flag_for_custom_city_including_reused_output_dir(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            mcr = load_city("mcr", path=reg_path)
            alt = load_city("alt", path=reg_path)
            res_dir = root / "resultados"
            self._write_empty_results(res_dir)

            shared_dir = root / "docs"
            shared_index = shared_dir / "index.html"

            # 1. Build MCR into shared output dir -> emits mcr.png.
            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            self.assertTrue((shared_dir / "assets" / "flags" / "mcr.png").is_file())
            self.assertIn(
                'class="nav-city-flag"', shared_index.read_text(encoding="utf-8")
            )

            # 2. Reuse the same output dir for custom city without a flag -> no fallback, no stale mcr.png.
            gen_site.generate_site(res_dir, shared_index, city=alt, repo_root=root)
            self.assertFalse((shared_dir / "assets" / "flags").exists())
            for html_path in (
                shared_index,
                *(
                    shared_dir / r / "index.html"
                    for r in gen_site.SITE_ROUTE_ENTRYPOINTS
                ),
            ):
                html = html_path.read_text(encoding="utf-8")
                self.assertNotIn("nav-city-flag", html)
                self.assertNotIn("assets/flags/", html)
                self.assertNotIn("Bandeira de", html)

            # 3. Build MCR, then alt with an SVG flag into the same dir -> stale mcr.png removed.
            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            self.assertEqual(
                sorted(p.name for p in (shared_dir / "assets" / "flags").iterdir()),
                ["mcr.png"],
            )
            alt_flags = root / "alt-flags"
            alt_flags.mkdir()
            (alt_flags / "alt.svg").write_text(
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3 2"/>',
                encoding="utf-8",
            )
            gen_site.generate_site(
                res_dir, shared_index, city=alt, repo_root=root, flags_dir=alt_flags
            )
            self.assertEqual(
                sorted(p.name for p in (shared_dir / "assets" / "flags").iterdir()),
                ["alt.svg"],
            )

            # 4. Rebuild MCR into the same dir -> only mcr.png remains with exact bytes.
            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            self.assertEqual(
                sorted(p.name for p in (shared_dir / "assets" / "flags").iterdir()),
                ["mcr.png"],
            )
            self.assertEqual(
                (shared_dir / "assets" / "flags" / "mcr.png").read_bytes(),
                (gen_site.CITY_FLAGS_DIR / "mcr.png").read_bytes(),
            )


class TestHubGenerator(unittest.TestCase):
    def _make_flags_dir(self, root: Path, extra_slugs: tuple[str, ...] = ()) -> Path:
        flags_dir = root / "flags"
        flags_dir.mkdir(parents=True, exist_ok=True)
        for src in gen_hub.HUB_FLAGS_DIR.iterdir():
            if src.is_file() and src.suffix.lower() in gen_hub.HUB_FLAG_EXTENSIONS:
                shutil.copy2(src, flags_dir / src.name)
        for slug in extra_slugs:
            (flags_dir / f"{slug}.svg").write_text(
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3 2">'
                '<rect width="3" height="2" fill="#2d6a4f"/></svg>\n',
                encoding="utf-8",
            )
        return flags_dir

    def _write_summary(
        self,
        root: Path,
        slug: str,
        *,
        normas: int = 100,
        com_texto: int = 95,
        total_achados: int = 2,
        dados_ate: str | None = "2026-12-10",
        achados: list[dict] | None = None,
    ) -> None:
        res_dir = root / "resultados" / slug
        res_dir.mkdir(parents=True, exist_ok=True)
        resumo: dict = {
            "normas_no_catalogo": normas,
            "normas_com_texto": com_texto,
            "total_achados": total_achados,
        }
        if dados_ate is not None:
            resumo["achados_por_legislatura"] = {"dados_ate": dados_ate}
        (res_dir / "resumo.json").write_text(json.dumps(resumo), encoding="utf-8")
        if achados is not None:
            (res_dir / "achados.json").write_text(json.dumps(achados), encoding="utf-8")

    def test_generate_hub_joins_active_and_planned_cities_and_escapes_html(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            raw_toml = (
                REGISTRY_TEXT.replace(
                    'name = "Mercedes"', 'name = "Mercedes & <Oeste>"', 1
                ).replace(
                    'source_label = "IPM Atende"',
                    'source_label = "IPM <Atende> & Portal"',
                    1,
                )
                + "\n"
                + _alt_city_toml(name="Cidade <Segura> & Cia")
            )
            reg_path.write_text(raw_toml, encoding="utf-8")
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))

            # Active city mcr: all kernel_verified.
            self._write_summary(
                root,
                "mcr",
                normas=1000,
                com_texto=994,
                total_achados=2,
                dados_ate="2026-12-10",
                achados=[
                    {"id": "1", "evidencia": "kernel_verified"},
                    {"id": "2", "evidencia": "kernel_verified"},
                ],
            )
            # Active city alt: 1 of 2 kernel_verified -> partial badge, not full.
            self._write_summary(
                root,
                "alt",
                normas=50,
                com_texto=25,
                total_achados=2,
                dados_ate="2026-11-05",
                achados=[
                    {"id": "1", "evidencia": "kernel_verified"},
                    {"id": "2", "evidencia": "structurally_checked"},
                ],
            )
            # Stray summary for a planned city must NOT turn it active/completed.
            self._write_summary(
                root,
                "mer",
                normas=7777,
                com_texto=7777,
                total_achados=10,
                dados_ate="2026-12-01",
            )

            out_dir = root / "build" / "sites" / "hub"
            summary = gen_hub.generate_hub(
                out_dir,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )
            self.assertEqual(summary.active_count, 2)
            self.assertEqual(summary.planned_count, 4)
            self.assertEqual(summary.total_norms, 1050)
            self.assertEqual(summary.total_findings, 4)

            html = (out_dir / "index.html").read_text(encoding="utf-8")
            head = _HeadParser()
            head.feed(html)
            links_by_rel = {lnk.get("rel"): lnk for lnk in head.links}
            self.assertEqual(
                links_by_rel["canonical"],
                {"rel": "canonical", "href": "https://lean.caarlos0.dev/"},
            )
            self.assertEqual(
                links_by_rel["apple-touch-icon"],
                {
                    "rel": "apple-touch-icon",
                    "sizes": "180x180",
                    "href": "./apple-touch-icon.png",
                },
            )
            self.assertEqual(
                links_by_rel["manifest"],
                {"rel": "manifest", "href": "./site.webmanifest"},
            )
            self.assertIn('content="https://lean.caarlos0.dev/social-card.png"', html)
            self.assertIn('href="https://mcr.lean.caarlos0.dev/"', html)
            self.assertIn('href="https://alt.lean.caarlos0.dev/"', html)
            self.assertIn("99,4%", html)
            self.assertIn("Dados até", html)
            self.assertIn("10/12/2026", html)
            self.assertIn("Verificada no kernel do Lean 4", html)
            self.assertIn("1 de 2 verificados no kernel", html)

            # Source-agnostic pipeline copy.
            self.assertIn("Coleta em portais oficiais", html)
            self.assertNotIn("Coleta oficial no SAPL", html)

            # HTML escaping for untrusted/special characters in config.
            self.assertIn("Cidade &lt;Segura&gt; &amp; Cia (PR)", html)
            self.assertIn("Mercedes &amp; &lt;Oeste&gt; (PR)", html)
            self.assertIn("IPM &lt;Atende&gt; &amp; Portal", html)
            self.assertNotIn("<Segura>", html)
            self.assertNotIn("<Oeste>", html)
            self.assertNotIn("<Atende>", html)

            # Per-city source links rendered for active and planned cards.
            self.assertIn('href="https://sapl.marechalcandidorondon.pr.leg.br/"', html)
            self.assertIn(
                'href="https://camaramercedes.atende.net/transparencia/item/legislacao-municipal"',
                html,
            )
            self.assertIn(
                'href="https://camaranovasantarosa.atende.net/transparencia/item/legislacao-municipal"',
                html,
            )
            self.assertIn(
                'href="https://www.toledo.pr.gov.br/sapl/generico/norma_juridica_pesquisar_form?incluir=0"',
                html,
            )
            self.assertIn(
                'href="https://www.camaracascavel.pr.gov.br/dados-abertos/leis-municipais/"',
                html,
            )
            self.assertIn("SAPL (legado)", html)
            self.assertIn("SAPL / Dados Abertos", html)

            # All city flags are self-hosted local assets under ./assets/flags/.
            flag_srcs = re.findall(r'<img class="city-flag" src="([^"]+)"', html)
            self.assertEqual(len(flag_srcs), 6)
            for src in flag_srcs:
                self.assertTrue(src.startswith("./assets/flags/"), src)
                rel_path = src.split("?", 1)[0].removeprefix("./")
                self.assertTrue((out_dir / rel_path).is_file(), rel_path)

            # Planned cities have no panel links and stay planned even with stray summary.
            self.assertNotIn("mer.lean.caarlos0.dev", html)
            self.assertNotIn("tol.lean.caarlos0.dev", html)
            self.assertIn('data-city="mer"', html)
            self.assertIn('data-city="cac"', html)
            self.assertNotIn("7.777", html)

            # No BrLaw product branding or banned arrow glyphs.
            self.assertNotIn("brlaw", html.lower())
            for ch in "↗→←↖↘↙⇒⇐➜➔➝➞➡":
                self.assertNotIn(ch, html)

            # Emitted hub assets, manifest, icons, social card, and 404 page.
            self.assertTrue((out_dir / "assets" / "styles.css").is_file())
            self.assertTrue((out_dir / "404.html").is_file())
            hub_404 = (out_dir / "404.html").read_text(encoding="utf-8")
            self.assertIn('href="/"', hub_404)
            self.assertIn('href="/apple-touch-icon.png"', hub_404)
            self.assertIn('href="/site.webmanifest"', hub_404)
            favicon_svg = (out_dir / "favicon.svg").read_text(encoding="utf-8")
            self.assertIn("Auditoria formal de legislação municipal", favicon_svg)
            self.assertNotIn("Marechal", favicon_svg)

            _assert_valid_png(self, out_dir / "apple-touch-icon.png", (180, 180))
            _assert_valid_png(self, out_dir / "icon-192.png", (192, 192))
            _assert_valid_png(self, out_dir / "icon-512.png", (512, 512))
            manifest = json.loads(
                (out_dir / "site.webmanifest").read_text(encoding="utf-8")
            )
            self.assertEqual(manifest["start_url"], "/")
            for icon in manifest["icons"]:
                icon_file = out_dir / icon["src"].removeprefix("./")
                self.assertTrue(icon_file.is_file(), icon["src"])

            hub_png = _assert_valid_social_png(self, out_dir / "social-card.png")
            hub_master = (gen_site.SOCIAL_CARDS_DIR / "hub.png").read_bytes()
            mcr_master = (gen_site.SOCIAL_CARDS_DIR / "mcr.png").read_bytes()
            self.assertEqual(hub_png, hub_master)
            self.assertNotEqual(hub_png, mcr_master)

    def test_generate_hub_real_registry_flags_are_vendored_and_static(self) -> None:
        registry = load_registry()
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=0)
            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(out_dir, repo_root=root)

            flags_out = out_dir / "assets" / "flags"
            for slug in registry.order:
                matches = [
                    flags_out / f"{slug}{ext}"
                    for ext in gen_hub.HUB_FLAG_EXTENSIONS
                    if (flags_out / f"{slug}{ext}").is_file()
                ]
                self.assertEqual(len(matches), 1, f"expected 1 flag for {slug}")
                flag_path = matches[0]
                if flag_path.suffix == ".svg":
                    text = flag_path.read_text(encoding="utf-8")
                    root_el = ET.fromstring(text)
                    self.assertTrue(
                        root_el.tag.endswith("}svg") or root_el.tag == "svg"
                    )
                    self.assertTrue(root_el.attrib.get("viewBox"))
                    lower = text.lower()
                    self.assertNotIn("<script", lower)
                    self.assertNotIn("<foreignobject", lower)
                    self.assertIsNone(re.search(r"\bon[a-z]+\s*=", lower))
                    self.assertIsNone(
                        re.search(r'(?:xlink:)?href\s*=\s*["\']https?://', lower)
                    )
                else:
                    raw = flag_path.read_bytes()
                    self.assertEqual(raw[:8], b"\x89PNG\r\n\x1a\n")

    def test_generate_hub_fails_loudly_on_missing_or_ambiguous_flag(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=0)

            empty_flags = root / "empty-flags"
            empty_flags.mkdir()
            with self.assertRaisesRegex(FileNotFoundError, "Missing municipal flag"):
                gen_hub.generate_hub(
                    root / "out-missing", repo_root=root, flags_dir=empty_flags
                )

            dup_flags = self._make_flags_dir(root)
            (dup_flags / "mcr.svg").write_text(
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3 2"/>',
                encoding="utf-8",
            )
            with self.assertRaisesRegex(ValueError, "Ambiguous municipal flag"):
                gen_hub.generate_hub(
                    root / "out-dup", repo_root=root, flags_dir=dup_flags
                )

    def test_generate_hub_fails_loudly_on_missing_active_summary(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "build" / "sites" / "hub"
            with self.assertRaisesRegex(FileNotFoundError, "mcr"):
                gen_hub.generate_hub(out_dir, repo_root=root)

    def test_generate_hub_handles_missing_achados_and_zero_findings(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))
            # mcr has findings but no achados.json -> unavailable.
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=3)
            # alt has 0 findings -> no findings.
            self._write_summary(root, "alt", normas=10, com_texto=0, total_achados=0)

            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(
                out_dir,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            self.assertIn("Verificação no kernel indisponível", html)
            self.assertIn("Sem achados registrados", html)
            self.assertNotIn("Verificada no kernel do Lean 4", html)

    def test_generate_hub_flags_inconsistent_achados_count(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))
            # mcr: achados has 3 verified rows while resumo says total_achados=2.
            self._write_summary(
                root,
                "mcr",
                normas=10,
                com_texto=10,
                total_achados=2,
                achados=[
                    {"id": "1", "evidencia": "kernel_verified"},
                    {"id": "2", "evidencia": "kernel_verified"},
                    {"id": "3", "evidencia": "kernel_verified"},
                ],
            )
            # alt: resumo says 0 findings while achados has 1 row.
            self._write_summary(
                root,
                "alt",
                normas=10,
                com_texto=10,
                total_achados=0,
                achados=[{"id": "1", "evidencia": "structurally_checked"}],
            )

            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(
                out_dir,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            self.assertEqual(html.count("Verificação inconsistente nos artefatos"), 2)
            self.assertNotIn("3 de 2 verificados", html)
            self.assertNotIn("Sem achados registrados", html)

    def test_generate_hub_renders_generalized_animated_pipeline_diagram(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=1)
            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(out_dir, repo_root=root)

            html = (out_dir / "index.html").read_text(encoding="utf-8")
            css = (out_dir / "assets" / "styles.css").read_text(encoding="utf-8")

            section_match = re.search(
                r'<section[^>]*id="como-funciona"[^>]*>(.*?)</section>',
                html,
                flags=re.S,
            )
            self.assertIsNotNone(section_match)
            assert section_match is not None
            como_funciona = section_match.group(1)

            # Generalized source label with zero SAPL wording in the hub diagram section.
            self.assertIn("Sistema da Prefeitura", como_funciona)
            self.assertNotIn("sapl", como_funciona.lower())
            self.assertIn("<figure", como_funciona)
            self.assertIn("<figcaption", como_funciona)

            # Explicit scope limits for both TypeSafe JEV and the Lean 4 kernel.
            como_funciona_norm = " ".join(como_funciona.split())
            self.assertIn("TypeSafe JEV", como_funciona_norm)
            self.assertIn(
                "não constituem prova formal nem comprovam autoria por IA",
                como_funciona_norm,
            )
            self.assertIn("o Lean verifica a proposição codificada", como_funciona_norm)
            self.assertIn("não certifica a fidelidade", como_funciona_norm)
            self.assertIn('id="hub-pipeline-pause"', como_funciona)
            self.assertIn("Pausar animação", como_funciona_norm)

            # Parse both responsive inline SVGs and verify accessibility + graph topology.
            svg_blocks = re.findall(r"<svg\b.*?</svg>", como_funciona, flags=re.S)
            self.assertEqual(len(svg_blocks), 2)
            svg_ns = "{http://www.w3.org/2000/svg}"
            expected_edges = {
                ("sistema", "pdf"),
                ("pdf", "texto"),
                ("texto", "parser"),
                ("parser", "regras"),
                ("regras", "lean"),
                ("lean", "painel"),
                ("sistema", "metadados"),
                ("metadados", "regras"),
                ("texto", "typesafe"),
                ("typesafe", "painel"),
            }
            expected_stage_labels = {
                "sistema": ("Sistema da Prefeitura",),
                "pdf": ("PDF",),
                "metadados": ("Metadados",),
                "texto": ("Texto extraído",),
                "parser": ("Python / Parser",),
                "regras": ("Regras",),
                "lean": ("Lean 4", "decide +kernel"),
                "typesafe": ("TypeSafe JEV", "Triagem heurística"),
                "painel": ("Painel público",),
            }
            seen_figures: set[str] = set()
            for raw_svg in svg_blocks:
                root_el = ET.fromstring(raw_svg)
                self.assertEqual(root_el.attrib.get("role"), "img")
                figure_id = root_el.attrib.get("data-figure", "")
                seen_figures.add(figure_id)

                title_el = root_el.find(f"{svg_ns}title")
                desc_el = root_el.find(f"{svg_ns}desc")
                self.assertIsNotNone(title_el)
                self.assertIsNotNone(desc_el)
                assert title_el is not None and desc_el is not None
                labelled_by = root_el.attrib.get("aria-labelledby", "").split()
                self.assertIn(title_el.attrib.get("id"), labelled_by)
                self.assertIn(desc_el.attrib.get("id"), labelled_by)
                self.assertIn(
                    "Sistema da Prefeitura",
                    " ".join("".join(title_el.itertext()).split()),
                )
                desc_text = " ".join("".join(desc_el.itertext()).split())
                self.assertIn("TypeSafe JEV", desc_text)
                self.assertIn("decide +kernel", desc_text)
                self.assertNotIn("sapl", desc_text.lower())

                edge_elements = [
                    el
                    for el in root_el.iter(f"{svg_ns}path")
                    if "data-from" in el.attrib and "data-to" in el.attrib
                ]
                edges = {
                    (el.attrib["data-from"], el.attrib["data-to"])
                    for el in edge_elements
                }
                self.assertEqual(edges, expected_edges)

                edge_paths = sorted(el.attrib["d"] for el in edge_elements)
                pulse_paths = sorted(
                    el.attrib["d"]
                    for el in root_el.iter(f"{svg_ns}path")
                    if "hp-pulse" in el.attrib.get("class", "").split()
                )
                self.assertEqual(pulse_paths, edge_paths)

                stage_texts: dict[str, str] = {}
                for group in root_el.iter(f"{svg_ns}g"):
                    stage = group.attrib.get("data-stage")
                    if stage:
                        stage_texts[stage] = " ".join("".join(group.itertext()).split())
                self.assertEqual(set(stage_texts), set(expected_stage_labels))
                for stage, labels in expected_stage_labels.items():
                    for label in labels:
                        self.assertIn(
                            label,
                            stage_texts[stage],
                            f"{figure_id} stage {stage!r} missing {label!r}",
                        )

            self.assertEqual(
                seen_figures, {"hub-pipeline-desktop", "hub-pipeline-mobile"}
            )

            # CSS animations must be strictly gated under prefers-reduced-motion: no-preference.
            self.assertIn("@container hub-pipeline", css)
            self.assertIn("@media (prefers-reduced-motion: no-preference)", css)
            self.assertIn("@media (prefers-reduced-motion: reduce)", css)
            self.assertIn("animation-play-state: paused", css)
            no_pref_block = re.search(
                r"@media\s*\(prefers-reduced-motion:\s*no-preference\)\s*\{(.*?)\n\}",
                css,
                flags=re.S,
            )
            self.assertIsNotNone(no_pref_block)
            assert no_pref_block is not None
            self.assertIn("animation: hp-flow", no_pref_block.group(1))
            outside_no_pref = css[: no_pref_block.start()] + css[no_pref_block.end() :]
            self.assertNotIn("animation:", outside_no_pref)

    def test_site_clears_stale_catalog_assets_and_renders_city_pipeline_example(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            alt_city = load_city("alt", path=reg_path)

            out_dir = root / "docs"
            (out_dir / "search").mkdir(parents=True)
            (out_dir / "txt").mkdir(parents=True)
            (out_dir / "laws.json").write_text("[]", encoding="utf-8")
            (out_dir / "search" / "00.json").write_text("{}", encoding="utf-8")
            (out_dir / "txt" / "2020.json").write_text("{}", encoding="utf-8")

            res_dir = root / "resultados" / "alt"
            res_dir.mkdir(parents=True)
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "normas_no_catalogo": 1,
                        "normas_com_texto": 1,
                        "total_achados": 1,
                    }
                ),
                encoding="utf-8",
            )
            (res_dir / "achados.json").write_text(
                json.dumps(
                    [
                        {
                            "id": "alt-date-1",
                            "categoria": "data_impossivel",
                            "grau": "certo",
                            "norma_origem": "LO 42/2020",
                            "url_origem": "https://sapl.alt.pr.leg.br/norma/777",
                            "detalhe": "Data inexistente: 30/02/2020",
                            "trecho": "em 30 de fevereiro de 2020",
                            "evidencia": "kernel_verified",
                            "evidencias": [
                                {
                                    "papel": "data_citada",
                                    "tipo_fonte": "texto_extraido",
                                    "source_id": 777,
                                    "trecho_exato": "30 de fevereiro de 2020",
                                    "linha_inicio": 17,
                                    "linha_fim": 17,
                                }
                            ],
                        }
                    ]
                ),
                encoding="utf-8",
            )

            gen_site.generate_site(
                res_dir,
                out_dir / "index.html",
                data_dir=root / "data" / "alt",
                city=alt_city,
                repo_root=root,
            )

            # Stale catalog assets from a previous city build must be cleared.
            self.assertFalse((out_dir / "laws.json").exists())
            self.assertFalse((out_dir / "search").exists())
            self.assertFalse((out_dir / "txt").exists())

            # Pipeline example uses the city's own finding, not MCR's LO 2157/1989.
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            self.assertIn("LO 42/2020", html)
            self.assertIn("linha 17 do texto extraído", html)
            self.assertIn("30 de fevereiro de 2020", html)
            self.assertIn("fevereiro não tem dia 30.", html)
            self.assertIn('href="https://sapl.alt.example/norma/777"', html)
            self.assertNotIn("sapl.alt.pr.leg.br", html)
            self.assertNotIn("LO 2157/1989", html)
            self.assertNotIn("linha 145", html)

    def test_same_origin_rejects_ambiguous_authority_urls(self) -> None:
        base = "https://sapl.alt.pr.leg.br"
        self.assertTrue(
            gen_site._same_origin("https://sapl.alt.pr.leg.br/norma/1", base)
        )
        self.assertFalse(
            gen_site._same_origin(
                r"https://sapl.alt.pr.leg.br\@evil.example/norma/1", base
            )
        )
        self.assertFalse(
            gen_site._same_origin(
                "https://sapl.alt.pr.leg.br@evil.example/norma/1", base
            )
        )
        self.assertFalse(
            gen_site._same_origin("https://sapl.alt.pr.leg.br\n/norma/1", base)
        )

    def test_footer_mailto_feedback_links_cover_hub_and_all_city_pages(self) -> None:
        class _FooterLinksParser(HTMLParser):
            def __init__(self) -> None:
                super().__init__()
                self._in_footer = 0
                self._cur_href: str | None = None
                self._cur_text: list[str] = []
                self.links: list[tuple[str, str]] = []

            def handle_starttag(
                self, tag: str, attrs: list[tuple[str, str | None]]
            ) -> None:
                if tag == "footer":
                    self._in_footer += 1
                elif self._in_footer and tag == "a":
                    self._cur_href = dict(attrs).get("href") or ""
                    self._cur_text = []

            def handle_endtag(self, tag: str) -> None:
                if tag == "a" and self._cur_href is not None:
                    text = " ".join("".join(self._cur_text).split())
                    self.links.append((self._cur_href, text))
                    self._cur_href = None
                    self._cur_text = []
                elif tag == "footer" and self._in_footer:
                    self._in_footer -= 1

            def handle_data(self, data: str) -> None:
                if self._cur_href is not None:
                    self._cur_text.append(data)

        def _footer_feedback_hrefs(html: str) -> list[str]:
            parser = _FooterLinksParser()
            parser.feed(html)
            return [
                href
                for href, text in parser.links
                if text == "Reportar problemas ou sugestões"
            ]

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                REGISTRY_TEXT + "\n" + _alt_city_toml(name="Cidade <Segura> & Cia"),
                encoding="utf-8",
            )
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "alt", normas=5, com_texto=5, total_achados=0)

            hub_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(
                hub_dir,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )

            expected_hub_href = (
                "mailto:carlos+lean@becker.software"
                "?subject=Problemas%20ou%20sugest%C3%B5es%20-%20Hub"
            )
            for rel_page in ("index.html", "404.html"):
                with self.subTest(page=f"hub/{rel_page}"):
                    page_html = (hub_dir / rel_page).read_text(encoding="utf-8")
                    self.assertEqual(
                        _footer_feedback_hrefs(page_html), [expected_hub_href]
                    )

            city_cases = (
                (
                    "mcr",
                    "mailto:carlos+lean@becker.software"
                    "?subject=Problemas%20ou%20sugest%C3%B5es%20-%20"
                    "Marechal%20C%C3%A2ndido%20Rondon",
                ),
                (
                    "alt",
                    "mailto:carlos+lean@becker.software"
                    "?subject=Problemas%20ou%20sugest%C3%B5es%20-%20"
                    "Cidade%20%3CSegura%3E%20%26%20Cia",
                ),
            )
            seen_hrefs = {expected_hub_href}
            for slug, expected_city_href in city_cases:
                city = load_city(slug, path=reg_path)
                res_dir = root / "resultados" / slug
                (res_dir / "achados.json").write_text("[]", encoding="utf-8")
                city_dir = root / "build" / "sites" / slug
                gen_site.generate_site(
                    res_dir,
                    city_dir / "index.html",
                    city=city,
                    repo_root=root,
                )
                seen_hrefs.add(expected_city_href)
                city_pages = [
                    "index.html",
                    *(
                        f"{route}/index.html"
                        for route in gen_site.SITE_ROUTE_ENTRYPOINTS
                    ),
                    "404.html",
                ]
                for rel_page in city_pages:
                    with self.subTest(page=f"{slug}/{rel_page}"):
                        page_html = (city_dir / rel_page).read_text(encoding="utf-8")
                        self.assertEqual(
                            _footer_feedback_hrefs(page_html), [expected_city_href]
                        )

            self.assertEqual(len(seen_hrefs), 3)


if __name__ == "__main__":
    unittest.main()
