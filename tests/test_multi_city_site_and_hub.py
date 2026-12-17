"""Tests for multi-city static site builds, CityRegistry, and lean.caarlos0.dev hub."""

from __future__ import annotations

import contextlib
import hashlib
import io
import json
import re
import shutil
import struct
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET
from html.parser import HTMLParser
from pathlib import Path
from unittest import mock

from scripts import city_config, gen_hub, gen_site, site_footer
from scripts.city_config import load_city, load_registry
from scripts.sources.sapl import save_catalog
from tests._fixtures import (
    _HeadParser,
    _load_generated_site,
    _make_meta,
    _strip_noscript,
)
from tests.test_invariants import _BANNED_ARROW_RE


def _planned_city_toml(
    *,
    slug: str = "tol",
    name: str = "Toledo",
    ibge: int = 4127700,
    source_label: str = "SAPL (legado)",
    source_url: str = "https://www.toledo.pr.gov.br/sapl/generico/norma_juridica_pesquisar_form?incluir=0",
) -> str:
    return (
        f"[cities.{slug}]\n"
        'status = "planned"\n'
        f'name = "{name}"\n'
        'uf = "PR"\n'
        f"ibge = {ibge}\n"
        f'source_label = "{source_label}"\n'
        f'source_url = "{source_url}"\n'
    )


REGISTRY_TEXT = city_config.REGISTRY_PATH.read_text(encoding="utf-8")
SINGLE_ACTIVE_REGISTRY_TEXT = (
    REGISTRY_TEXT[: REGISTRY_TEXT.index("[cities.gua]")] + "\n" + _planned_city_toml()
)

_SHARED_PIPELINE_EXPECTED_EDGES = {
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

_SHARED_PIPELINE_EXPECTED_STAGE_LABELS = {
    "sistema": ("Sistema da Prefeitura",),
    "pdf": ("PDF",),
    "metadados": ("Metadados",),
    "texto": ("Texto extraído",),
    "parser": ("Python / Parser",),
    "regras": ("Regras",),
    "lean": ("Lean 4", "decide +kernel"),
    "typesafe": ("TypeSafe JEV", "Detecta probabilidade de escrita por IA"),
    "painel": ("Painel público",),
}

_SHARED_PIPELINE_STAGE_CARD_CLASS = {
    "sistema": "hp-card-source",
    "metadados": "hp-card-meta",
    "lean": "hp-card-kernel",
    "typesafe": "hp-card-triage",
    "painel": "hp-card-panel",
}


def assert_shared_pipeline_diagram(
    test_case: unittest.TestCase, section_html: str
) -> None:
    """Validate the shared CSS-only animated pipeline HTML and both inline SVGs."""
    test_case.assertIn('<div class="pipeline-diagram">', section_html)
    test_case.assertIn('<figure class="pipeline-figure">', section_html)
    test_case.assertIn('<figcaption class="pipeline-caption">', section_html)
    test_case.assertNotIn("atalho direto", section_html.lower())
    caption_match = re.search(
        r'<figcaption class="pipeline-caption">(.*?)</figcaption>',
        section_html,
        flags=re.S,
    )
    test_case.assertIsNotNone(caption_match)
    assert caption_match is not None
    test_case.assertNotIn("atalho", caption_match.group(1).lower())
    for removed_control in (
        'id="pipeline-pause"',
        "pipeline-pause-input",
        "pipeline-toolbar",
        "pipeline-pause-label",
        "pipeline-pause-box",
        "Pausar animação",
    ):
        test_case.assertNotIn(removed_control, section_html)
    test_case.assertNotRegex(section_html, r"<input\b")
    test_case.assertIsNone(_BANNED_ARROW_RE.search(section_html))

    svg_blocks = re.findall(r"<svg\b.*?</svg>", section_html, flags=re.S)
    test_case.assertEqual(len(svg_blocks), 2)
    svg_ns = "{http://www.w3.org/2000/svg}"
    seen_figures: list[str] = []
    global_ids: set[str] = set()

    for raw_svg in svg_blocks:
        test_case.assertNotRegex(raw_svg, r"(?:fill|stroke)\s*=\s*['\"]#")
        test_case.assertNotIn("<style", raw_svg)
        test_case.assertNotRegex(raw_svg, r'class="[^"]*\bpl-')
        test_case.assertNotIn("atalho", raw_svg.lower())
        test_case.assertNotIn("texto da norma", raw_svg.lower())
        test_case.assertNotIn("fora do kernel", raw_svg.lower())
        for removed_cls in ("hp-legend", "hp-zone-label", "hp-branch-note"):
            test_case.assertNotIn(removed_cls, raw_svg)

        root_el = ET.fromstring(raw_svg)
        test_case.assertEqual(root_el.attrib.get("role"), "img")
        figure_id = root_el.attrib.get("data-figure", "")
        seen_figures.append(figure_id)
        layout = "desktop" if figure_id == "pipeline-desktop" else "mobile"
        expected_viewbox = "0 0 960 668" if layout == "desktop" else "0 0 360 760"
        test_case.assertEqual(root_el.attrib.get("viewBox"), expected_viewbox)

        local_ids = [el.attrib["id"] for el in root_el.iter() if el.attrib.get("id")]
        test_case.assertEqual(len(local_ids), len(set(local_ids)))
        local_id_set = set(local_ids)
        test_case.assertTrue(
            global_ids.isdisjoint(local_id_set),
            f"Duplicate SVG IDs across layouts: {global_ids & local_id_set}",
        )
        global_ids.update(local_id_set)

        title_el = root_el.find(f"{svg_ns}title")
        desc_el = root_el.find(f"{svg_ns}desc")
        test_case.assertIsNotNone(title_el)
        test_case.assertIsNotNone(desc_el)
        assert title_el is not None and desc_el is not None
        labelled_by = root_el.attrib.get("aria-labelledby", "").split()
        test_case.assertIn(title_el.attrib.get("id"), labelled_by)
        test_case.assertIn(desc_el.attrib.get("id"), labelled_by)
        for ref_id in labelled_by:
            test_case.assertIn(ref_id, local_id_set)
        test_case.assertIn(
            "Sistema da Prefeitura",
            " ".join("".join(title_el.itertext()).split()),
        )
        desc_text = " ".join("".join(desc_el.itertext()).split())
        test_case.assertIn("metadados que seguem direto para as regras", desc_text)
        test_case.assertIn("TypeSafe JEV", desc_text)
        test_case.assertIn("decide +kernel", desc_text)
        test_case.assertIn("sem certificar a fidelidade", desc_text)
        test_case.assertIn("não constitui prova formal", desc_text)
        test_case.assertNotIn("sapl", desc_text.lower())

        marker_ids = {
            el.attrib["id"]
            for el in root_el.iter(f"{svg_ns}marker")
            if el.attrib.get("id")
        }
        expected_arrow = f"hp-{layout}-arrow"
        expected_triage_arrow = f"hp-{layout}-triage-arrow"
        test_case.assertIn(expected_arrow, marker_ids)
        test_case.assertIn(expected_triage_arrow, marker_ids)

        edge_elements = [
            el
            for el in root_el.iter(f"{svg_ns}path")
            if "data-from" in el.attrib and "data-to" in el.attrib
        ]
        edges = {(el.attrib["data-from"], el.attrib["data-to"]) for el in edge_elements}
        test_case.assertEqual(edges, _SHARED_PIPELINE_EXPECTED_EDGES)
        for edge_el in edge_elements:
            marker_ref = edge_el.attrib.get("marker-end", "")
            ref_match = re.fullmatch(r"url\(#([^)]+)\)", marker_ref)
            test_case.assertIsNotNone(ref_match, f"Invalid marker-end: {marker_ref!r}")
            assert ref_match is not None
            test_case.assertIn(ref_match.group(1), marker_ids)
            edge_classes = set(edge_el.attrib.get("class", "").split())
            if "hp-edge-triage" in edge_classes:
                test_case.assertEqual(ref_match.group(1), expected_triage_arrow)
            else:
                test_case.assertEqual(ref_match.group(1), expected_arrow)

        edge_paths = sorted(el.attrib["d"] for el in edge_elements)
        pulse_elements = [
            el
            for el in root_el.iter(f"{svg_ns}path")
            if "hp-pulse" in el.attrib.get("class", "").split()
        ]
        test_case.assertEqual(
            sorted(el.attrib["d"] for el in pulse_elements), edge_paths
        )
        for pulse_el in pulse_elements:
            test_case.assertEqual(pulse_el.attrib.get("aria-hidden"), "true")
            test_case.assertEqual(pulse_el.attrib.get("pathLength"), "100")

        ring_elements = [
            el
            for el in root_el.iter(f"{svg_ns}rect")
            if "hp-kernel-ring" in el.attrib.get("class", "").split()
        ]
        test_case.assertEqual(len(ring_elements), 1)
        test_case.assertEqual(ring_elements[0].attrib.get("aria-hidden"), "true")

        stage_rects = {
            el.attrib["data-stage"]: set(el.attrib.get("class", "").split())
            for el in root_el.iter(f"{svg_ns}rect")
            if el.attrib.get("data-stage")
        }
        test_case.assertEqual(
            set(stage_rects), set(_SHARED_PIPELINE_EXPECTED_STAGE_LABELS)
        )
        for stage, expected_cls in _SHARED_PIPELINE_STAGE_CARD_CLASS.items():
            test_case.assertIn(expected_cls, stage_rects[stage])

        stage_texts: dict[str, str] = {}
        for group in root_el.iter(f"{svg_ns}g"):
            stage = group.attrib.get("data-stage")
            if stage:
                stage_texts[stage] = " ".join("".join(group.itertext()).split())
        test_case.assertEqual(
            set(stage_texts), set(_SHARED_PIPELINE_EXPECTED_STAGE_LABELS)
        )
        for stage, labels in _SHARED_PIPELINE_EXPECTED_STAGE_LABELS.items():
            for label in labels:
                test_case.assertIn(
                    label,
                    stage_texts[stage],
                    f"{figure_id} stage {stage!r} missing {label!r}",
                )
        test_case.assertNotIn("Triagem heurística", stage_texts["typesafe"])

        kicker_texts: list[str] = []
        for text_el in root_el.iter(f"{svg_ns}text"):
            text_value = " ".join("".join(text_el.itertext()).split())
            if "hp-kicker" in text_el.attrib.get("class", "").split():
                kicker_texts.append(text_value)
            test_case.assertNotRegex(
                text_value,
                r"\b0[1-5]\s*·",
                f"{figure_id} must not include numbered phase label: {text_value!r}",
            )
        test_case.assertEqual(kicker_texts, ["FLUXO DE AUDITORIA"])

    test_case.assertEqual(seen_figures, ["pipeline-desktop", "pipeline-mobile"])


def assert_shared_pipeline_css(
    test_case: unittest.TestCase, css: str, *, allow_other_animations: bool
) -> None:
    """Validate shared pipeline layout, token mapping, and strict motion gating."""
    container_match = re.search(
        r"@container\s+pipeline-diagram\s*\(min-width:\s*680px\)\s*\{((?:[^{}]|\{[^}]*\})*)\}",
        css,
        flags=re.S,
    )
    test_case.assertIsNotNone(container_match)
    assert container_match is not None
    container_body = container_match.group(1)
    test_case.assertRegex(
        container_body, r"\.pipeline-svg-desktop\s*\{[^}]*display:\s*block"
    )
    test_case.assertRegex(
        container_body, r"\.pipeline-svg-mobile\s*\{[^}]*display:\s*none"
    )

    # No stale/orphan pipeline selectors from either old implementation.
    for stale_token in (
        "@container home-pipeline",
        "@container hub-pipeline",
        ".home-pipeline-svg",
        ".home-pipeline-caption",
        ".pl-divider",
        ".pl-card",
        ".pl-edge",
        ".pl-signal",
        ".pl-kernel-glow",
        ".pl-bg",
        ".pl-frame",
        ".pl-bypass-label",
        ".pipeline-pause-input",
        ".pipeline-toolbar",
        ".pipeline-pause-label",
        ".pipeline-pause-box",
        ".hp-legend",
        ".hp-legend-line",
        ".hp-legend-text",
        ".hp-zone-label",
        ".hp-branch-note",
        ".hp-triage-ink",
    ):
        test_case.assertNotIn(stale_token, css)

    # Shared pipeline rules use canonical shared.css tokens rather than hardcoded hex colors.
    pipeline_css_start = css.index(".pipeline-diagram {")
    pipeline_css = css[pipeline_css_start:]
    for expected_token in (
        "var(--surface-subtle)",
        "var(--text)",
        "var(--text-secondary)",
        "var(--accent)",
        "var(--pos)",
        "var(--warn)",
        "var(--warn-bg)",
    ):
        test_case.assertIn(expected_token, pipeline_css)
    test_case.assertNotRegex(pipeline_css, r"#[0-9a-fA-F]{3,8}\b")
    test_case.assertIn(".hp-kicker", pipeline_css)
    test_case.assertNotIn("animation-play-state", pipeline_css)

    # Strict prefers-reduced-motion gating.
    test_case.assertIn("@media (prefers-reduced-motion: no-preference)", pipeline_css)
    test_case.assertIn("@media (prefers-reduced-motion: reduce)", pipeline_css)
    no_pref_match = re.search(
        r"@media\s*\(prefers-reduced-motion:\s*no-preference\)\s*\{(.*?)\n\}",
        pipeline_css,
        flags=re.S,
    )
    test_case.assertIsNotNone(no_pref_match)
    assert no_pref_match is not None
    no_pref_body = no_pref_match.group(1)
    for required in (
        "animation: hp-flow",
        "animation: hp-kernel-halo",
        "animation: hp-kernel-card",
        "animation: hp-panel-arrive",
        "animation: hp-dot-beat",
    ):
        test_case.assertIn(required, no_pref_body)

    outside_no_pref_pipeline = (
        pipeline_css[: no_pref_match.start()] + pipeline_css[no_pref_match.end() :]
    )
    test_case.assertNotIn("animation:", outside_no_pref_pipeline)
    if not allow_other_animations:
        full_outside = (
            css[: pipeline_css_start + no_pref_match.start()]
            + css[pipeline_css_start + no_pref_match.end() :]
        )
        test_case.assertNotIn("animation:", full_outside)

    reduce_match = re.search(
        r"@media\s*\(prefers-reduced-motion:\s*reduce\)\s*\{((?:[^{}]|\{[^}]*\})*)\}",
        pipeline_css,
        flags=re.S,
    )
    test_case.assertIsNotNone(reduce_match)
    assert reduce_match is not None
    reduce_body = reduce_match.group(1)
    for hidden_sel in (
        ".hp-pulse",
        ".hp-kernel-ring",
    ):
        test_case.assertIn(hidden_sel, reduce_body)
    test_case.assertIn("display: none", reduce_body)


def _alt_city_toml(
    *,
    slug: str = "alt",
    name: str = "Cidade Alternativa",
    ibge: int = 4199999,
    repo_url: str | None = None,
) -> str:
    mcr_section = REGISTRY_TEXT[
        REGISTRY_TEXT.index("[cities.mcr]") : REGISTRY_TEXT.index("[cities.gua]")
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


class _CitySwitcherParser(HTMLParser):
    """Parse <details class="city-switcher"> inside <nav class="nav-pill">."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.in_nav = False
        self.nav_depth = 0
        self.saw_nav_links = False
        self.in_nav_links = False
        self.nav_links_depth = 0
        self.nav_links: list[dict[str, str]] = []
        self._current_nav_link: dict[str, object] | None = None
        self.switcher_before_nav_links = False
        self.switcher_count = 0
        self.in_switcher = False
        self.switcher_depth = 0
        self.in_summary = False
        self.summary_text_parts: list[str] = []
        self.summary_imgs: list[dict[str, str]] = []
        self.summary_interactive_tags: list[str] = []
        self.list_attrs: dict[str, str] | None = None
        self.in_list = False
        self.items: list[dict[str, object]] = []
        self._current_item: dict[str, object] | None = None

    @staticmethod
    def _attr_map(attrs: list[tuple[str, str | None]]) -> dict[str, str]:
        return {k: (v or "") for k, v in attrs}

    @staticmethod
    def _has_class(attr_map: dict[str, str], cls: str) -> bool:
        return cls in attr_map.get("class", "").split()

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        attr_map = self._attr_map(attrs)
        if tag == "nav" and self._has_class(attr_map, "nav-pill"):
            self.in_nav = True
            self.nav_depth = 1
            return
        if not self.in_nav:
            return
        if tag not in {"img", "br", "hr", "input", "meta", "link"}:
            self.nav_depth += 1

        if (
            tag == "div"
            and self._has_class(attr_map, "nav-links")
            and not self.in_switcher
        ):
            self.saw_nav_links = True
            self.in_nav_links = True
            self.nav_links_depth = 1
            return

        if self.in_nav_links:
            if tag not in {"img", "br", "hr", "input", "meta", "link"}:
                self.nav_links_depth += 1
            if tag == "a":
                self._current_nav_link = {"attrs": attr_map, "text_parts": []}
            return

        if tag == "details" and self._has_class(attr_map, "city-switcher"):
            self.switcher_count += 1
            if not self.saw_nav_links:
                self.switcher_before_nav_links = True
            self.in_switcher = True
            self.switcher_depth = 1
            return

        if not self.in_switcher:
            return
        if tag not in {"img", "br", "hr", "input", "meta", "link"}:
            self.switcher_depth += 1

        if tag == "summary" and self._has_class(attr_map, "city-switcher-trigger"):
            self.in_summary = True
            return
        if self.in_summary:
            if tag == "img":
                self.summary_imgs.append(attr_map)
            if tag in {"a", "button"} or "tabindex" in attr_map:
                self.summary_interactive_tags.append(tag)
            return

        if tag == "ul" and self._has_class(attr_map, "city-switcher-list"):
            self.in_list = True
            self.list_attrs = attr_map
            return
        if not self.in_list:
            return
        if tag == "li":
            self._current_item = {
                "li_attrs": attr_map,
                "links": [],
                "spans": [],
                "imgs": [],
                "buttons": [],
                "tabindexes": [],
                "text_parts": [],
            }
            if "tabindex" in attr_map:
                self._current_item["tabindexes"].append(attr_map["tabindex"])
            return
        if self._current_item is not None:
            if "tabindex" in attr_map:
                self._current_item["tabindexes"].append(attr_map["tabindex"])
            if tag == "a":
                self._current_item["links"].append(attr_map)
            elif tag == "span":
                self._current_item["spans"].append(attr_map)
            elif tag == "img":
                self._current_item["imgs"].append(attr_map)
            elif tag == "button":
                self._current_item["buttons"].append(attr_map)

    def handle_endtag(self, tag: str) -> None:
        if not self.in_nav or tag in {"img", "br", "hr", "input", "meta", "link"}:
            return
        if self.in_nav_links:
            if tag == "a" and self._current_nav_link is not None:
                entry = dict(self._current_nav_link["attrs"])
                entry["text"] = " ".join(
                    "".join(self._current_nav_link["text_parts"]).split()
                )
                self.nav_links.append(entry)
                self._current_nav_link = None
            self.nav_links_depth -= 1
            if self.nav_links_depth <= 0:
                self.in_nav_links = False
        if self.in_switcher:
            if tag == "summary" and self.in_summary:
                self.in_summary = False
            elif tag == "li" and self._current_item is not None:
                self._current_item["text"] = " ".join(
                    "".join(self._current_item["text_parts"]).split()
                )
                self.items.append(self._current_item)
                self._current_item = None
            elif tag == "ul" and self.in_list:
                self.in_list = False
            self.switcher_depth -= 1
            if self.switcher_depth <= 0:
                self.in_switcher = False
        self.nav_depth -= 1
        if self.nav_depth <= 0:
            self.in_nav = False

    def handle_data(self, data: str) -> None:
        if self.in_summary:
            self.summary_text_parts.append(data)
        elif self._current_item is not None:
            self._current_item["text_parts"].append(data)
        elif self._current_nav_link is not None:
            self._current_nav_link["text_parts"].append(data)

    @property
    def summary_text(self) -> str:
        return " ".join("".join(self.summary_text_parts).split())


class TestCityRegistryAndMultiCitySite(unittest.TestCase):
    def test_load_registry_exposes_active_and_planned_metadata(self) -> None:
        registry = load_registry()
        self.assertEqual(registry.default_city, "mcr")
        self.assertEqual(
            tuple(registry.active.keys()),
            (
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
            ),
        )
        self.assertEqual(
            tuple(registry.planned.keys()),
            (),
        )
        self.assertEqual(
            registry.order,
            (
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
            ),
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
                (
                    "gua",
                    "Guaíra",
                    "PR",
                    4108809,
                    "SAPL",
                    "https://sapl.guaira.pr.leg.br/",
                ),
                (
                    "sth",
                    "Santa Helena",
                    "PR",
                    4123501,
                    "SAPL",
                    "https://sapl.santahelena.pr.leg.br/",
                ),
                (
                    "mer",
                    "Mercedes",
                    "PR",
                    4115853,
                    "Prefeitura de Mercedes + SAPL da Câmara",
                    "https://www.mercedes.pr.gov.br/legislacao.php",
                ),
                (
                    "ero",
                    "Entre Rios do Oeste",
                    "PR",
                    4107538,
                    "SAPL",
                    "https://sapl.entreriosdooeste.pr.leg.br/",
                ),
                (
                    "nsr",
                    "Nova Santa Rosa",
                    "PR",
                    4117222,
                    "Prefeitura de Nova Santa Rosa",
                    "https://novasantarosa.pr.gov.br/legislacao/leis/",
                ),
                (
                    "tol",
                    "Toledo",
                    "PR",
                    4127700,
                    "SAPL",
                    "https://sapl.toledo.pr.leg.br/",
                ),
                (
                    "cac",
                    "Cascavel",
                    "PR",
                    4104808,
                    "SAPL",
                    "https://sapl.cascavel.pr.leg.br/",
                ),
                (
                    "mis",
                    "Missal",
                    "PR",
                    4116059,
                    "SAPL da Câmara (cobertura parcial)",
                    "https://sapl.missal.pr.leg.br/",
                ),
                (
                    "foz",
                    "Foz do Iguaçu",
                    "PR",
                    4108304,
                    "SAPL",
                    "https://sapl.fozdoiguacu.pr.leg.br/",
                ),
                (
                    "pbg",
                    "Pato Bragado",
                    "PR",
                    4118451,
                    "Câmara de Pato Bragado (cobertura parcial)",
                    "https://camarapatobragado.atende.net/",
                ),
                (
                    "ido",
                    "Iporã do Oeste",
                    "SC",
                    4207650,
                    "DOM/SC e Câmara de Iporã do Oeste (cobertura parcial)",
                    "https://edicao.dom.sc.gov.br/?r=site/munView&id=102",
                ),
            ],
        )
        self.assertEqual(registry.planned_cities(), ())

    def test_load_registry_rejects_reserved_hub_slug_and_bad_planned_metadata(
        self,
    ) -> None:
        base_registry = (
            REGISTRY_TEXT
            + "\n"
            + _planned_city_toml(slug="pln", name="Planejada", ibge=4199998)
        )
        cases = (
            (
                "[cities.pln]",
                "[cities.hub]",
                "Reserved city slug",
            ),
            (
                'name = "Planejada"\n',
                "",
                "Missing fields: \\['name'\\]",
            ),
            (
                'name = "Planejada"\nuf = "PR"',
                'name = "Planejada"\nuf = "pr"',
                "Invalid UF",
            ),
        )
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "cities.toml"
            for old, new, err in cases:
                with self.subTest(err=err):
                    path.write_text(
                        base_registry.replace(old, new, 1), encoding="utf-8"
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
                SINGLE_ACTIVE_REGISTRY_TEXT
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

            # Zero hardcoded MCR strings outside the shared registry switcher.
            html_without_switcher = re.sub(
                r'<details class="city-switcher">.*?</details>', "", html, flags=re.S
            )
            favicon_text = (out_dir / "favicon.svg").read_text(encoding="utf-8")
            for label, text in (
                ("html", html_without_switcher),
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
                SINGLE_ACTIVE_REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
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
                SINGLE_ACTIVE_REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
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
                self.assertFalse((root / "build" / "sites" / "tol").exists())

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

    def _parse_city_switcher(self, html: str) -> _CitySwitcherParser:
        self.assertNotIn("nav-city-flag", html)
        match = re.search(
            r'<details class="city-switcher">.*?</details>', html, flags=re.S
        )
        self.assertIsNotNone(match)
        assert match is not None
        switcher_html = match.group(0)
        self.assertNotIn("brlaw", switcher_html.lower())
        self.assertIsNone(_BANNED_ARROW_RE.search(switcher_html))
        parser = _CitySwitcherParser()
        parser.feed(html)
        self.assertEqual(parser.switcher_count, 1)
        self.assertTrue(parser.switcher_before_nav_links)
        self.assertEqual(parser.summary_interactive_tags, [])
        self.assertIsNotNone(parser.list_attrs)
        assert parser.list_attrs is not None
        self.assertEqual(parser.list_attrs.get("aria-label"), "Todas as cidades")
        return parser

    @staticmethod
    def _flag_hash(path: Path) -> str:
        return hashlib.sha256(path.read_bytes()).hexdigest()[:8]

    def _assert_flag_img(self, img: dict[str, str], expected_src: str) -> None:
        self.assertEqual(img.get("class"), "city-switcher-flag")
        self.assertEqual(img.get("src"), expected_src)
        self.assertEqual(img.get("alt"), "")
        self.assertEqual(img.get("aria-hidden"), "true")
        self.assertEqual(img.get("width"), "24")
        self.assertEqual(img.get("height"), "16")

    def test_generate_site_renders_city_switcher_on_all_five_routes_and_isolated_bundle(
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

            expected_files = [
                "cac.svg",
                "ero.png",
                "foz.svg",
                "gua.png",
                "ido.png",
                "mcr.png",
                "mer.png",
                "mis.png",
                "nsr.svg",
                "pbg.png",
                "sth.svg",
                "tol.png",
            ]
            emitted_flags = sorted(
                p.name for p in (out_dir / "assets" / "flags").iterdir()
            )
            self.assertEqual(emitted_flags, expected_files)
            flag_hashes: dict[str, str] = {}
            for filename in expected_files:
                src_path = gen_site.CITY_FLAGS_DIR / filename
                self.assertEqual(
                    (out_dir / "assets" / "flags" / filename).read_bytes(),
                    src_path.read_bytes(),
                )
                flag_hashes[filename] = self._flag_hash(src_path)

            site = _load_generated_site(out_index)
            self.assertNotIn("flags", json.dumps(site["asset_urls"]))

            route_cases = (
                ("root", site["html"], "./"),
                *(
                    (
                        route,
                        (out_dir / route / "index.html").read_text(encoding="utf-8"),
                        "../",
                    )
                    for route in gen_site.SITE_ROUTE_ENTRYPOINTS
                ),
            )
            for label, route_html, asset_prefix in route_cases:
                with self.subTest(route=label):
                    switcher = self._parse_city_switcher(route_html)
                    self.assertEqual(switcher.summary_text, "Marechal Cândido Rondon")
                    self.assertEqual(len(switcher.summary_imgs), 1)
                    self._assert_flag_img(
                        switcher.summary_imgs[0],
                        f"{asset_prefix}assets/flags/mcr.png?v={flag_hashes['mcr.png']}",
                    )
                    self.assertEqual(len(switcher.items), 13)

                    # 0: hub link
                    hub_item = switcher.items[0]
                    self.assertEqual(hub_item["text"], "Portal")
                    self.assertEqual(len(hub_item["links"]), 1)
                    self.assertEqual(
                        hub_item["links"][0].get("href"), "https://lean.caarlos0.dev/"
                    )
                    self.assertNotIn("aria-current", hub_item["links"][0])

                    # 1: active current city (mcr)
                    mcr_item = switcher.items[1]
                    self.assertEqual(mcr_item["text"], "Marechal Cândido Rondon")
                    self.assertEqual(len(mcr_item["links"]), 1)
                    self.assertEqual(
                        mcr_item["links"][0].get("href"),
                        "https://mcr.lean.caarlos0.dev/",
                    )
                    self.assertEqual(mcr_item["links"][0].get("aria-current"), "true")
                    self.assertEqual(len(mcr_item["imgs"]), 1)
                    self._assert_flag_img(
                        mcr_item["imgs"][0],
                        f"{asset_prefix}assets/flags/mcr.png?v={flag_hashes['mcr.png']}",
                    )

                    # 2: other active city (gua)
                    gua_item = switcher.items[2]
                    self.assertEqual(gua_item["text"], "Guaíra")
                    self.assertEqual(len(gua_item["links"]), 1)
                    self.assertEqual(
                        gua_item["links"][0].get("href"),
                        "https://gua.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", gua_item["links"][0])
                    self.assertEqual(len(gua_item["imgs"]), 1)
                    self._assert_flag_img(
                        gua_item["imgs"][0],
                        f"{asset_prefix}assets/flags/gua.png?v={flag_hashes['gua.png']}",
                    )

                    # 3: other active city (sth)
                    sth_item = switcher.items[3]
                    self.assertEqual(sth_item["text"], "Santa Helena")
                    self.assertEqual(len(sth_item["links"]), 1)
                    self.assertEqual(
                        sth_item["links"][0].get("href"),
                        "https://sth.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", sth_item["links"][0])
                    self.assertEqual(len(sth_item["imgs"]), 1)
                    self._assert_flag_img(
                        sth_item["imgs"][0],
                        f"{asset_prefix}assets/flags/sth.svg?v={flag_hashes['sth.svg']}",
                    )

                    # 4: other active city (mer)
                    mer_item = switcher.items[4]
                    self.assertEqual(mer_item["text"], "Mercedes")
                    self.assertEqual(len(mer_item["links"]), 1)
                    self.assertEqual(
                        mer_item["links"][0].get("href"),
                        "https://mer.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", mer_item["links"][0])
                    self.assertEqual(len(mer_item["imgs"]), 1)
                    self._assert_flag_img(
                        mer_item["imgs"][0],
                        f"{asset_prefix}assets/flags/mer.png?v={flag_hashes['mer.png']}",
                    )

                    # 5: other active city (ero)
                    ero_item = switcher.items[5]
                    self.assertEqual(ero_item["text"], "Entre Rios do Oeste")
                    self.assertEqual(len(ero_item["links"]), 1)
                    self.assertEqual(
                        ero_item["links"][0].get("href"),
                        "https://ero.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", ero_item["links"][0])
                    self.assertEqual(len(ero_item["imgs"]), 1)
                    self._assert_flag_img(
                        ero_item["imgs"][0],
                        f"{asset_prefix}assets/flags/ero.png?v={flag_hashes['ero.png']}",
                    )

                    # 6: other active city (nsr)
                    nsr_item = switcher.items[6]
                    self.assertEqual(nsr_item["text"], "Nova Santa Rosa")
                    self.assertEqual(len(nsr_item["links"]), 1)
                    self.assertEqual(
                        nsr_item["links"][0].get("href"),
                        "https://nsr.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", nsr_item["links"][0])
                    self.assertEqual(len(nsr_item["imgs"]), 1)
                    self._assert_flag_img(
                        nsr_item["imgs"][0],
                        f"{asset_prefix}assets/flags/nsr.svg?v={flag_hashes['nsr.svg']}",
                    )

                    # 7: other active city (tol)
                    tol_item = switcher.items[7]
                    self.assertEqual(tol_item["text"], "Toledo")
                    self.assertEqual(len(tol_item["links"]), 1)
                    self.assertEqual(
                        tol_item["links"][0].get("href"),
                        "https://tol.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", tol_item["links"][0])
                    self.assertEqual(len(tol_item["imgs"]), 1)
                    self._assert_flag_img(
                        tol_item["imgs"][0],
                        f"{asset_prefix}assets/flags/tol.png?v={flag_hashes['tol.png']}",
                    )

                    # 8: other active city (cac)
                    cac_item = switcher.items[8]
                    self.assertEqual(cac_item["text"], "Cascavel")
                    self.assertEqual(len(cac_item["links"]), 1)
                    self.assertEqual(
                        cac_item["links"][0].get("href"),
                        "https://cac.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", cac_item["links"][0])
                    self.assertEqual(len(cac_item["imgs"]), 1)
                    self._assert_flag_img(
                        cac_item["imgs"][0],
                        f"{asset_prefix}assets/flags/cac.svg?v={flag_hashes['cac.svg']}",
                    )

                    # 9: other active city (mis)
                    mis_item = switcher.items[9]
                    self.assertEqual(mis_item["text"], "Missal")
                    self.assertEqual(len(mis_item["links"]), 1)
                    self.assertEqual(
                        mis_item["links"][0].get("href"),
                        "https://mis.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", mis_item["links"][0])
                    self.assertEqual(len(mis_item["imgs"]), 1)
                    self._assert_flag_img(
                        mis_item["imgs"][0],
                        f"{asset_prefix}assets/flags/mis.png?v={flag_hashes['mis.png']}",
                    )

                    # 10: other active city (foz)
                    foz_item = switcher.items[10]
                    self.assertEqual(foz_item["text"], "Foz do Iguaçu")
                    self.assertEqual(len(foz_item["links"]), 1)
                    self.assertEqual(
                        foz_item["links"][0].get("href"),
                        "https://foz.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", foz_item["links"][0])
                    self.assertEqual(len(foz_item["imgs"]), 1)
                    self._assert_flag_img(
                        foz_item["imgs"][0],
                        f"{asset_prefix}assets/flags/foz.svg?v={flag_hashes['foz.svg']}",
                    )

                    # 11: other active city (pbg)
                    pbg_item = switcher.items[11]
                    self.assertEqual(pbg_item["text"], "Pato Bragado")
                    self.assertEqual(len(pbg_item["links"]), 1)
                    self.assertEqual(
                        pbg_item["links"][0].get("href"),
                        "https://pbg.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", pbg_item["links"][0])
                    self.assertEqual(len(pbg_item["imgs"]), 1)
                    self._assert_flag_img(
                        pbg_item["imgs"][0],
                        f"{asset_prefix}assets/flags/pbg.png?v={flag_hashes['pbg.png']}",
                    )

                    # 12: other active city (ido)
                    ido_item = switcher.items[12]
                    self.assertEqual(ido_item["text"], "Iporã do Oeste")
                    self.assertEqual(len(ido_item["links"]), 1)
                    self.assertEqual(
                        ido_item["links"][0].get("href"),
                        "https://ido.lean.caarlos0.dev/",
                    )
                    self.assertNotIn("aria-current", ido_item["links"][0])
                    self.assertEqual(len(ido_item["imgs"]), 1)
                    self._assert_flag_img(
                        ido_item["imgs"][0],
                        f"{asset_prefix}assets/flags/ido.png?v={flag_hashes['ido.png']}",
                    )
            fallback_404 = (out_dir / "404.html").read_text(encoding="utf-8")
            self.assertIn('<details class="city-switcher">', fallback_404)
            self.assertIn('data-mount-flag="assets/flags/', fallback_404)
            fallback_404_eager = _strip_noscript(fallback_404)
            self.assertNotIn("<img ", fallback_404_eager)
            self.assertNotIn("<link ", fallback_404_eager)
            self.assertNotIn("<script src=", fallback_404_eager)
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

    def test_generate_site_and_hub_two_active_cities_custom_hub_url_and_errors(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            custom_hub = "https://portal.example/"
            reg_text = (
                SINGLE_ACTIVE_REGISTRY_TEXT.replace(
                    'hub_url = "https://lean.caarlos0.dev/"',
                    f'hub_url = "{custom_hub}"',
                    1,
                ).replace('name = "Toledo"', 'name = "Toledo & <Oeste>"', 1)
                + "\n"
                + _alt_city_toml(name="Cidade <Alternativa> & Cia")
            )
            reg_path.write_text(reg_text, encoding="utf-8")
            registry = load_registry(path=reg_path)
            self.assertEqual(registry.hub_url, custom_hub)
            mcr_city = registry.active["mcr"]
            alt_city = registry.active["alt"]

            flags_dir = root / "flags"
            flags_dir.mkdir()
            for src in gen_site.CITY_FLAGS_DIR.iterdir():
                if (
                    src.is_file()
                    and src.suffix.lower() in gen_site.CITY_FLAG_EXTENSIONS
                ):
                    shutil.copy2(src, flags_dir / src.name)
            svg_bytes = (
                b'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3 2">'
                b'<rect width="3" height="2" fill="#2d6a4f"/></svg>\n'
            )
            (flags_dir / "alt.svg").write_bytes(svg_bytes)
            alt_hash = hashlib.sha256(svg_bytes).hexdigest()[:8]

            for slug in ("mcr", "alt"):
                self._write_empty_results(root / "resultados" / slug)

            # Build both active cities with the shared custom registry.
            alt_out = root / "build" / "sites" / "alt"
            mcr_out = root / "build" / "sites" / "mcr"
            gen_site.generate_site(
                root / "resultados" / "alt",
                alt_out / "index.html",
                city=alt_city,
                registry=registry,
                repo_root=root,
                flags_dir=flags_dir,
            )
            gen_site.generate_site(
                root / "resultados" / "mcr",
                mcr_out / "index.html",
                city=mcr_city,
                registry=registry,
                repo_root=root,
                flags_dir=flags_dir,
            )

            self.assertEqual(
                sorted(p.name for p in (alt_out / "assets" / "flags").iterdir()),
                [
                    "alt.svg",
                    "mcr.png",
                    "tol.png",
                ],
            )

            alt_html = (alt_out / "index.html").read_text(encoding="utf-8")
            self.assertIn("Cidade &lt;Alternativa&gt; &amp; Cia", alt_html)
            self.assertIn("Toledo &amp; &lt;Oeste&gt;", alt_html)
            alt_switcher = self._parse_city_switcher(alt_html)
            self.assertEqual(alt_switcher.summary_text, "Cidade <Alternativa> & Cia")
            self._assert_flag_img(
                alt_switcher.summary_imgs[0],
                f"./assets/flags/alt.svg?v={alt_hash}",
            )
            # Order: hub, active (mcr, alt), planned (tol).
            self.assertEqual(len(alt_switcher.items), 4)
            self.assertEqual(alt_switcher.items[0]["links"][0].get("href"), custom_hub)
            self.assertEqual(
                [item["links"][0].get("href") for item in alt_switcher.items[1:3]],
                [
                    "https://mcr.lean.caarlos0.dev/",
                    "https://alt.lean.caarlos0.dev/",
                ],
            )
            self.assertNotIn("aria-current", alt_switcher.items[1]["links"][0])
            self.assertEqual(
                alt_switcher.items[2]["links"][0].get("aria-current"), "true"
            )
            self.assertEqual(alt_switcher.items[3]["text"], "Toledo & <Oeste> Em breve")

            # On MCR's site, aria-current="true" moves to MCR only.
            mcr_switcher = self._parse_city_switcher(
                (mcr_out / "index.html").read_text(encoding="utf-8")
            )
            self.assertEqual(
                mcr_switcher.items[1]["links"][0].get("aria-current"), "true"
            )
            self.assertNotIn("aria-current", mcr_switcher.items[2]["links"][0])
            self.assertEqual(mcr_switcher.items[0]["links"][0].get("href"), custom_hub)

            # Subroutes on alt use ../ prefix for alt.svg.
            for route in gen_site.SITE_ROUTE_ENTRYPOINTS:
                with self.subTest(route=route):
                    sub = self._parse_city_switcher(
                        (alt_out / route / "index.html").read_text(encoding="utf-8")
                    )
                    self._assert_flag_img(
                        sub.summary_imgs[0],
                        f"../assets/flags/alt.svg?v={alt_hash}",
                    )

            # Hub generator also uses registry.hub_url and renders the shared switcher.
            hub_out = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(
                hub_out,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )
            hub_html = (hub_out / "index.html").read_text(encoding="utf-8")
            self.assertIn(f'<link rel="canonical" href="{custom_hub}" />', hub_html)
            self.assertIn(f'content="{custom_hub}social-card.png"', hub_html)
            hub_switcher = self._parse_city_switcher(hub_html)
            self.assertEqual(hub_switcher.summary_text, "Portal")
            self.assertEqual(hub_switcher.summary_imgs, [])
            self.assertEqual(len(hub_switcher.items), 3)
            self.assertEqual(hub_switcher.items[0]["text"], "Portal")
            self.assertEqual(hub_switcher.items[0]["links"][0].get("href"), "./")
            self.assertEqual(
                hub_switcher.items[0]["links"][0].get("aria-current"), "page"
            )
            self.assertEqual(
                [item["links"][0].get("href") for item in hub_switcher.items[1:3]],
                [
                    "https://mcr.lean.caarlos0.dev/",
                    "https://alt.lean.caarlos0.dev/",
                ],
            )
            self.assertNotIn("aria-current", hub_switcher.items[1]["links"][0])
            self.assertNotIn("aria-current", hub_switcher.items[2]["links"][0])
            self.assertEqual(
                hub_switcher.items[2]["text"], "Cidade <Alternativa> & Cia"
            )
            self.assertNotIn("Toledo", hub_html)

            # Explicit registry missing city.slug fails fast without emitting output.
            default_registry = load_registry()
            mismatch_out = root / "build" / "sites" / "alt-mismatch"
            with self.assertRaisesRegex(ValueError, "not an active city"):
                gen_site.generate_site(
                    root / "resultados" / "alt",
                    mismatch_out / "index.html",
                    city=alt_city,
                    registry=default_registry,
                    repo_root=root,
                    flags_dir=flags_dir,
                )
            self.assertFalse(mismatch_out.exists())

            # Ambiguous .svg + .png on any switcher city fails fast without emitting output.
            (flags_dir / "alt.png").write_bytes(b"\x89PNG\r\n\x1a\n")
            ambiguous_out = root / "build" / "sites" / "mcr-ambiguous"
            with self.assertRaisesRegex(ValueError, "Ambiguous municipal flag"):
                gen_site.generate_site(
                    root / "resultados" / "mcr",
                    ambiguous_out / "index.html",
                    city=mcr_city,
                    registry=registry,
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
                SINGLE_ACTIVE_REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            registry = load_registry(path=reg_path)
            mcr = registry.active["mcr"]
            alt = registry.active["alt"]
            res_dir = root / "resultados"
            self._write_empty_results(res_dir)

            shared_dir = root / "docs"
            shared_index = shared_dir / "index.html"

            # 1. Build MCR into shared output dir -> emits all vendored registry flags.
            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            self.assertEqual(
                sorted(p.name for p in (shared_dir / "assets" / "flags").iterdir()),
                [
                    "cac.svg",
                    "ero.png",
                    "foz.svg",
                    "gua.png",
                    "ido.png",
                    "mcr.png",
                    "mer.png",
                    "mis.png",
                    "nsr.svg",
                    "pbg.png",
                    "sth.svg",
                    "tol.png",
                ],
            )

            # 2. Reuse the same output dir with an empty flags_dir -> prunes flags/ cleanly, no <img>.
            empty_flags = root / "empty-flags"
            empty_flags.mkdir()
            gen_site.generate_site(
                res_dir,
                shared_index,
                city=alt,
                registry=registry,
                repo_root=root,
                flags_dir=empty_flags,
            )
            self.assertFalse((shared_dir / "assets" / "flags").exists())
            for html_path in (
                shared_index,
                *(
                    shared_dir / r / "index.html"
                    for r in gen_site.SITE_ROUTE_ENTRYPOINTS
                ),
            ):
                html = html_path.read_text(encoding="utf-8")
                switcher = self._parse_city_switcher(html)
                self.assertEqual(switcher.summary_imgs, [])
                self.assertTrue(all(item["imgs"] == [] for item in switcher.items))
                self.assertNotIn("assets/flags/", html)

            # 3. Reuse with a flags_dir containing only alt.svg -> stale flags pruned, only alt.svg kept.
            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            alt_flags = root / "alt-flags"
            alt_flags.mkdir()
            (alt_flags / "alt.svg").write_text(
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 3 2"/>',
                encoding="utf-8",
            )
            gen_site.generate_site(
                res_dir,
                shared_index,
                city=alt,
                registry=registry,
                repo_root=root,
                flags_dir=alt_flags,
            )
            self.assertEqual(
                sorted(p.name for p in (shared_dir / "assets" / "flags").iterdir()),
                ["alt.svg"],
            )
            alt_switcher = self._parse_city_switcher(
                shared_index.read_text(encoding="utf-8")
            )
            self.assertEqual(len(alt_switcher.summary_imgs), 1)
            self.assertEqual(alt_switcher.items[1]["imgs"], [])  # mcr has no flag here
            self.assertEqual(len(alt_switcher.items[2]["imgs"]), 1)  # alt has alt.svg

            # 4. Rebuild MCR into the same dir -> default vendored flags restored with exact bytes.
            gen_site.generate_site(res_dir, shared_index, city=mcr, repo_root=root)
            self.assertEqual(
                sorted(p.name for p in (shared_dir / "assets" / "flags").iterdir()),
                [
                    "cac.svg",
                    "ero.png",
                    "foz.svg",
                    "gua.png",
                    "ido.png",
                    "mcr.png",
                    "mer.png",
                    "mis.png",
                    "nsr.svg",
                    "pbg.png",
                    "sth.svg",
                    "tol.png",
                ],
            )
            self.assertEqual(
                (shared_dir / "assets" / "flags" / "mcr.png").read_bytes(),
                (gen_site.CITY_FLAGS_DIR / "mcr.png").read_bytes(),
            )

    def test_city_switcher_js_interactions_and_non_interception(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados" / "mcr"
            self._write_empty_results(res_dir)
            out_dir = root / "build" / "sites" / "mcr"
            out_index = out_dir / "index.html"
            gen_site.generate_site(
                res_dir, out_index, city=load_city("mcr"), repo_root=root
            )
            site = _load_generated_site(out_index)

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
    this.parent = null;
    this.value = "";
    this.textContent = "";
    this.innerHTML = "";
    this.hidden = false;
    this.open = false;
    this.focusCount = 0;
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
    const event = Object.assign({{ target: this, currentTarget: this, preventDefault() {{ event.defaultPrevented = true; }} }}, ev);
    for (const fn of this.listeners.get(type) || []) fn(event);
    return event;
  }}
  setAttribute(k, v) {{ this.attributes.set(k, String(v)); }}
  getAttribute(k) {{ return this.attributes.has(k) ? this.attributes.get(k) : null; }}
  removeAttribute(k) {{ this.attributes.delete(k); }}
  appendChild(c) {{ c.parent = this; this.children.push(c); return c; }}
  contains(node) {{
    let cur = node;
    while (cur) {{
      if (cur === this) return true;
      cur = cur.parent || null;
    }}
    return false;
  }}
  closest(sel) {{
    let cur = this;
    while (cur) {{
      if (sel === ".city-switcher" && cur.classList.contains("city-switcher")) return cur;
      if (sel === "a[href]" && cur.tagName === "A" && cur.getAttribute("href") !== null) return cur;
      cur = cur.parent || null;
    }}
    return null;
  }}
  querySelector(sel) {{
    if (sel === "summary") return this.children.find(c => c.tagName === "SUMMARY") || null;
    if (sel === ".nav-toggle") return this.children.find(c => c.classList.contains("nav-toggle")) || null;
    if (sel === ".nav-links") return this.children.find(c => c.classList.contains("nav-links")) || null;
    return null;
  }}
  querySelectorAll() {{ return []; }}
  scrollIntoView() {{}}
  focus() {{ this.focusCount += 1; }}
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
const modal = getEl("law-modal", "DIALOG");
const yearTooltip = getEl("year-tooltip", "DIV");

const nav = new FakeEl("nav", "NAV");
nav.classList.add("nav-pill");
const switcher = new FakeEl("switcher", "DETAILS");
switcher.classList.add("city-switcher");
const summary = new FakeEl("summary", "SUMMARY");
switcher.appendChild(summary);
const hubLink = new FakeEl("hub-link", "A");
hubLink.setAttribute("href", "https://lean.caarlos0.dev/");
switcher.appendChild(hubLink);
const currentCityLink = new FakeEl("current-city-link", "A");
currentCityLink.setAttribute("href", "https://mcr.lean.caarlos0.dev/");
const currentCitySpan = new FakeEl("current-city-label", "SPAN");
currentCityLink.appendChild(currentCitySpan);
switcher.appendChild(currentCityLink);
const plannedRow = new FakeEl("planned-row", "SPAN");
switcher.appendChild(plannedRow);

const navToggle = new FakeEl("nav-toggle", "BUTTON");
navToggle.classList.add("nav-toggle");
navToggle.setAttribute("aria-expanded", "false");
const navLinks = new FakeEl("nav-links", "DIV");
navLinks.classList.add("nav-links");
const homeNavLink = getEl("tab-home", "A");
homeNavLink.setAttribute("href", "./");
const internalNavLink = getEl("tab-findings", "A");
internalNavLink.setAttribute("href", "./achados");
navLinks.appendChild(homeNavLink);
navLinks.appendChild(internalNavLink);
nav.appendChild(switcher);
nav.appendChild(navToggle);
nav.appendChild(navLinks);

const outsideBtn = new FakeEl("outside", "BUTTON");

const docListeners = new Map();
let pushStateCalls = 0;
const loc = {{
  origin: "https://mcr.lean.caarlos0.dev",
  href: "https://mcr.lean.caarlos0.dev/",
  pathname: "/",
  search: "",
  hash: "",
}};
function setLoc(u) {{
  const resolved = new URL(String(u || "/"), loc.href);
  loc.href = resolved.href;
  loc.pathname = resolved.pathname;
  loc.search = resolved.search;
  loc.hash = resolved.hash;
}}

const sandbox = {{
  console,
  URL,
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
    pushState(_s, _t, u) {{ pushStateCalls += 1; setLoc(u); }},
  }},
  window: {{
    addEventListener() {{}},
    matchMedia: () => ({{ matches: false, addEventListener() {{}} }}),
    scrollTo() {{}},
    innerWidth: 1200,
    location: loc,
  }},
  document: {{
    getElementById(id) {{ return getEl(id); }},
    querySelector(sel) {{
      if (sel === ".city-switcher") return switcher;
      if (sel === ".nav-pill") return nav;
      if (sel === ".nav-toggle") return navToggle;
      if (sel === ".nav-links") return navLinks;
      if (sel === "dialog[open]") return modal.open ? modal : null;
      return null;
    }},
    querySelectorAll() {{ return []; }},
    createElement(tag) {{ return new FakeEl("", String(tag || "DIV").toUpperCase()); }},
    addEventListener(type, fn) {{
      if (!docListeners.has(type)) docListeners.set(type, []);
      docListeners.get(type).push(fn);
    }},
    documentElement: new FakeEl("html", "HTML"),
    body: new FakeEl("body", "BODY"),
  }},
}};
sandbox.globalThis = sandbox;
sandbox.window.document = sandbox.document;
sandbox.window.history = sandbox.history;

function dispatchDoc(type, ev) {{
  const event = Object.assign({{
    button: 0,
    defaultPrevented: false,
    preventDefault() {{ this.defaultPrevented = true; }},
  }}, ev);
  for (const fn of docListeners.get(type) || []) fn(event);
  return event;
}}

const ctx = vm.createContext(sandbox);
vm.runInContext({json.dumps(site["city_switcher_js"])}, ctx);
vm.runInContext({json.dumps(site["data_js"])}, ctx);
vm.runInContext({json.dumps(site["app_js"])}, ctx);

// 1. Outside click closes open switcher without moving focus back to summary.
switcher.open = true;
summary.focusCount = 0;
dispatchDoc("click", {{ target: outsideBtn }});
assert.equal(switcher.open, false);
assert.equal(summary.focusCount, 0);

// 2. Click inside switcher (planned row / link) does not close via outside-click.
switcher.open = true;
dispatchDoc("click", {{ target: plannedRow }});
assert.equal(switcher.open, true);

// 3. Switcher links (including same-origin current-city URL) are NOT intercepted by SPA router.
pushStateCalls = 0;
const currentClick = dispatchDoc("click", {{ target: currentCitySpan }});
assert.equal(currentClick.defaultPrevented, false);
assert.equal(pushStateCalls, 0);
const hubClick = dispatchDoc("click", {{ target: hubLink }});
assert.equal(hubClick.defaultPrevented, false);
assert.equal(pushStateCalls, 0);

// 4. Regular internal nav link outside switcher IS still intercepted by SPA router.
const navClick = dispatchDoc("click", {{ target: internalNavLink }});
assert.equal(navClick.defaultPrevented, true);
assert.equal(pushStateCalls, 1);

// 5. focusout inside or with null relatedTarget keeps switcher open; outside closes without stealing focus.
switcher.open = true;
summary.focusCount = 0;
switcher.dispatchEvent("focusout", {{ relatedTarget: currentCityLink }});
assert.equal(switcher.open, true);
switcher.dispatchEvent("focusout", {{ relatedTarget: null }});
assert.equal(switcher.open, true);
switcher.dispatchEvent("focusout", {{ relatedTarget: outsideBtn }});
assert.equal(switcher.open, false);
assert.equal(summary.focusCount, 0);

// 6. Escape closes open switcher, prevents default, focuses summary, and does not dismiss tooltips.
switcher.open = true;
modal.open = false;
yearTooltip.hidden = false;
summary.focusCount = 0;
const escEv = dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(switcher.open, false);
assert.equal(escEv.defaultPrevented, true);
assert.equal(summary.focusCount, 1);
assert.equal(yearTooltip.hidden, false);

// 7. Second Escape with switcher already closed lets app.js dismiss tooltips.
const escTooltipEv = dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(escTooltipEv.defaultPrevented, false);
assert.equal(yearTooltip.hidden, true);

// 8. Escape while #law-modal is open does not touch switcher, tooltips, or focus.
switcher.open = true;
modal.open = true;
yearTooltip.hidden = false;
summary.focusCount = 0;
const modalEscEv = dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(switcher.open, true);
assert.equal(yearTooltip.hidden, false);
assert.equal(summary.focusCount, 0);
assert.equal(modalEscEv.defaultPrevented, false);

// 9. Mobile nav disclosure cooperates with city SPA router, tooltips, and modal.
switcher.open = false;
modal.open = false;
assert.equal(nav.classList.contains("nav-ready"), true);
navToggle.dispatchEvent("click", {{ target: navToggle }});
assert.equal(nav.classList.contains("nav-open"), true);
assert.equal(navToggle.getAttribute("aria-expanded"), "true");

// Clicking an internal SPA nav link closes the mobile disclosure and navigates.
pushStateCalls = 0;
homeNavLink.dispatchEvent("click", {{ target: homeNavLink, button: 0 }});
navLinks.dispatchEvent("click", {{ target: homeNavLink, button: 0 }});
assert.equal(nav.classList.contains("nav-open"), false);
assert.equal(navToggle.getAttribute("aria-expanded"), "false");
assert.equal(pushStateCalls, 1);

// Escape closes open mobile nav disclosure, restores focus to toggle, and does not dismiss tooltips.
navToggle.dispatchEvent("click", {{ target: navToggle }});
yearTooltip.hidden = false;
navToggle.focusCount = 0;
const navEscEv = dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(nav.classList.contains("nav-open"), false);
assert.equal(navToggle.getAttribute("aria-expanded"), "false");
assert.equal(navEscEv.defaultPrevented, true);
assert.equal(navToggle.focusCount, 1);
assert.equal(yearTooltip.hidden, false);
"""
            probe = root / "probe_city_switcher.cjs"
            probe.write_text(harness, encoding="utf-8")
            res = subprocess.run([node, str(probe)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)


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

    def test_generate_hub_lists_only_active_cities_and_escapes_html(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            raw_toml = (
                REGISTRY_TEXT
                + "\n"
                + _alt_city_toml(name="Cidade <Segura> & Cia")
                + "\n"
                + _planned_city_toml(
                    slug="pln",
                    name="Planejada & <Oeste>",
                    ibge=4199998,
                    source_label="SAPL <Legado> & Portal",
                    source_url="https://sapl.pln.example/",
                )
            )
            reg_path.write_text(raw_toml, encoding="utf-8")
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt", "pln"))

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
            # Active city gua: all kernel_verified.
            self._write_summary(
                root,
                "gua",
                normas=200,
                com_texto=100,
                total_achados=1,
                dados_ate="2026-12-03",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city sth: all kernel_verified.
            self._write_summary(
                root,
                "sth",
                normas=200,
                com_texto=100,
                total_achados=1,
                dados_ate="2026-12-09",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city mer: all kernel_verified.
            self._write_summary(
                root,
                "mer",
                normas=300,
                com_texto=290,
                total_achados=1,
                dados_ate="2026-12-12",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city ero: all kernel_verified.
            self._write_summary(
                root,
                "ero",
                normas=100,
                com_texto=95,
                total_achados=1,
                dados_ate="2026-12-08",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city nsr: all kernel_verified.
            self._write_summary(
                root,
                "nsr",
                normas=200,
                com_texto=180,
                total_achados=1,
                dados_ate="2026-12-12",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city tol: all kernel_verified.
            self._write_summary(
                root,
                "tol",
                normas=150,
                com_texto=140,
                total_achados=1,
                dados_ate="2026-12-12",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city cac: all kernel_verified.
            self._write_summary(
                root,
                "cac",
                normas=100,
                com_texto=90,
                total_achados=1,
                dados_ate="2026-12-12",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city mis: all kernel_verified.
            self._write_summary(
                root,
                "mis",
                normas=100,
                com_texto=90,
                total_achados=1,
                dados_ate="2026-12-03",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city foz: all kernel_verified.
            self._write_summary(
                root,
                "foz",
                normas=200,
                com_texto=190,
                total_achados=1,
                dados_ate="2026-12-03",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city pbg: all kernel_verified.
            self._write_summary(
                root,
                "pbg",
                normas=100,
                com_texto=90,
                total_achados=1,
                dados_ate="2026-12-15",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
            )
            # Active city ido: all kernel_verified.
            self._write_summary(
                root,
                "ido",
                normas=100,
                com_texto=90,
                total_achados=1,
                dados_ate="2026-12-15",
                achados=[{"id": "1", "evidencia": "kernel_verified"}],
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
                "pln",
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
            self.assertEqual(summary.active_count, 13)
            self.assertFalse(hasattr(summary, "planned_count"))
            self.assertEqual(summary.total_norms, 2800)
            self.assertEqual(summary.total_findings, 15)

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
            self.assertIn('href="https://mer.lean.caarlos0.dev/"', html)
            self.assertIn('href="https://alt.lean.caarlos0.dev/"', html)
            self.assertIn("99,4%", html)
            self.assertIn("Dados até", html)
            self.assertIn("10/12/2026", html)
            self.assertIn('<p class="city-meta">IBGE 4114609</p>', html)
            self.assertNotIn("IBGE 4114609 ·", html)
            self.assertNotIn("Verificada no kernel do Lean 4", html)
            self.assertNotIn("1 de 2 verificados no kernel", html)
            self.assertNotIn("Abrir painel", html)
            self.assertNotIn("Auditoria planejada; painel ainda não publicado.", html)
            self.assertNotIn("Cidades ativas abrem seu painel dedicado.", html)

            # Source-agnostic pipeline copy.
            self.assertIn("Coleta em portais oficiais", html)
            self.assertNotIn("Coleta oficial no SAPL", html)

            # HTML escaping for untrusted/special characters in config (no state suffix).
            self.assertIn(
                '<h3 class="city-name">'
                '<a class="city-card-link" href="https://alt.lean.caarlos0.dev/">'
                "Cidade &lt;Segura&gt; &amp; Cia</a></h3>",
                html,
            )
            self.assertNotIn("(PR)", html)
            self.assertNotIn("<Segura>", html)
            self.assertNotIn("<Oeste>", html)
            self.assertNotIn("<Legado>", html)

            # Per-city source links rendered for active cards only.
            self.assertIn('href="https://sapl.marechalcandidorondon.pr.leg.br/"', html)
            self.assertIn(
                'href="https://www.mercedes.pr.gov.br/legislacao.php"',
                html,
            )
            self.assertIn(
                'href="https://novasantarosa.pr.gov.br/legislacao/leis/"',
                html,
            )
            self.assertIn(
                'href="https://sapl.toledo.pr.leg.br/"',
                html,
            )
            self.assertIn('href="https://tol.lean.caarlos0.dev/"', html)
            self.assertIn(
                'href="https://sapl.cascavel.pr.leg.br/"',
                html,
            )
            self.assertIn('href="https://cac.lean.caarlos0.dev/"', html)
            self.assertIn(
                'href="https://sapl.missal.pr.leg.br/"',
                html,
            )
            self.assertIn('href="https://mis.lean.caarlos0.dev/"', html)
            self.assertIn("SAPL da Câmara (cobertura parcial)", html)
            self.assertIn(
                'href="https://sapl.fozdoiguacu.pr.leg.br/"',
                html,
            )
            self.assertIn('href="https://foz.lean.caarlos0.dev/"', html)
            self.assertIn(
                'href="https://camarapatobragado.atende.net/"',
                html,
            )
            self.assertIn('href="https://pbg.lean.caarlos0.dev/"', html)
            self.assertIn("Câmara de Pato Bragado (cobertura parcial)", html)
            self.assertIn('href="https://ido.lean.caarlos0.dev/"', html)
            self.assertIn("DOM/SC e Câmara de Iporã do Oeste (cobertura parcial)", html)
            self.assertIn("Prefeitura de Nova Santa Rosa", html)

            # Active city flags are self-hosted local assets under ./assets/flags/; planned cities are excluded.
            flag_srcs = re.findall(r'<img class="city-flag" src="([^"]+)"', html)
            self.assertEqual(len(flag_srcs), 13)
            for src in flag_srcs:
                self.assertTrue(src.startswith("./assets/flags/"), src)
                rel_path = src.split("?", 1)[0].removeprefix("./")
                self.assertTrue((out_dir / rel_path).is_file(), rel_path)
            self.assertFalse(
                any(p.stem == "pln" for p in (out_dir / "assets" / "flags").iterdir())
            )

            # Planned cities and planned UI are completely omitted from the hub, even with stray summaries.
            self.assertIn("nsr.lean.caarlos0.dev", html)
            self.assertIn("tol.lean.caarlos0.dev", html)
            self.assertIn('data-city="tol"', html)
            self.assertIn('data-city="cac"', html)
            self.assertIn('data-city="mis"', html)
            self.assertIn('data-city="foz"', html)
            self.assertIn('data-city="pbg"', html)
            self.assertIn('data-city="ido"', html)
            for omitted in (
                "Municípios planejados",
                "Planejados",
                "planned-cities",
                "city-grid-planned",
                "city-card-planned",
                "Planejada",
                'data-city="pln"',
                "pln.lean.caarlos0.dev",
                "https://sapl.pln.example/",
                "SAPL &lt;Legado&gt;",
                "7.777",
            ):
                self.assertNotIn(omitted, html)
            hub_switcher = _CitySwitcherParser()
            hub_switcher.feed(html)
            self.assertEqual(len(hub_switcher.items), 14)
            self.assertEqual(hub_switcher.summary_text, "Portal")
            self.assertEqual(hub_switcher.items[0]["text"], "Portal")
            self.assertFalse(
                any("Planejada" in str(item["text"]) for item in hub_switcher.items)
            )

            repo_url = "https://github.com/caarlos0/lean-brlaw"
            self.assertIn(f'href="{repo_url}"', html)
            self.assertNotIn("brlaw", html.replace(repo_url, "").lower())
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

    def test_generate_hub_renders_sticky_pill_nav_and_city_switcher(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for active_city in load_registry().active_cities():
                self._write_summary(
                    root, active_city.slug, normas=100, com_texto=98, total_achados=1
                )
            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(out_dir, repo_root=root)

            html = (out_dir / "index.html").read_text(encoding="utf-8")
            styles_css = (out_dir / "assets" / "styles.css").read_text(encoding="utf-8")

            # Sticky pill header replaces old .hub-header / .hub-brand / .hub-nav.
            self.assertIn('<header class="nav-wrap">', html)
            self.assertIn(
                '<nav class="nav-pill" aria-label="Navegação principal">', html
            )
            for removed in ("hub-header", "hub-brand", "hub-nav"):
                self.assertNotIn(removed, html)
                self.assertNotIn(f".{removed}", styles_css)

            # Shared city switcher inside .nav-pill before .nav-links.
            self.assertEqual(gen_site.HUB_SWITCHER_LABEL, "Portal")
            parser = _CitySwitcherParser()
            parser.feed(html)
            self.assertEqual(parser.switcher_count, 1)
            self.assertTrue(parser.switcher_before_nav_links)
            self.assertEqual(parser.summary_text, "Portal")
            self.assertEqual(parser.summary_imgs, [])
            self.assertEqual(parser.summary_interactive_tags, [])
            self.assertIsNotNone(parser.list_attrs)
            assert parser.list_attrs is not None
            self.assertEqual(parser.list_attrs.get("aria-label"), "Todas as cidades")

            # Default registry order: Portal (./, aria-current="page"), active mcr/gua/sth/mer/ero/nsr/tol/cac/mis/foz/pbg/ido.
            self.assertEqual(len(parser.items), 13)
            hub_row = parser.items[0]
            self.assertEqual(hub_row["text"], "Portal")
            self.assertEqual(len(hub_row["links"]), 1)
            self.assertEqual(hub_row["links"][0].get("href"), "./")
            self.assertEqual(hub_row["links"][0].get("aria-current"), "page")
            self.assertEqual(hub_row["imgs"], [])

            mcr_row = parser.items[1]
            self.assertEqual(mcr_row["text"], "Marechal Cândido Rondon")
            self.assertEqual(len(mcr_row["links"]), 1)
            self.assertEqual(
                mcr_row["links"][0].get("href"), "https://mcr.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", mcr_row["links"][0])

            gua_row = parser.items[2]
            self.assertEqual(gua_row["text"], "Guaíra")
            self.assertEqual(len(gua_row["links"]), 1)
            self.assertEqual(
                gua_row["links"][0].get("href"), "https://gua.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", gua_row["links"][0])

            sth_row = parser.items[3]
            self.assertEqual(sth_row["text"], "Santa Helena")
            self.assertEqual(len(sth_row["links"]), 1)
            self.assertEqual(
                sth_row["links"][0].get("href"), "https://sth.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", sth_row["links"][0])

            mer_row = parser.items[4]
            self.assertEqual(mer_row["text"], "Mercedes")
            self.assertEqual(len(mer_row["links"]), 1)
            self.assertEqual(
                mer_row["links"][0].get("href"), "https://mer.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", mer_row["links"][0])

            ero_row = parser.items[5]
            self.assertEqual(ero_row["text"], "Entre Rios do Oeste")
            self.assertEqual(len(ero_row["links"]), 1)
            self.assertEqual(
                ero_row["links"][0].get("href"), "https://ero.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", ero_row["links"][0])

            nsr_row = parser.items[6]
            self.assertEqual(nsr_row["text"], "Nova Santa Rosa")
            self.assertEqual(len(nsr_row["links"]), 1)
            self.assertEqual(
                nsr_row["links"][0].get("href"), "https://nsr.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", nsr_row["links"][0])

            tol_row = parser.items[7]
            self.assertEqual(tol_row["text"], "Toledo")
            self.assertEqual(len(tol_row["links"]), 1)
            self.assertEqual(
                tol_row["links"][0].get("href"), "https://tol.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", tol_row["links"][0])

            cac_row = parser.items[8]
            self.assertEqual(cac_row["text"], "Cascavel")
            self.assertEqual(len(cac_row["links"]), 1)
            self.assertEqual(
                cac_row["links"][0].get("href"), "https://cac.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", cac_row["links"][0])

            mis_row = parser.items[9]
            self.assertEqual(mis_row["text"], "Missal")
            self.assertEqual(len(mis_row["links"]), 1)
            self.assertEqual(
                mis_row["links"][0].get("href"), "https://mis.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", mis_row["links"][0])

            foz_row = parser.items[10]
            self.assertEqual(foz_row["text"], "Foz do Iguaçu")
            self.assertEqual(len(foz_row["links"]), 1)
            self.assertEqual(
                foz_row["links"][0].get("href"), "https://foz.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", foz_row["links"][0])

            pbg_row = parser.items[11]
            self.assertEqual(pbg_row["text"], "Pato Bragado")
            self.assertEqual(len(pbg_row["links"]), 1)
            self.assertEqual(
                pbg_row["links"][0].get("href"), "https://pbg.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", pbg_row["links"][0])

            ido_row = parser.items[12]
            self.assertEqual(ido_row["text"], "Iporã do Oeste")
            self.assertEqual(len(ido_row["links"]), 1)
            self.assertEqual(
                ido_row["links"][0].get("href"), "https://ido.lean.caarlos0.dev/"
            )
            self.assertNotIn("aria-current", ido_row["links"][0])
            # Switcher flag URLs match the exact versioned flag URLs in the hub city cards.
            card_flags = re.findall(r'<img class="city-flag" src="([^"]+)"', html)
            switcher_flags = [item["imgs"][0].get("src") for item in parser.items[1:]]
            self.assertEqual(switcher_flags, card_flags)
            for item in parser.items[1:]:
                img = item["imgs"][0]
                self.assertEqual(img.get("class"), "city-switcher-flag")
                self.assertEqual(img.get("alt"), "")
                self.assertEqual(img.get("aria-hidden"), "true")
                self.assertEqual(img.get("width"), "24")
                self.assertEqual(img.get("height"), "16")

            # Hub nav links preserve native destinations without SPA controls.
            self.assertEqual(
                [
                    (
                        lnk.get("href"),
                        lnk.get("text"),
                        lnk.get("target"),
                        lnk.get("rel"),
                    )
                    for lnk in parser.nav_links
                ],
                [
                    ("#municipios", "Municípios", None, None),
                    ("#como-funciona", "Como funciona", None, None),
                    (
                        gen_hub.DEFAULT_REPO_URL,
                        "Código-fonte",
                        "_blank",
                        "noopener noreferrer",
                    ),
                ],
            )
            self.assertNotIn("data-view=", html)

            # Hub sections order: #municipios -> #padrao-verificacao -> #como-funciona.
            idx_mun = html.index('id="municipios"')
            idx_std = html.index('id="padrao-verificacao"')
            idx_how = html.index('id="como-funciona"')
            self.assertLess(idx_mun, idx_std)
            self.assertLess(idx_std, idx_how)

            std_match = re.search(
                r'<section[^>]*id="padrao-verificacao"[^>]*>(.*?)</section>',
                html,
                flags=re.S,
            )
            self.assertIsNotNone(std_match)
            assert std_match is not None
            std_html = " ".join(std_match.group(1).split())
            self.assertIn("Padrão legislativo e verificação formal", std_html)
            self.assertIn('<abbr title="Lei Complementar">LC</abbr> 95/1998', std_html)
            self.assertIn("LC 107/2001", std_html)
            self.assertIn("LexML URN", std_html)
            self.assertIn("decide +kernel", std_html)
            self.assertIn("0 sorry", std_html)
            self.assertIn("fontes oficiais municipais", std_html)
            self.assertIn("Quando disponíveis no artefato", std_html)
            self.assertIn("Ver provas em Lean 4.36", std_html)
            self.assertNotIn("SAPL", std_html)
            self.assertNotIn("↗", std_html)
            self.assertNotIn("→", std_html)

            # Exactly one versioned classic script on hub: city-switcher.js only.
            script_srcs = re.findall(r'<script\s+src="([^"]+)"></script>', html)
            self.assertEqual(len(script_srcs), 1)
            switcher_url = script_srcs[0]
            self.assertTrue(
                switcher_url.startswith("./assets/city-switcher.js?v="), switcher_url
            )
            switcher_path = out_dir / "assets" / "city-switcher.js"
            self.assertTrue(switcher_path.is_file())
            expected_js_hash = hashlib.sha256(switcher_path.read_bytes()).hexdigest()[
                :8
            ]
            self.assertEqual(
                switcher_url, f"./assets/city-switcher.js?v={expected_js_hash}"
            )
            self.assertFalse((out_dir / "assets" / "app.js").exists())
            self.assertFalse((out_dir / "assets" / "data.js").exists())
            self.assertNotIn("site-assets", html)
            self.assertIsNone(
                re.search(r"<script(?:\s+type=\"text/javascript\")?>", html)
            )

            # Hub 404 shares the canonical header, switcher, root-absolute assets, and footer.
            expected_css_hash = hashlib.sha256(
                (out_dir / "assets" / "styles.css").read_bytes()
            ).hexdigest()[:8]
            hub_404 = (out_dir / "404.html").read_text(encoding="utf-8")
            self.assertIn('<header class="nav-wrap">', hub_404)
            self.assertIn(
                '<nav class="nav-pill" aria-label="Navegação principal">', hub_404
            )
            self.assertIn('<details class="city-switcher">', hub_404)
            self.assertIn(f'href="/assets/styles.css?v={expected_css_hash}"', hub_404)
            self.assertIn('href="/favicon.svg"', hub_404)
            self.assertIn(
                f'<script src="/assets/city-switcher.js?v={expected_js_hash}"></script>',
                hub_404,
            )
            self.assertIn('href="/#municipios"', hub_404)
            self.assertIn('href="/#como-funciona"', hub_404)
            self.assertLess(
                hub_404.index('href="/#municipios"'),
                hub_404.index('href="/#como-funciona"'),
            )
            self.assertIn(
                'class="city-switcher-link city-switcher-hub" href="/"', hub_404
            )
            self.assertNotIn('aria-current="page"', hub_404)
            self.assertNotIn('aria-current="true"', hub_404)
            self.assertIn('src="/assets/flags/', hub_404)

            # Composed hub CSS carries shared nav/switcher rules and theme tokens.
            for token in (
                ".nav-wrap",
                ".nav-pill",
                ".city-switcher-trigger",
                ".city-switcher-list",
                'aria-current="page"',
                "scroll-padding-top: var(--sticky-offset);",
            ):
                self.assertIn(token, styles_css)
            self.assertEqual(
                gen_site._extract_theme_bg_colors(styles_css),
                ("#fcf9f3", "#10100f"),
            )

            # Shared asset edits invalidate hub's styles.css and city-switcher.js hashes independently.
            site_copy = root / "site_src"
            shutil.copytree(gen_site.SITE_ASSETS_DIR, site_copy)
            orig_shared = gen_site.SITE_SHARED_STYLES_PATH
            orig_switcher = gen_hub.SITE_SWITCHER_JS_PATH
            try:
                gen_site.SITE_SHARED_STYLES_PATH = site_copy / "shared.css"
                gen_hub.SITE_SWITCHER_JS_PATH = site_copy / "city-switcher.js"
                (site_copy / "shared.css").write_text(
                    (site_copy / "shared.css").read_text(encoding="utf-8")
                    + "\n/* hub-shared-cache */\n",
                    encoding="utf-8",
                )
                out_shared = root / "build" / "sites" / "hub_shared"
                gen_hub.generate_hub(out_shared, repo_root=root)
                html_shared = (out_shared / "index.html").read_text(encoding="utf-8")
                orig_css_m = re.search(r'href="(\./assets/styles\.css\?v=[^"]+)"', html)
                new_css_m = re.search(
                    r'href="(\./assets/styles\.css\?v=[^"]+)"', html_shared
                )
                self.assertIsNotNone(orig_css_m)
                self.assertIsNotNone(new_css_m)
                assert orig_css_m is not None and new_css_m is not None
                self.assertNotEqual(new_css_m.group(1), orig_css_m.group(1))
                self.assertIn(switcher_url, html_shared)

                (site_copy / "city-switcher.js").write_text(
                    (site_copy / "city-switcher.js").read_text(encoding="utf-8")
                    + "\n// hub-js-cache\n",
                    encoding="utf-8",
                )
                out_js = root / "build" / "sites" / "hub_js"
                gen_hub.generate_hub(out_js, repo_root=root)
                html_js = (out_js / "index.html").read_text(encoding="utf-8")
                self.assertIn(new_css_m.group(1), html_js)
                self.assertNotIn(switcher_url, html_js)
            finally:
                gen_site.SITE_SHARED_STYLES_PATH = orig_shared
                gen_hub.SITE_SWITCHER_JS_PATH = orig_switcher

    def test_hub_city_switcher_js_standalone_and_absent_noop(self) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node not installed")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for slug in load_registry().active:
                self._write_summary(
                    root, slug, normas=10, com_texto=10, total_achados=0
                )
            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(out_dir, repo_root=root)
            switcher_js = (out_dir / "assets" / "city-switcher.js").read_text(
                encoding="utf-8"
            )

            harness = f"""
const assert = require("assert");
const vm = require("vm");

class FakeEl {{
  constructor(tag = "DIV") {{
    this.tagName = tag;
    this.attributes = new Map();
    this.listeners = new Map();
    this.children = [];
    this.parent = null;
    this.open = false;
    this.focusCount = 0;
    this.classList = {{
      _set: new Set(),
      add(...xs) {{ xs.forEach(x => this._set.add(x)); }},
      remove(...xs) {{ xs.forEach(x => this._set.delete(x)); }},
      contains(x) {{ return this._set.has(x); }},
    }};
  }}
  addEventListener(type, fn) {{
    if (!this.listeners.has(type)) this.listeners.set(type, []);
    this.listeners.get(type).push(fn);
  }}
  dispatchEvent(type, ev = {{}}) {{
    const event = Object.assign({{ target: this, currentTarget: this, defaultPrevented: false, preventDefault() {{ event.defaultPrevented = true; }} }}, ev);
    for (const fn of this.listeners.get(type) || []) fn(event);
    return event;
  }}
  setAttribute(k, v) {{ this.attributes.set(k, String(v)); }}
  getAttribute(k) {{ return this.attributes.has(k) ? this.attributes.get(k) : null; }}
  appendChild(c) {{ c.parent = this; this.children.push(c); return c; }}
  contains(node) {{
    let cur = node;
    while (cur) {{
      if (cur === this) return true;
      cur = cur.parent || null;
    }}
    return false;
  }}
  querySelector(sel) {{
    if (sel === "summary") return this.children.find(c => c.tagName === "SUMMARY") || null;
    if (sel === ".nav-toggle") return this.children.find(c => c.classList.contains("nav-toggle")) || null;
    if (sel === ".nav-links") return this.children.find(c => c.classList.contains("nav-links")) || null;
    return null;
  }}
  focus() {{ this.focusCount += 1; }}
}}

function runHarness(withNavChrome) {{
  const nav = withNavChrome ? new FakeEl("NAV") : null;
  const switcher = withNavChrome ? new FakeEl("DETAILS") : null;
  const summary = withNavChrome ? new FakeEl("SUMMARY") : null;
  const portalLink = withNavChrome ? new FakeEl("A") : null;
  const plannedRow = withNavChrome ? new FakeEl("SPAN") : null;
  const navToggle = withNavChrome ? new FakeEl("BUTTON") : null;
  const navToggleIcon = withNavChrome ? new FakeEl("SVG") : null;
  const navLinks = withNavChrome ? new FakeEl("DIV") : null;
  const navLink = withNavChrome ? new FakeEl("A") : null;
  const navLinkText = withNavChrome ? new FakeEl("SPAN") : null;
  if (nav && switcher && navToggle && navLinks) {{
    nav.classList.add("nav-pill");
    switcher.classList.add("city-switcher");
    switcher.appendChild(summary);
    switcher.appendChild(portalLink);
    switcher.appendChild(plannedRow);
    navToggle.classList.add("nav-toggle");
    navToggle.setAttribute("aria-expanded", "false");
    navToggle.appendChild(navToggleIcon);
    navLinks.classList.add("nav-links");
    navLink.setAttribute("href", "#como-funciona");
    navLink.appendChild(navLinkText);
    navLinks.appendChild(navLink);
    nav.appendChild(switcher);
    nav.appendChild(navToggle);
    nav.appendChild(navLinks);
  }}
  const outsideBtn = new FakeEl("BUTTON");
  const openDialog = new FakeEl("DIALOG");
  const docListeners = new Map();
  const mqListeners = [];

  const sandbox = {{
    window: {{
      matchMedia() {{
        return {{
          matches: false,
          addEventListener(type, fn) {{
            if (type === "change") mqListeners.push(fn);
          }},
        }};
      }},
    }},
    document: {{
      getElementById() {{ return null; }},
      querySelector(sel) {{
        if (sel === ".city-switcher") return switcher;
        if (sel === ".nav-pill") return nav;
        if (sel === ".nav-toggle") return navToggle;
        if (sel === ".nav-links") return navLinks;
        if (sel === "dialog[open]") return openDialog.open ? openDialog : null;
        return null;
      }},
      addEventListener(type, fn) {{
        if (!docListeners.has(type)) docListeners.set(type, []);
        docListeners.get(type).push(fn);
      }},
    }},
  }};
  const ctx = vm.createContext(sandbox);
  vm.runInContext({json.dumps(switcher_js)}, ctx);

  function dispatchDoc(type, ev) {{
    const event = Object.assign({{
      defaultPrevented: false,
      preventDefault() {{ this.defaultPrevented = true; }},
    }}, ev);
    for (const fn of docListeners.get(type) || []) fn(event);
    return event;
  }}

  function clickEl(target) {{
    let cur = target;
    let lastEvent = null;
    while (cur) {{
      lastEvent = cur.dispatchEvent("click", {{ target }});
      cur = cur.parent || null;
    }}
    return dispatchDoc("click", {{ target, defaultPrevented: !!(lastEvent && lastEvent.defaultPrevented) }});
  }}

  return {{
    nav,
    switcher,
    summary,
    portalLink,
    plannedRow,
    navToggle,
    navToggleIcon,
    navLinks,
    navLink,
    navLinkText,
    outsideBtn,
    openDialog,
    docListeners,
    mqListeners,
    dispatchDoc,
    clickEl,
  }};
}}

// Standalone hub switcher and mobile disclosure interactions (no data.js, no app.js).
const env = runHarness(true);
assert.equal(env.nav.classList.contains("nav-ready"), true);
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");

// Switcher interactions.
env.switcher.open = true;
env.dispatchDoc("click", {{ target: env.outsideBtn }});
assert.equal(env.switcher.open, false);
assert.equal(env.summary.focusCount, 0);

env.switcher.open = true;
env.dispatchDoc("click", {{ target: env.plannedRow }});
assert.equal(env.switcher.open, true);

env.switcher.open = true;
env.switcher.dispatchEvent("focusout", {{ relatedTarget: env.portalLink }});
assert.equal(env.switcher.open, true);
env.switcher.dispatchEvent("focusout", {{ relatedTarget: null }});
assert.equal(env.switcher.open, true);
env.switcher.dispatchEvent("focusout", {{ relatedTarget: env.outsideBtn }});
assert.equal(env.switcher.open, false);
assert.equal(env.summary.focusCount, 0);

env.switcher.open = true;
env.openDialog.open = false;
const escEv = env.dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(env.switcher.open, false);
assert.equal(escEv.defaultPrevented, true);
assert.equal(env.summary.focusCount, 1);

env.switcher.open = true;
env.openDialog.open = true;
env.summary.focusCount = 0;
const dialogEscEv = env.dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(env.switcher.open, true);
assert.equal(dialogEscEv.defaultPrevented, false);
assert.equal(env.summary.focusCount, 0);
env.switcher.open = false;
env.openDialog.open = false;

// Mobile hamburger disclosure toggle, mutual exclusion, Escape, outside click, link activation, focusout, resize.
env.clickEl(env.navToggleIcon);
assert.equal(env.nav.classList.contains("nav-open"), true);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "true");

// Clicking inside .nav-links padding keeps menu open.
env.clickEl(env.navLinks);
assert.equal(env.nav.classList.contains("nav-open"), true);

// Activating a nav link closes the disclosure without calling preventDefault.
const navLinkEv = env.clickEl(env.navLinkText);
assert.equal(navLinkEv.defaultPrevented, false);
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");

// Opening nav disclosure closes open city switcher.
env.switcher.open = true;
env.clickEl(env.navToggle);
assert.equal(env.switcher.open, false);
assert.equal(env.nav.classList.contains("nav-open"), true);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "true");

// Opening city switcher closes open nav disclosure.
env.switcher.open = true;
env.switcher.dispatchEvent("toggle");
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");
env.switcher.open = false;

// Clicking toggle twice toggles open then closed.
env.clickEl(env.navToggle);
assert.equal(env.nav.classList.contains("nav-open"), true);
env.clickEl(env.navToggle);
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");

// Outside click closes nav disclosure without moving focus back to toggle.
env.clickEl(env.navToggle);
env.navToggle.focusCount = 0;
env.clickEl(env.outsideBtn);
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");
assert.equal(env.navToggle.focusCount, 0);

// focusout inside nav menu or null relatedTarget stays open; outside closes without stealing focus.
env.clickEl(env.navToggle);
env.navToggle.focusCount = 0;
env.nav.dispatchEvent("focusout", {{ relatedTarget: env.navLink }});
assert.equal(env.nav.classList.contains("nav-open"), true);
env.nav.dispatchEvent("focusout", {{ relatedTarget: null }});
assert.equal(env.nav.classList.contains("nav-open"), true);
env.nav.dispatchEvent("focusout", {{ relatedTarget: env.outsideBtn }});
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.focusCount, 0);

// Escape closes nav disclosure, prevents default, and restores focus to toggle.
env.clickEl(env.navToggle);
env.navToggle.focusCount = 0;
const navEscEv = env.dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");
assert.equal(navEscEv.defaultPrevented, true);
assert.equal(env.navToggle.focusCount, 1);

// Escape while dialog is open leaves nav disclosure untouched.
env.clickEl(env.navToggle);
env.openDialog.open = true;
env.navToggle.focusCount = 0;
const navDialogEscEv = env.dispatchDoc("keydown", {{ key: "Escape" }});
assert.equal(env.nav.classList.contains("nav-open"), true);
assert.equal(navDialogEscEv.defaultPrevented, false);
assert.equal(env.navToggle.focusCount, 0);
env.openDialog.open = false;

// Crossing to desktop width closes open mobile disclosure.
for (const fn of env.mqListeners) fn({{ matches: true }});
assert.equal(env.nav.classList.contains("nav-open"), false);
assert.equal(env.navToggle.getAttribute("aria-expanded"), "false");

// Clean no-op when switcher and nav disclosure are absent.
const absent = runHarness(false);
assert.equal(absent.docListeners.size, 0);
"""
            probe = root / "probe_hub_switcher.cjs"
            probe.write_text(harness, encoding="utf-8")
            res = subprocess.run([node, str(probe)], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, res.stderr or res.stdout)

    def test_generate_hub_real_registry_flags_are_vendored_and_static(self) -> None:
        registry = load_registry()
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for slug in registry.active:
                self._write_summary(
                    root, slug, normas=10, com_texto=10, total_achados=0
                )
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
            for slug in load_registry().active:
                self._write_summary(
                    root, slug, normas=10, com_texto=10, total_achados=0
                )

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
                SINGLE_ACTIVE_REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
            )
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))
            # mcr has findings but no achados.json.
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=3)
            # gua, sth, mer, nsr, cac, and alt have 0 findings.
            self._write_summary(root, "gua", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "sth", normas=10, com_texto=5, total_achados=0)
            self._write_summary(root, "mer", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "nsr", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "cac", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "alt", normas=10, com_texto=0, total_achados=0)

            out_dir = root / "build" / "sites" / "hub"
            summary = gen_hub.generate_hub(
                out_dir,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )
            self.assertEqual(summary.total_findings, 3)
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            self.assertIn("<dd>3</dd>", html)
            self.assertIn("<dd>0</dd>", html)
            self.assertNotIn("Verificação no kernel indisponível", html)
            self.assertNotIn("Sem achados registrados", html)
            self.assertNotIn("Verificada no kernel do Lean 4", html)

    def test_generate_hub_city_cards_are_simplified_and_fully_clickable(self) -> None:
        class _HubCardsParser(HTMLParser):
            def __init__(self) -> None:
                super().__init__(convert_charrefs=True)
                self.anchor_depth = 0
                self.max_anchor_depth = 0
                self.in_municipios = False
                self.municipios_depth = 0
                self.in_municipios_head = False
                self.municipios_head_depth = 0
                self.municipios_head_notes = 0
                self.cards: list[dict[str, object]] = []
                self._card: dict[str, object] | None = None
                self._card_depth = 0
                self._capture: str | None = None
                self._capture_buf: list[str] = []

            def handle_starttag(
                self, tag: str, attrs: list[tuple[str, str | None]]
            ) -> None:
                attr_map = dict(attrs)
                classes = set((attr_map.get("class") or "").split())

                if tag == "a":
                    self.anchor_depth += 1
                    self.max_anchor_depth = max(
                        self.max_anchor_depth, self.anchor_depth
                    )

                if tag == "section" and attr_map.get("id") == "municipios":
                    self.in_municipios = True
                    self.municipios_depth = 1
                elif self.in_municipios:
                    self.municipios_depth += 1

                if self.in_municipios and tag == "div" and "section-head" in classes:
                    self.in_municipios_head = True
                    self.municipios_head_depth = 1
                elif self.in_municipios_head:
                    self.municipios_head_depth += 1
                    if "section-note" in classes:
                        self.municipios_head_notes += 1

                if tag == "article" and "city-card" in classes:
                    self._card = {
                        "slug": attr_map.get("data-city"),
                        "classes": classes,
                        "links": [],
                        "badges": 0,
                        "footers": 0,
                        "name": "",
                        "meta": "",
                        "metric_labels": [],
                    }
                    self._card_depth = 1
                    return

                if self._card is None:
                    return
                self._card_depth += 1
                if "badge" in classes:
                    self._card["badges"] = int(self._card["badges"]) + 1
                if "city-card-footer" in classes:
                    self._card["footers"] = int(self._card["footers"]) + 1
                if tag == "a":
                    self._card["links"].append(
                        {
                            "classes": classes,
                            "href": attr_map.get("href"),
                            "target": attr_map.get("target"),
                            "rel": attr_map.get("rel"),
                        }
                    )
                if tag == "h3" and "city-name" in classes:
                    self._capture = "name"
                    self._capture_buf = []
                elif tag == "p" and "city-meta" in classes:
                    self._capture = "meta"
                    self._capture_buf = []
                elif tag == "dt":
                    self._capture = "dt"
                    self._capture_buf = []

            def handle_data(self, data: str) -> None:
                if self._capture is not None:
                    self._capture_buf.append(data)

            def handle_endtag(self, tag: str) -> None:
                if tag == "a" and self.anchor_depth > 0:
                    self.anchor_depth -= 1

                if self._card is not None:
                    if self._capture == "name" and tag == "h3":
                        self._card["name"] = "".join(self._capture_buf).strip()
                        self._capture = None
                    elif self._capture == "meta" and tag == "p":
                        self._card["meta"] = "".join(self._capture_buf).strip()
                        self._capture = None
                    elif self._capture == "dt" and tag == "dt":
                        self._card["metric_labels"].append(
                            "".join(self._capture_buf).strip()
                        )
                        self._capture = None

                    self._card_depth -= 1
                    if self._card_depth == 0:
                        self.cards.append(self._card)
                        self._card = None

                if self.in_municipios_head:
                    self.municipios_head_depth -= 1
                    if self.municipios_head_depth == 0:
                        self.in_municipios_head = False

                if self.in_municipios:
                    self.municipios_depth -= 1
                    if self.municipios_depth == 0:
                        self.in_municipios = False

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            registry = load_registry()
            for city in registry.active_cities():
                self._write_summary(
                    root,
                    city.slug,
                    normas=120,
                    com_texto=114,
                    total_achados=4,
                    dados_ate="2026-12-10",
                )

            out_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(out_dir, repo_root=root)
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            css = (out_dir / "assets" / "styles.css").read_text(encoding="utf-8")

            parser = _HubCardsParser()
            parser.feed(html)

            # Valid accessible HTML: no nested anchors anywhere on the page.
            self.assertEqual(parser.max_anchor_depth, 1)
            # No subtitle next to Municípios.
            self.assertEqual(parser.municipios_head_notes, 0)

            cards_by_slug = {card["slug"]: card for card in parser.cards}
            self.assertEqual(len(cards_by_slug), len(registry.active_cities()))

            for city in registry.active_cities():
                card = cards_by_slug[city.slug]
                self.assertIn("city-card-active", card["classes"])
                self.assertEqual(card["badges"], 0)
                self.assertEqual(card["footers"], 0)
                self.assertEqual(card["name"], city.name)
                self.assertNotIn(f"({city.uf})", card["name"])
                self.assertEqual(card["meta"], f"IBGE {city.ibge}")
                self.assertNotIn(city.hostname, card["meta"])
                self.assertEqual(
                    card["metric_labels"],
                    [
                        "Normas no catálogo",
                        "Cobertura de texto",
                        "Achados",
                        "Dados até",
                    ],
                )
                links = card["links"]
                self.assertEqual(len(links), 2)
                self.assertIn("city-card-link", links[0]["classes"])
                self.assertEqual(links[0]["href"], city.site_url)
                self.assertIn("city-source-link", links[1]["classes"])
                self.assertEqual(links[1]["href"], city.source_url)
                self.assertEqual(links[1]["target"], "_blank")
                self.assertEqual(links[1]["rel"], "noopener noreferrer")

            # Stretched-link overlay CSS and elevated source link, with dead card and planned CSS removed.
            self.assertIn(".city-card-link::after", css)
            self.assertIn(".city-source-link", css)
            self.assertIn("z-index: 2;", css)
            for removed_selector in (
                ".badge-active",
                ".badge-planned",
                ".badge-verified",
                ".badge-partial",
                ".badge-neutral",
                ".city-card-head",
                ".city-card-footer",
                ".city-planned-note",
                ".city-link",
                ".group-title",
                ".city-grid-planned",
                ".city-card-planned",
            ):
                self.assertNotIn(removed_selector, css)

    def test_generate_hub_renders_generalized_animated_pipeline_diagram(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for slug in load_registry().active:
                self._write_summary(
                    root, slug, normas=10, com_texto=10, total_achados=1
                )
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
            assert_shared_pipeline_diagram(self, como_funciona)
            caption_match = re.search(
                r'<figcaption class="pipeline-caption">(.*?)</figcaption>',
                como_funciona,
                flags=re.S,
            )
            self.assertIsNotNone(caption_match)
            assert caption_match is not None
            self.assertIn(
                "o kernel do Lean 4 (<code>decide +kernel</code>) checa proposições em todas as categorias",
                " ".join(caption_match.group(1).split()),
            )

            # Explicit scope limits for both TypeSafe JEV and the Lean 4 kernel.
            como_funciona_norm = " ".join(como_funciona.split())
            self.assertIn("TypeSafe JEV", como_funciona_norm)
            self.assertIn(
                "não constituem prova formal nem comprovam autoria por IA",
                como_funciona_norm,
            )
            self.assertIn("o Lean verifica a proposição codificada", como_funciona_norm)
            self.assertIn("não certifica a fidelidade", como_funciona_norm)

            assert_shared_pipeline_css(self, css, allow_other_animations=False)

    def test_site_clears_stale_catalog_assets_and_renders_city_pipeline_example(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(
                SINGLE_ACTIVE_REGISTRY_TEXT + "\n" + _alt_city_toml(), encoding="utf-8"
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

            # City pages land directly on #view-audit (no #view-home / #home-pipeline)
            # and keep canonical routes plus legacy compatibility alias shells in sync.
            html = (out_dir / "index.html").read_text(encoding="utf-8")
            inicio_html = (out_dir / "inicio" / "index.html").read_text(
                encoding="utf-8"
            )
            auditoria_html = (out_dir / "auditoria" / "index.html").read_text(
                encoding="utf-8"
            )
            achados_html = (out_dir / "achados" / "index.html").read_text(
                encoding="utf-8"
            )
            css = (out_dir / "assets" / "styles.css").read_text(encoding="utf-8")
            assert_shared_pipeline_css(self, css, allow_other_animations=True)

            for route_rel, route_html, expected_prefix in (
                ("index.html", html, "./assets/styles.css?v="),
                ("inicio/index.html", inicio_html, "../assets/styles.css?v="),
                ("auditoria/index.html", auditoria_html, "../assets/styles.css?v="),
                ("achados/index.html", achados_html, "../assets/styles.css?v="),
            ):
                self.assertNotIn('id="view-home"', route_html)
                self.assertNotIn('id="home-pipeline"', route_html)
                self.assertIn('id="view-audit"', route_html)
                self.assertIn(
                    "<h1>Auditoria da legislação de Cidade Alternativa</h1>", route_html
                )
                self.assertIn(expected_prefix, route_html)
                href_match = re.search(
                    r'<link[^>]+href="([^"]*assets/styles\.css\?v=[^"]+)"',
                    route_html,
                )
                self.assertIsNotNone(href_match, f"Missing styles link in {route_rel}")
                assert href_match is not None
                rel_asset = href_match.group(1).split("?", 1)[0]
                resolved_css = ((out_dir / route_rel).parent / rel_asset).resolve()
                self.assertEqual(
                    resolved_css, (out_dir / "assets" / "styles.css").resolve()
                )
                self.assertTrue(resolved_css.is_file())

            self.assertIn('href="https://sapl.alt.example/"', html)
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
                SINGLE_ACTIVE_REGISTRY_TEXT
                + "\n"
                + _alt_city_toml(name="Cidade <Segura> & Cia"),
                encoding="utf-8",
            )
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "gua", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "sth", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "mer", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "nsr", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "cac", normas=10, com_texto=10, total_achados=0)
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

    def test_unified_footer_structure_slots_styles_and_404_behavior(self) -> None:
        class _FooterInspector(HTMLParser):
            def __init__(self) -> None:
                super().__init__()
                self._in_footer = 0
                self._cur_href: str | None = None
                self._cur_text: list[str] = []
                self.footer_classes: list[str] = []
                self.has_meta_div = False
                self.has_glossary = False
                self.links: list[tuple[str, str]] = []

            def handle_starttag(
                self, tag: str, attrs: list[tuple[str, str | None]]
            ) -> None:
                attr_map = dict(attrs)
                cls = attr_map.get("class") or ""
                if tag == "footer":
                    self._in_footer += 1
                    self.footer_classes.append(cls)
                elif self._in_footer:
                    if tag == "div" and "site-foot-meta" in cls.split():
                        self.has_meta_div = True
                    elif tag == "details" and "glossary-disclosure" in cls.split():
                        self.has_glossary = True
                    elif tag == "a":
                        self._cur_href = attr_map.get("href") or ""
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

        def _inspect(html: str) -> _FooterInspector:
            inspector = _FooterInspector()
            inspector.feed(html)
            return inspector

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            alt_repo = "https://github.com/example/alt-law-lean"
            reg_path = root / "cities.toml"
            reg_path.write_text(
                SINGLE_ACTIVE_REGISTRY_TEXT
                + "\n"
                + _alt_city_toml(name="Cidade Alternativa", repo_url=alt_repo),
                encoding="utf-8",
            )
            flags_dir = self._make_flags_dir(root, extra_slugs=("alt",))
            self._write_summary(root, "mcr", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "gua", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "sth", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "mer", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "nsr", normas=10, com_texto=10, total_achados=0)
            self._write_summary(root, "cac", normas=8, com_texto=8, total_achados=0)
            self._write_summary(root, "alt", normas=5, com_texto=5, total_achados=0)

            hub_dir = root / "build" / "sites" / "hub"
            gen_hub.generate_hub(
                hub_dir,
                repo_root=root,
                registry_path=reg_path,
                flags_dir=flags_dir,
            )

            city = load_city("alt", path=reg_path)
            res_dir = root / "resultados" / "alt"
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            city_dir = root / "build" / "sites" / "alt"
            gen_site.generate_site(
                res_dir,
                city_dir / "index.html",
                city=city,
                repo_root=root,
                registry=load_registry(path=reg_path),
            )

            # Shared footer stylesheet appended to both hub and city styles.css.
            hub_css = (hub_dir / "assets" / "styles.css").read_text(encoding="utf-8")
            city_css = (city_dir / "assets" / "styles.css").read_text(encoding="utf-8")
            for css_label, css_text in (("hub", hub_css), ("city", city_css)):
                with self.subTest(styles=css_label):
                    self.assertIn(".site-foot {", css_text)
                    self.assertIn(".site-foot-meta {", css_text)
                    self.assertNotIn(".site-foot-compact", css_text)
            self.assertNotIn(".hub-footer", hub_css)

            hub_mailto = site_footer.feedback_mailto_url("Hub")
            city_mailto = site_footer.feedback_mailto_url(city.name)

            # Hub index: shared frame + hub methodology slot, no city glossary/SAPL.
            hub_index_html = (hub_dir / "index.html").read_text(encoding="utf-8")
            hub_index = _inspect(hub_index_html)
            self.assertEqual(hub_index.footer_classes, ["site-foot"])
            self.assertTrue(hub_index.has_meta_div)
            self.assertFalse(hub_index.has_glossary)
            self.assertEqual(
                hub_index.links,
                [
                    (gen_site.LEAN_URL, "Lean 4"),
                    (city_config.DEFAULT_REPO_URL, "GitHub"),
                    (site_footer.MAINTAINER_URL, site_footer.MAINTAINER_NAME),
                    (hub_mailto, site_footer.FEEDBACK_LINK_TEXT),
                ],
            )
            self.assertNotIn("SAPL da Câmara Municipal", hub_index_html)

            # Hub 404: unified full hub footer + shared not-found CTA.
            hub_404_html = (hub_dir / "404.html").read_text(encoding="utf-8")
            hub_404 = _inspect(hub_404_html)
            self.assertEqual(hub_404.footer_classes, ["site-foot"])
            self.assertTrue(hub_404.has_meta_div)
            self.assertFalse(hub_404.has_glossary)
            self.assertEqual(
                hub_404.links,
                [
                    (gen_site.LEAN_URL, "Lean 4"),
                    (city_config.DEFAULT_REPO_URL, "GitHub"),
                    (site_footer.MAINTAINER_URL, site_footer.MAINTAINER_NAME),
                    (hub_mailto, site_footer.FEEDBACK_LINK_TEXT),
                ],
            )
            self.assertIn(
                '<a class="not-found-cta" href="/">Voltar para o início</a>',
                hub_404_html,
            )

            # City index and four route shells: shared frame + glossary + SAPL source.
            expected_city_full_links = [
                (f"{city.sapl.base_url}/", "SAPL da Câmara Municipal"),
                (alt_repo, "GitHub"),
                (site_footer.MAINTAINER_URL, site_footer.MAINTAINER_NAME),
                (city_mailto, site_footer.FEEDBACK_LINK_TEXT),
            ]
            for rel_page in (
                "index.html",
                *(f"{route}/index.html" for route in gen_site.SITE_ROUTE_ENTRYPOINTS),
            ):
                with self.subTest(page=f"alt/{rel_page}"):
                    page_html = (city_dir / rel_page).read_text(encoding="utf-8")
                    insp = _inspect(page_html)
                    self.assertEqual(insp.footer_classes, ["site-foot"])
                    self.assertTrue(insp.has_meta_div)
                    self.assertTrue(insp.has_glossary)
                    self.assertEqual(insp.links, expected_city_full_links)
                    self.assertNotIn("Metodologia: provas formais", page_html)

            # City 404: unified city footer (no glossary) + canonical noscript assets + deferred hydration.
            city_index_html = (city_dir / "index.html").read_text(encoding="utf-8")
            css_href_m = re.search(
                r'href="\./(assets/styles\.css\?v=[0-9a-f]+)"', city_index_html
            )
            self.assertIsNotNone(css_href_m)
            assert css_href_m is not None
            styles_rel = css_href_m.group(1)
            switcher_js_m = re.search(
                r'src="\./(assets/city-switcher\.js\?v=[0-9a-f]+)"', city_index_html
            )
            self.assertIsNotNone(switcher_js_m)
            assert switcher_js_m is not None
            switcher_js_rel = switcher_js_m.group(1)

            city_404_html = (city_dir / "404.html").read_text(encoding="utf-8")
            city_404 = _inspect(city_404_html)
            self.assertEqual(city_404.footer_classes, ["site-foot"])
            self.assertTrue(city_404.has_meta_div)
            self.assertFalse(city_404.has_glossary)
            self.assertEqual(city_404.links, expected_city_full_links)
            self.assertIn(
                f'<a class="not-found-cta" href="{city.site_url}" data-mount-href="">Voltar para o início</a>',
                city_404_html,
            )
            self.assertIn(
                f'<link rel="stylesheet" href="{city.site_url}{styles_rel}" />',
                city_404_html,
            )
            self.assertIn(
                f'<link rel="icon" href="{city.site_url}favicon.svg" type="image/svg+xml" />',
                city_404_html,
            )
            city_404_eager = _strip_noscript(city_404_html)
            self.assertNotIn("<link ", city_404_eager)
            self.assertNotIn("<img ", city_404_eager)
            self.assertNotIn("<script src=", city_404_eager)
            self.assertNotIn("btn-primary", city_404_html)

            # City 404 resolves versioned assets, nav links, flags, and switcher script under root and GitHub Pages prefix.
            node = shutil.which("node")
            if node:
                script_m = re.search(r"<script>([\s\S]*?)</script>", city_404_html)
                self.assertIsNotNone(script_m)
                assert script_m is not None
                script_src = script_m.group(1)

                harness = root / "test_city_404_css.mjs"
                harness.write_text(
                    rf"""
import assert from "node:assert/strict";
import vm from "node:vm";

const scriptSrc = {json.dumps(script_src)};
const stylesRel = {json.dumps(styles_rel)};
const switcherJsRel = {json.dumps(switcher_js_rel)};

function makeEl(tag, attrs = {{}}) {{
  const map = new Map(Object.entries(attrs));
  return {{
    tagName: tag.toUpperCase(),
    attrs: map,
    parentNode: null,
    getAttribute(name) {{
      return map.has(name) ? map.get(name) : null;
    }},
    setAttribute(name, val) {{
      map.set(name, String(val));
    }},
  }};
}}

function runCase({{ hostname, pathname, hasReplace = true, readyState = "complete" }}) {{
  let replaced = null;
  const headAppended = [];
  const bodyAppended = [];
  const domListeners = [];
  const mountLinks = [
    makeEl("a", {{ href: "https://alt.lean.caarlos0.dev/", "data-mount-href": "" }}),
    makeEl("a", {{ href: "https://alt.lean.caarlos0.dev/auditoria", "data-mount-href": "auditoria" }}),
  ];
  const flagParent = {{
    children: [],
    replaceChild(nextNode, prevNode) {{
      const idx = this.children.indexOf(prevNode);
      if (idx !== -1) this.children[idx] = nextNode;
      nextNode.parentNode = this;
      prevNode.parentNode = null;
    }},
  }};
  const flagPlaceholder = makeEl("span", {{
    "data-mount-flag": "assets/flags/alt.png?v=12345678",
    hidden: "",
  }});
  flagPlaceholder.parentNode = flagParent;
  flagParent.children.push(flagPlaceholder);

  const location = {{ hostname, pathname }};
  if (hasReplace) {{
    location.replace = (target) => {{ replaced = target; }};
  }}
  const document = {{
    readyState,
    createElement(tag) {{ return makeEl(tag); }},
    head: {{ appendChild(node) {{ headAppended.push(node); }} }},
    body: {{ appendChild(node) {{ bodyAppended.push(node); }} }},
    querySelectorAll(sel) {{
      if (sel === "[data-mount-href]") return mountLinks;
      if (sel === "[data-mount-flag]") return [flagPlaceholder];
      return [];
    }},
    addEventListener(type, fn) {{
      if (type === "DOMContentLoaded") domListeners.push(fn);
    }},
  }};
  const ctx = vm.createContext({{ location, document }});
  vm.runInContext(scriptSrc, ctx);
  return {{
    replaced,
    headAppended,
    bodyAppended,
    mountLinks,
    flagParent,
    domListeners,
  }};
}}

// Loading state on GitHub Pages prefix: links injected immediately, DOM hydration runs on DOMContentLoaded.
const prefixLoading = runCase({{
  hostname: "caarlos0.github.io",
  pathname: "/mcr-law-lean/",
  readyState: "loading",
}});
assert.equal(prefixLoading.replaced, null);
assert.equal(prefixLoading.headAppended.length, 2);
assert.equal(prefixLoading.headAppended[0].rel, "stylesheet");
assert.equal(prefixLoading.headAppended[0].href, `/mcr-law-lean/${{stylesRel}}`);
assert.equal(prefixLoading.headAppended[1].rel, "icon");
assert.equal(prefixLoading.headAppended[1].href, "/mcr-law-lean/favicon.svg");
assert.equal(prefixLoading.bodyAppended.length, 0);
assert.equal(prefixLoading.domListeners.length, 1);
assert.equal(prefixLoading.mountLinks[0].getAttribute("href"), "https://alt.lean.caarlos0.dev/");
assert.equal(prefixLoading.flagParent.children[0].tagName, "SPAN");

prefixLoading.domListeners[0]();
assert.equal(prefixLoading.mountLinks[0].getAttribute("href"), "/mcr-law-lean/");
assert.equal(prefixLoading.mountLinks[1].getAttribute("href"), "/mcr-law-lean/auditoria");
assert.equal(prefixLoading.flagParent.children[0].tagName, "IMG");
assert.equal(prefixLoading.flagParent.children[0].className, "city-switcher-flag");
assert.equal(prefixLoading.flagParent.children[0].src, "/mcr-law-lean/assets/flags/alt.png?v=12345678");
assert.equal(prefixLoading.flagParent.children[0].getAttribute("aria-hidden"), "true");
assert.equal(prefixLoading.flagParent.children[0].getAttribute("width"), "24");
assert.equal(prefixLoading.flagParent.children[0].getAttribute("height"), "16");
assert.equal(prefixLoading.flagParent.children[0].getAttribute("decoding"), "async");
assert.equal(prefixLoading.bodyAppended.length, 1);
assert.equal(prefixLoading.bodyAppended[0].tagName, "SCRIPT");
assert.equal(prefixLoading.bodyAppended[0].src, `/mcr-law-lean/${{switcherJsRel}}`);

// Deep path without location.replace hydrates under prefix immediately when already parsed.
const prefixDeepNoReplace = runCase({{
  hostname: "caarlos0.github.io",
  pathname: "/mcr-law-lean/achados/123",
  hasReplace: false,
}});
assert.equal(prefixDeepNoReplace.replaced, null);
assert.equal(prefixDeepNoReplace.headAppended.length, 2);
assert.equal(prefixDeepNoReplace.headAppended[0].href, `/mcr-law-lean/${{stylesRel}}`);
assert.equal(prefixDeepNoReplace.headAppended[1].href, "/mcr-law-lean/favicon.svg");
assert.equal(prefixDeepNoReplace.mountLinks[0].getAttribute("href"), "/mcr-law-lean/");
assert.equal(prefixDeepNoReplace.flagParent.children[0].tagName, "IMG");
assert.equal(prefixDeepNoReplace.bodyAppended.length, 1);
assert.equal(prefixDeepNoReplace.bodyAppended[0].src, `/mcr-law-lean/${{switcherJsRel}}`);

// Deep path with location.replace redirects immediately with zero DOM/network side effects.
const prefixDeepRedirect = runCase({{
  hostname: "caarlos0.github.io",
  pathname: "/mcr-law-lean/achados/123",
  hasReplace: true,
}});
assert.equal(prefixDeepRedirect.replaced, "/mcr-law-lean/");
assert.equal(prefixDeepRedirect.headAppended.length, 0);
assert.equal(prefixDeepRedirect.bodyAppended.length, 0);
assert.equal(prefixDeepRedirect.domListeners.length, 0);
assert.equal(prefixDeepRedirect.mountLinks[0].getAttribute("href"), "https://alt.lean.caarlos0.dev/");
assert.equal(prefixDeepRedirect.flagParent.children[0].tagName, "SPAN");

// Custom domain root hydrates with basePath "/".
const customRoot = runCase({{ hostname: "alt.lean.caarlos0.dev", pathname: "/" }});
assert.equal(customRoot.replaced, null);
assert.equal(customRoot.headAppended.length, 2);
assert.equal(customRoot.headAppended[0].href, `/${{stylesRel}}`);
assert.equal(customRoot.headAppended[1].href, "/favicon.svg");
assert.equal(customRoot.mountLinks[0].getAttribute("href"), "/");
assert.equal(customRoot.mountLinks[1].getAttribute("href"), "/auditoria");
assert.equal(customRoot.flagParent.children[0].src, "/assets/flags/alt.png?v=12345678");
assert.equal(customRoot.bodyAppended.length, 1);
assert.equal(customRoot.bodyAppended[0].src, `/${{switcherJsRel}}`);
""",
                    encoding="utf-8",
                )
                proc = subprocess.run(
                    [node, str(harness)],
                    capture_output=True,
                    text=True,
                    check=False,
                )
                self.assertEqual(
                    proc.returncode,
                    0,
                    f"stderr:\n{proc.stderr}\nstdout:\n{proc.stdout}",
                )

            # Shared footer helper escapes special characters in URLs.
            escaped_footer = site_footer.render_site_footer(
                repo_url='https://example.org/?a=1&b="2"<x>',
                feedback_mailto="mailto:test@example.org?subject=a&b=<1>",
                context_item_html=site_footer.render_city_source_slot(
                    'https://sapl.example.org/?q="x"&y=1'
                ),
            )
            self.assertIn(
                'href="https://example.org/?a=1&amp;b=&quot;2&quot;&lt;x&gt;"',
                escaped_footer,
            )
            self.assertIn(
                'href="mailto:test@example.org?subject=a&amp;b=&lt;1&gt;"',
                escaped_footer,
            )
            self.assertIn(
                'href="https://sapl.example.org/?q=&quot;x&quot;&amp;y=1"',
                escaped_footer,
            )

    def test_unified_site_shell_skeleton_parity_across_all_pages(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            reg_path = root / "cities.toml"
            reg_path.write_text(REGISTRY_TEXT, encoding="utf-8")
            registry = load_registry(path=reg_path)
            city = load_city("mcr", path=reg_path)

            for active_city in registry.active_cities():
                self._write_summary(
                    root, active_city.slug, normas=1, com_texto=1, total_achados=0
                )
            res_dir = root / "resultados" / "mcr"
            (res_dir / "achados.json").write_text("[]", encoding="utf-8")
            data_dir = root / "data" / "mcr"
            data_dir.mkdir(parents=True, exist_ok=True)
            save_catalog(
                [_make_meta(1, "LO", "1", "2020-01-10", data_publicacao="2020-01-11")],
                data_dir / "catalog.json",
            )
            hub_dir = root / "build" / "hub"
            city_dir = root / "build" / "city"
            gen_hub.generate_hub(
                hub_dir,
                repo_root=root,
                registry_path=reg_path,
            )
            gen_site.generate_site(
                res_dir,
                city_dir / "index.html",
                city=city,
                repo_root=root,
                registry=registry,
            )

            pages: list[tuple[str, str]] = [
                (
                    "hub/index.html",
                    (hub_dir / "index.html").read_text(encoding="utf-8"),
                ),
                ("hub/404.html", (hub_dir / "404.html").read_text(encoding="utf-8")),
                (
                    "city/index.html",
                    (city_dir / "index.html").read_text(encoding="utf-8"),
                ),
                ("city/404.html", (city_dir / "404.html").read_text(encoding="utf-8")),
                *(
                    (
                        f"city/{route}/index.html",
                        (city_dir / route / "index.html").read_text(encoding="utf-8"),
                    )
                    for route in gen_site.SITE_ROUTE_ENTRYPOINTS
                ),
            ]

            class _ShellChildParser(HTMLParser):
                def __init__(self) -> None:
                    super().__init__()
                    self._in_shell = False
                    self._depth = 0
                    self.direct_children: list[tuple[str, str]] = []

                def handle_startendtag(
                    self, tag: str, attrs: list[tuple[str, str | None]]
                ) -> None:
                    if not self._in_shell:
                        return
                    if self._depth == 1:
                        cls = dict(attrs).get("class") or ""
                        self.direct_children.append((tag, cls))

                def handle_starttag(
                    self, tag: str, attrs: list[tuple[str, str | None]]
                ) -> None:
                    attr_map = dict(attrs)
                    cls = attr_map.get("class") or ""
                    if not self._in_shell:
                        if tag == "div" and "page-shell" in cls.split():
                            self._in_shell = True
                            self._depth = 1
                        return
                    if self._depth == 1:
                        self.direct_children.append((tag, cls))
                    if tag not in {
                        "area",
                        "base",
                        "br",
                        "col",
                        "embed",
                        "hr",
                        "img",
                        "input",
                        "link",
                        "meta",
                        "source",
                        "track",
                        "wbr",
                    }:
                        self._depth += 1

                def handle_endtag(self, tag: str) -> None:
                    if not self._in_shell:
                        return
                    self._depth -= 1
                    if self._depth == 0:
                        self._in_shell = False

            for label, html in pages:
                with self.subTest(page=label):
                    self.assertTrue(
                        html.startswith('<!doctype html>\n<html lang="pt-BR">')
                    )
                    self.assertIn(
                        '<meta name="theme-color" media="(prefers-color-scheme: light)" content="#fcf9f3" />',
                        html,
                    )
                    self.assertIn(
                        '<meta name="theme-color" media="(prefers-color-scheme: dark)" content="#10100f" />',
                        html,
                    )
                    shell_parser = _ShellChildParser()
                    shell_parser.feed(html)
                    self.assertEqual(
                        shell_parser.direct_children,
                        [
                            ("header", "nav-wrap"),
                            ("main", "content"),
                            ("footer", "site-foot"),
                        ],
                    )
                    self.assertIn(
                        '<nav class="nav-pill" aria-label="Navegação principal">',
                        html,
                    )
                    self.assertIn('<details class="city-switcher">', html)
                    self.assertIn('class="nav-toggle"', html)
                    self.assertIn('type="button"', html)
                    self.assertIn('aria-label="Menu de navegação"', html)
                    self.assertIn('aria-expanded="false"', html)
                    self.assertIn('aria-controls="nav-links"', html)
                    self.assertIn('class="nav-toggle-icon"', html)
                    self.assertIn('<div class="nav-links" id="nav-links">', html)
                    self.assertNotIn('role="menu"', html)
                    self.assertNotIn('role="menuitem"', html)
                    self.assertEqual(html.count('<main class="content">'), 1)
                    self.assertEqual(html.count("</main>"), 1)
                    self.assertEqual(html.count('<footer class="site-foot">'), 1)
                    self.assertNotIn("site-foot-compact", html)
                    self.assertNotIn("hub-main", html)

            # Both CSS bundles share 1240px .page-shell, .not-found, mobile nav disclosure, bundling order, and drop hub alias tokens.
            hub_css = (hub_dir / "assets" / "styles.css").read_text(encoding="utf-8")
            city_css = (city_dir / "assets" / "styles.css").read_text(encoding="utf-8")
            for css_label, css_text, local_marker in (
                ("hub", hub_css, ".hub-hero"),
                ("city", city_css, ".city-view"),
            ):
                with self.subTest(bundle=css_label):
                    self.assertIn("max-width: 1240px;", css_text)
                    self.assertIn(".not-found {", css_text)
                    self.assertIn(".not-found-cta {", css_text)
                    self.assertIn(".nav-toggle {", css_text)
                    self.assertIn(".nav-pill.nav-ready > .nav-toggle {", css_text)
                    self.assertIn(".nav-pill.nav-ready > .nav-links {", css_text)
                    self.assertIn(
                        ".nav-pill.nav-ready.nav-open > .nav-links {", css_text
                    )
                    self.assertIn("flex-wrap: nowrap;", css_text)
                    self.assertIn("text-overflow: ellipsis;", css_text)
                    self.assertLess(
                        css_text.index("--paper-noise-opacity"),
                        css_text.index(local_marker),
                    )
                    self.assertLess(
                        css_text.index(local_marker),
                        css_text.index(".pipeline-diagram"),
                    )
                    self.assertLess(
                        css_text.index(".pipeline-diagram"),
                        css_text.index(".site-foot {"),
                    )
            for alias_decl in (
                "--surface-2:",
                "--ink:",
                "--ink-2:",
                "--muted:",
                "--ok:",
                "--ok-soft:",
                "--warn-soft:",
            ):
                self.assertNotIn(alias_decl, hub_css)

            # City 404 omits Catálogo nav link when catalog_count == 0 and includes it when > 0.
            city_404_with_cat = (city_dir / "404.html").read_text(encoding="utf-8")
            self.assertIn('data-mount-href=""', city_404_with_cat)
            self.assertIn('data-mount-href="achados"', city_404_with_cat)
            self.assertIn('data-mount-href="catalogo"', city_404_with_cat)
            self.assertNotIn('data-mount-href="auditoria"', city_404_with_cat)

            no_cat_root = root / "no_cat_repo"
            self._write_summary(
                no_cat_root, "mcr", normas=0, com_texto=0, total_achados=0
            )
            res_no_cat = no_cat_root / "resultados" / "mcr"
            (res_no_cat / "achados.json").write_text("[]", encoding="utf-8")
            city_no_cat_dir = root / "build" / "city_nocat"
            gen_site.generate_site(
                res_no_cat,
                city_no_cat_dir / "index.html",
                city=city,
                repo_root=no_cat_root,
                registry=registry,
            )
            city_404_no_cat = (city_no_cat_dir / "404.html").read_text(encoding="utf-8")
            self.assertNotIn('data-mount-href="catalogo"', city_404_no_cat)
            self.assertNotIn('data-mount-href="auditoria"', city_404_no_cat)
            self.assertIn('data-mount-href=""', city_404_no_cat)
            self.assertIn('data-mount-href="achados"', city_404_no_cat)


if __name__ == "__main__":
    unittest.main()
