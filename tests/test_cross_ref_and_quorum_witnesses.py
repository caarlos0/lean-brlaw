"""Unit tests for the BrLaw Python pipeline."""

from __future__ import annotations

import copy
import json
import re
import shutil
import subprocess
import tempfile
import unittest
from dataclasses import asdict
from pathlib import Path

from scripts.analyze import (
    analyze_corpus,
    catalog_record_evidence,
    decode_brl_value_strict,
    decode_citation_strict,
    decode_delegation_clause_strict,
    decode_fixed_vigencia_clause_strict,
    decode_hierarchy_clause_strict,
    decode_repeal_clause_norms_strict,
    decode_signature_date_strict,
    decode_sm_multiplier_bps_strict,
    decode_written_date_dia_strict,
    evaluate_lrf_art21,
    is_generic_repeal_clause_strict,
    is_sanction_formula_strict,
    is_sm_indexation_clause_strict,
    municipal_executive_mandate,
    repeal_events_match_meta,
    resolve_catalog_evidence,
    resolve_quorum_config_evidence,
    verify_remissao_artigo_inexistente_alvo_strict,
    violates_lrf_art21,
)
from scripts.analyzers.lrf import (
    CareerPayIdentity,
    decode_lrf_art26_budget_earmark,
    decode_lrf_art26_budget_key,
    decode_lrf_art26_budget_year,
    decode_lrf_art26_grant_clause,
    decode_lrf_art26_ldo_cap,
    decode_lrf_art26_ldo_prohibition,
    decode_lrf_art26_ldo_year,
    decode_lrf_career_pay_entry,
    decode_lrf_enacting_formula_actor,
    decode_lrf_installment_date_clause,
    decode_lrf_stated_cost_increase,
    is_lrf_career_plan_clause,
)
from scripts.gen_lean import _render_module
from scripts.gen_site import (
    generate_site,
)
from scripts.lean_handlers.lrf import _validate_subvencao_lrf_art26
from scripts.parse_norma import parse_norma_text
from tests._fixtures import (
    LRF_ART44_AMOUNT,
    LRF_ART44_DIRECT,
    LRF_ART44_SOURCE,
    _lrf_art44_text,
    _make_meta,
    _run_fixture,
    _strip_noscript,
)


class TestCrossRefAndQuorumKernelWitnesses(unittest.TestCase):
    """Focused tests for issue #57 source-bound kernel witnesses and fail-closed guards."""

    def test_parse_norma_self_revogada_and_closing_clause(self) -> None:
        text = (
            "LEI COMPLEMENTAR Nº 10/2010\n"
            "(Revogada pela Lei Complementar nº 20/2015)\n"
            "Art. 1º Primeira regra.\n"
            "Art. 2º Segunda regra.\n"
            "Art. 3º Esta lei entra em vigor na data de sua publicação.\n"
        )
        parsed = parse_norma_text(text)
        self.assertTrue(parsed.self_revogada)
        self.assertIsNotNone(parsed.self_revogada_span)
        assert parsed.self_revogada_span is not None
        self.assertIn(
            "Revogada pela Lei Complementar nº 20/2015",
            parsed.self_revogada_span.trecho_exato,
        )
        self.assertEqual(parsed.self_revogada_ref, ("LC", "20", 2015))
        self.assertIsNotNone(parsed.closing_clause_span)
        assert parsed.closing_clause_span is not None
        self.assertIn("entra em vigor", parsed.closing_clause_span.trecho_exato)

    def test_resolve_catalog_evidence_normalizes_defaults_and_checks_pointer(
        self,
    ) -> None:
        meta = _make_meta(701, "LC", "10", "2010-05-10", data_publicacao="2010-05-11")
        evs = catalog_record_evidence(meta, "cat_alvo")
        by_papel = {ev.papel: ev for ev in evs}
        # Raw catalog entry omitting `materia_id` must normalize to the same canonical record
        raw_entry = {
            "urn": meta.urn,
            "source_id": meta.source_id,
            "tipo_id": meta.tipo_id,
            "tipo_sigla": meta.tipo_sigla,
            "tipo_descricao": meta.tipo_descricao,
            "numero": meta.numero,
            "ano": meta.ano,
            "data": meta.data,
            "data_publicacao": meta.data_publicacao,
            "ementa": meta.ementa,
            "url_norma": meta.url_norma,
            "url_pdf": meta.url_pdf,
        }
        with tempfile.TemporaryDirectory() as tmp:
            cat_path = Path(tmp) / "catalog.json"
            cat_path.write_text(json.dumps([raw_entry]), encoding="utf-8")
            res_ok, detail_ok = resolve_catalog_evidence(
                cat_path, asdict(by_papel["cat_alvo_data"])
            )
            self.assertTrue(res_ok, detail_ok)
            self.assertEqual(detail_ok, "2010-05-10")

            # Tampered pointer must fail closed even if slice/hash remain valid
            bad_ptr = asdict(by_papel["cat_alvo_data"])
            bad_ptr["ponteiro_json"] = "/ano"
            with self.assertRaises(ValueError):
                resolve_catalog_evidence(cat_path, bad_ptr)

    def test_path_routing_entrypoints_subpath_popstate_and_legacy_hash_migration(
        self,
    ) -> None:
        node = shutil.which("node")
        if not node:
            self.skipTest("node is required to execute dashboard path routing tests")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            res_dir = root / "resultados"
            data_dir = root / "data"
            docs_dir = root / "docs"
            res_dir.mkdir(parents=True, exist_ok=True)
            (data_dir / "txt").mkdir(parents=True, exist_ok=True)
            docs_dir.mkdir(parents=True, exist_ok=True)

            (data_dir / "catalog.json").write_text(
                json.dumps(
                    [
                        {
                            "source_id": 101,
                            "tipo_sigla": "LO",
                            "numero": "10",
                            "ano": 2020,
                            "data": "2020-05-01",
                            "ementa": "Norma de exemplo.",
                            "url_norma": "https://sapl.example/norma/101",
                        }
                    ]
                ),
                encoding="utf-8",
            )
            (data_dir / "txt" / "101.txt").write_text(
                "Art. 1º Texto da norma 101.\n", encoding="utf-8"
            )
            (res_dir / "achados.json").write_text(
                json.dumps(
                    [
                        {
                            "id": "MCR-00001",
                            "categoria": "data_impossivel",
                            "grau": "certeza",
                            "norma_origem": "LO 10/2020",
                            "norma_origem_id": 101,
                            "detalhe": "Data 31/11/2020 não existe.",
                            "teorema_lean": "achado_MCR_00001",
                            "evidencias": [],
                        }
                    ]
                ),
                encoding="utf-8",
            )
            (res_dir / "resumo.json").write_text(
                json.dumps(
                    {
                        "total_normas": 1,
                        "total_achados": 1,
                        "por_categoria": {"data_impossivel": 1},
                    }
                ),
                encoding="utf-8",
            )
            (res_dir / "metadata.json").write_text(
                json.dumps({"corpus_total_normas": 1, "corpus_com_texto": 1}),
                encoding="utf-8",
            )

            out_html = docs_dir / "index.html"
            generate_site(res_dir, out_html, data_dir=data_dir)

            root_html = out_html.read_text(encoding="utf-8")
            self.assertIn('href="./favicon.svg"', root_html)
            self.assertIn('href="./assets/styles.css?v=', root_html)
            self.assertIn('src="./assets/city-switcher.js?v=', root_html)
            self.assertIn('src="./assets/data.js?v=', root_html)
            self.assertIn('src="./assets/app.js?v=', root_html)
            self.assertEqual(len(re.findall(r'class="nav-link(?:\s|")', root_html)), 3)
            self.assertIn('id="tab-home" href="./"', root_html)
            self.assertIn('id="tab-findings" href="./achados"', root_html)
            self.assertIn('id="tab-catalog" href="./catalogo"', root_html)
            self.assertNotIn('id="tab-audit"', root_html)
            self.assertNotIn('href="./auditoria"', root_html)
            self.assertNotIn('id="view-home"', root_html)
            self.assertNotIn("<script>", root_html)

            for route in ("inicio", "auditoria", "achados", "catalogo"):
                route_html_path = docs_dir / route / "index.html"
                self.assertTrue(
                    route_html_path.exists(), f"missing entrypoint {route_html_path}"
                )
                route_html = route_html_path.read_text(encoding="utf-8")
                self.assertIn('href="../favicon.svg"', route_html)
                self.assertIn('href="../assets/styles.css?v=', route_html)
                self.assertIn('src="../assets/city-switcher.js?v=', route_html)
                self.assertIn('src="../assets/data.js?v=', route_html)
                self.assertIn('src="../assets/app.js?v=', route_html)
                self.assertEqual(
                    len(re.findall(r'class="nav-link(?:\s|")', route_html)), 3
                )
                self.assertIn('href="../"', route_html)
                self.assertNotIn('href="../auditoria"', route_html)
                self.assertIn('href="../achados"', route_html)
                self.assertIn('href="../catalogo"', route_html)
                self.assertNotIn("<script>", route_html)

            fallback_404_path = docs_dir / "404.html"
            self.assertTrue(
                fallback_404_path.exists(), f"missing fallback {fallback_404_path}"
            )
            fallback_404_html = fallback_404_path.read_text(encoding="utf-8")
            fallback_404_without_noscript = _strip_noscript(fallback_404_html)
            self.assertNotIn("<script src=", fallback_404_html)
            self.assertNotIn("<link ", fallback_404_without_noscript)
            self.assertNotIn("<img ", fallback_404_without_noscript)
            fallback_script_match = re.search(
                r"<script>([\s\S]*?)</script>",
                fallback_404_html,
            )
            self.assertIsNotNone(fallback_script_match)
            assert fallback_script_match is not None
            fallback_404_script = fallback_script_match.group(1)

            data_js = (docs_dir / "assets" / "data.js").read_text(encoding="utf-8")
            app_js = (docs_dir / "assets" / "app.js").read_text(encoding="utf-8")
            laws_json = (docs_dir / "laws.json").read_text(encoding="utf-8")
            assets_match = re.search(
                r'<script id="site-assets" type="application/json">([\s\S]*?)</script>',
                root_html,
            )
            self.assertIsNotNone(assets_match)
            assert assets_match is not None
            site_assets_json = assets_match.group(1)
            laws_rel_url = json.loads(site_assets_json)["laws"]

            harness = root / "test_path_routing.mjs"
            harness.write_text(
                rf"""
import assert from "node:assert/strict";
import vm from "node:vm";

const dataJs = {json.dumps(data_js)};
const appJs = {json.dumps(app_js)};
const fallback404Script = {json.dumps(fallback_404_script)};
const lawsJson = {json.dumps(laws_json)};
const siteAssetsJson = {json.dumps(site_assets_json)};
const lawsRelUrl = {json.dumps(laws_rel_url)};

function makeApp({{ initialUrl = "/", scriptSrc = null }} = {{}}) {{
  const elements = new Map();
  const winListeners = new Map();
  const docListeners = new Map();
  const fetchedUrls = [];

  function splitUrl(u) {{
    const s = String(u || "/");
    if (s.startsWith("#")) return {{ pathname: "/", search: "", hash: s }};
    const hIdx = s.indexOf("#");
    const beforeHash = hIdx === -1 ? s : s.slice(0, hIdx);
    const hash = hIdx === -1 ? "" : s.slice(hIdx);
    const qIdx = beforeHash.indexOf("?");
    const pathname = (qIdx === -1 ? beforeHash : beforeHash.slice(0, qIdx)) || "/";
    const search = qIdx === -1 ? "" : beforeHash.slice(qIdx);
    return {{ pathname, search, hash }};
  }}

  let stack = [splitUrl(initialUrl)];
  let idx = 0;

  function curUrl() {{
    const e = stack[idx] || {{ pathname: "/", search: "", hash: "" }};
    return (e.pathname || "/") + (e.search || "") + (e.hash || "");
  }}
  function fireWin(type) {{
    for (const fn of winListeners.get(type) || []) fn({{ type }});
  }}
  function fireDoc(type, ev) {{
    for (const fn of docListeners.get(type) || []) fn(ev);
  }}

  const locationObj = {{
    origin: "https://example.github.io",
    get pathname() {{ return (stack[idx] || {{}}).pathname || "/"; }},
    get search() {{ return (stack[idx] || {{}}).search || ""; }},
    get hash() {{ return (stack[idx] || {{}}).hash || ""; }},
  }};

  const historyObj = {{
    pushState(_s, _t, url) {{
      stack = stack.slice(0, idx + 1);
      stack.push(splitUrl(url));
      idx = stack.length - 1;
    }},
    replaceState(_s, _t, url) {{
      stack[idx] = splitUrl(url);
    }},
    back() {{
      if (idx > 0) {{
        idx--;
        fireWin("popstate");
      }}
    }},
    forward() {{
      if (idx < stack.length - 1) {{
        idx++;
        fireWin("popstate");
      }}
    }},
  }};

  function makeEl(id, tagName = "DIV") {{
    const attrs = new Map();
    const classes = new Set();
    const listeners = new Map();
    let _html = "";
    const el = {{
      id,
      tagName,
      hidden: false,
      disabled: false,
      open: false,
      value: "",
      textContent: "",
      style: {{ display: "" }},
      dataset: {{}},
      classList: {{
        add(c) {{ classes.add(c); }},
        remove(c) {{ classes.delete(c); }},
        toggle(c, f) {{
          if (f === undefined) {{ if (classes.has(c)) classes.delete(c); else classes.add(c); }}
          else if (f) classes.add(c);
          else classes.delete(c);
        }},
        contains(c) {{ return classes.has(c); }},
      }},
      get innerHTML() {{ return _html; }},
      set innerHTML(v) {{ _html = String(v); }},
      get href() {{ return attrs.get("href") || ""; }},
      set href(v) {{ attrs.set("href", String(v)); }},
      setAttribute(k, v) {{ attrs.set(k, String(v)); }},
      getAttribute(k) {{ return attrs.has(k) ? attrs.get(k) : null; }},
      removeAttribute(k) {{ attrs.delete(k); }},
      addEventListener(type, fn) {{
        if (!listeners.has(type)) listeners.set(type, []);
        listeners.get(type).push(fn);
      }},
      dispatch(type, extra = {{}}) {{
        for (const fn of listeners.get(type) || []) fn({{ target: el, currentTarget: el, preventDefault() {{}}, ...extra }});
      }},
      closest(sel) {{
        if (sel === "a[href]" && el.tagName === "A" && attrs.has("href")) return el;
        return null;
      }},
      querySelector() {{ return null; }},
      querySelectorAll() {{ return []; }},
      appendChild() {{}},
      focus() {{}},
      scrollIntoView() {{}},
      showModal() {{ el.open = true; }},
      close() {{ el.open = false; }},
      getBoundingClientRect() {{ return {{ width: 600, height: 240 }}; }},
    }};
    return el;
  }}

  function getEl(id) {{
    if (!elements.has(id)) {{
      const tag = id.startsWith("tab-") || id === "brand-home-link" ? "A" : "DIV";
      elements.set(id, makeEl(id, tag));
    }}
    return elements.get(id);
  }}
  getEl("site-assets").textContent = siteAssetsJson;

  const doc = {{
    currentScript: scriptSrc ? {{ src: scriptSrc }} : null,
    documentElement: {{ setAttribute() {{}}, removeAttribute() {{}}, getAttribute() {{ return null; }} }},
    body: makeEl("body"),
    getElementById: getEl,
    querySelector() {{ return null; }},
    querySelectorAll() {{ return []; }},
    createElement(tag) {{ return makeEl("", tag.toUpperCase()); }},
    addEventListener(type, fn) {{
      if (!docListeners.has(type)) docListeners.set(type, []);
      docListeners.get(type).push(fn);
    }},
  }};

  const sandbox = {{
    console,
    URL,
    URLSearchParams,
    setTimeout,
    clearTimeout,
    document: doc,
    location: locationObj,
    history: historyObj,
    localStorage: {{ getItem() {{ return null; }}, setItem() {{}}, removeItem() {{}} }},
    window: {{
      matchMedia() {{ return {{ matches: true }}; }},
      addEventListener(type, fn) {{
        if (!winListeners.has(type)) winListeners.set(type, []);
        winListeners.get(type).push(fn);
      }},
    }},
    fetch: async (url) => {{
      fetchedUrls.push(String(url));
      if (String(url).endsWith(lawsRelUrl.replace(/^\.\//, "/"))) {{
        return {{ ok: true, json: async () => JSON.parse(lawsJson) }};
      }}
      return {{ ok: false, status: 404, json: async () => ({{}}) }};
    }},
  }};

  const ctx = vm.createContext(sandbox);
  vm.runInContext(dataJs, ctx);
  vm.runInContext(appJs, ctx);
  return {{ ctx, getEl, curUrl, historyObj, fireDoc, fetchedUrls, makeEl }};
}}

// 1. Subpath BASE_PATH detected from document.currentScript.src + asset fetch resolution.
const sub = makeApp({{
  initialUrl: "/mcr-law-lean/catalogo?sort=norma&dir=desc",
  scriptSrc: "https://example.github.io/mcr-law-lean/assets/app.js?v=deadbeef",
}});
assert.equal(vm.runInContext("BASE_PATH", sub.ctx), "/mcr-law-lean/");
assert.equal(sub.curUrl(), "/mcr-law-lean/catalogo?sort=norma&dir=desc");
assert.equal(sub.getEl("tab-home").getAttribute("href"), "/mcr-law-lean/");
assert.equal(sub.getEl("tab-findings").getAttribute("href"), "/mcr-law-lean/achados");
assert.equal(sub.getEl("tab-catalog").getAttribute("href"), "/mcr-law-lean/catalogo");
await new Promise(r => setTimeout(r, 20));
assert.equal(sub.fetchedUrls[0], "/mcr-law-lean/" + lawsRelUrl.replace(/^\.\//, ""));

// 2. Subpath BASE_PATH detected from location.pathname fallback when currentScript is absent.
const fallback = makeApp({{ initialUrl: "/mcr-law-lean/achados/" }});
assert.equal(vm.runInContext("BASE_PATH", fallback.ctx), "/mcr-law-lean/");
assert.equal(fallback.curUrl(), "/mcr-law-lean/achados");

// 3. Delegated SPA click interception: plain click prevents default & pushes state; modified/middle click passes through.
const nav = makeApp({{ initialUrl: "/" }});
assert.equal(nav.curUrl(), "/");
assert.equal(nav.getEl("view-audit").style.display, "");
assert.equal(nav.getEl("tab-home").getAttribute("aria-current"), "page");

let plainPrevented = false;
nav.fireDoc("click", {{
  button: 0, ctrlKey: false, metaKey: false, shiftKey: false, altKey: false, defaultPrevented: false,
  target: nav.getEl("tab-findings"),
  preventDefault() {{ plainPrevented = true; }},
}});
assert.equal(plainPrevented, true);
assert.equal(nav.curUrl(), "/achados");
assert.equal(nav.getEl("view-findings").style.display, "");

let ctrlPrevented = false;
nav.fireDoc("click", {{
  button: 0, ctrlKey: true, metaKey: false, shiftKey: false, altKey: false, defaultPrevented: false,
  target: nav.getEl("tab-catalog"),
  preventDefault() {{ ctrlPrevented = true; }},
}});
assert.equal(ctrlPrevented, false);
assert.equal(nav.curUrl(), "/achados");

let middlePrevented = false;
nav.fireDoc("click", {{
  button: 1, ctrlKey: false, metaKey: false, shiftKey: false, altKey: false, defaultPrevented: false,
  target: nav.getEl("tab-catalog"),
  preventDefault() {{ middlePrevented = true; }},
}});
assert.equal(middlePrevented, false);
assert.equal(nav.curUrl(), "/achados");

// 4. popstate back/forward restores views and query params cleanly.
nav.fireDoc("click", {{
  button: 0, ctrlKey: false, metaKey: false, shiftKey: false, altKey: false, defaultPrevented: false,
  target: nav.getEl("tab-catalog"),
  preventDefault() {{}},
}});
assert.equal(nav.curUrl(), "/catalogo");
assert.equal(nav.getEl("view-catalog").style.display, "");

nav.historyObj.back();
assert.equal(nav.curUrl(), "/achados");
assert.equal(nav.getEl("view-findings").style.display, "");

nav.historyObj.back();
assert.equal(nav.curUrl(), "/");
assert.equal(nav.getEl("view-audit").style.display, "");
assert.equal(nav.getEl("tab-home").getAttribute("aria-current"), "page");

nav.historyObj.forward();
assert.equal(nav.curUrl(), "/achados");

// 5. Legacy hash URLs migrate via replaceState to clean paths without #.
for (const [legacy, expected, expectedView] of [
  ["/#achados?sev=high", "/achados?sev=high", "findings"],
  ["/#auditoria", "/", "audit"],
  ["/#catalogo?sort=data&dir=desc", "/catalogo?sort=data&dir=desc", "catalog"],
  ["/#inicio", "/", "audit"],
  ["/#auditoria?sev=high", "/achados?sev=high", "findings"],
]) {{
  const migrated = makeApp({{ initialUrl: legacy }});
  assert.equal(migrated.curUrl(), expected, `legacy ${{legacy}} should migrate to ${{expected}}`);
  assert.equal(vm.runInContext("activeView", migrated.ctx), expectedView);
}}

// 6. Compatibility path aliases normalize to root Início (#view-audit) while preserving tracking queries; legacy #auditoria?... under subpath still redirects to Findings.
for (const [initial, expected, scriptSrc] of [
  ["/inicio", "/", null],
  ["/inicio/", "/", null],
  ["/inicio/index.html", "/", null],
  ["/auditoria", "/", null],
  ["/auditoria/", "/", null],
  ["/auditoria/index.html", "/", null],
  ["/auditoria?utm_source=email", "/?utm_source=email", null],
  ["/?utm_source=email", "/?utm_source=email", null],
  [
    "/mcr-law-lean/auditoria/?utm_source=email",
    "/mcr-law-lean/?utm_source=email",
    "https://example.github.io/mcr-law-lean/assets/app.js?v=deadbeef",
  ],
  [
    "/mcr-law-lean/inicio/index.html?utm_source=email",
    "/mcr-law-lean/?utm_source=email",
    "https://example.github.io/mcr-law-lean/assets/app.js?v=deadbeef",
  ],
]) {{
  const aliasApp = makeApp({{ initialUrl: initial, scriptSrc }});
  assert.equal(aliasApp.curUrl(), expected, `${{initial}} should normalize to ${{expected}}`);
  assert.equal(aliasApp.getEl("view-audit").style.display, "");
  assert.equal(aliasApp.getEl("view-findings").style.display, "none");
  assert.equal(aliasApp.getEl("tab-home").getAttribute("aria-current"), "page");
}}

const legacyAuditSub = makeApp({{
  initialUrl: "/mcr-law-lean/#auditoria?sev=high",
  scriptSrc: "https://example.github.io/mcr-law-lean/assets/app.js?v=deadbeef",
}});
assert.equal(legacyAuditSub.curUrl(), "/mcr-law-lean/achados?sev=high");
assert.equal(legacyAuditSub.getEl("view-findings").style.display, "");
assert.equal(legacyAuditSub.getEl("view-audit").style.display, "none");

// 6b. Missing catalog redirects /catalogo cleanly to root Início (#view-audit).
const noCatApp = makeApp({{
  initialUrl: "/catalogo",
  scriptSrc: null,
}});
vm.runInContext("DATA.catalog_count = 0; applyRoute();", noCatApp.ctx);
assert.equal(noCatApp.curUrl(), "/");
assert.equal(noCatApp.getEl("view-audit").style.display, "");
assert.equal(noCatApp.getEl("tab-home").getAttribute("aria-current"), "page");

// 7. GitHub Pages 404.html fallback redirects unmatched paths to the project prefix or root without relative asset loads.
for (const [hostname, pathname, expectedTarget] of [
  ["caarlos0.github.io", "/mcr-law-lean/achados/12952", "/mcr-law-lean/"],
  ["caarlos0.github.io", "/mcr-law-lean/unmatched/deep/path", "/mcr-law-lean/"],
  ["mcr-law.example.com", "/achados/12952", "/"],
  ["mcr-law.example.com", "/unmatched/deep/path", "/"],
  ["caarlos0.github.io", "/mcr-law-lean/", null],
]) {{
  let replaced = null;
  const ctx404 = vm.createContext({{
    location: {{
      hostname,
      pathname,
      replace(target) {{ replaced = target; }},
    }},
  }});
  vm.runInContext(fallback404Script, ctx404);
  assert.equal(replaced, expectedTarget, `404 fallback for ${{hostname}}${{pathname}}`);
}}
""",
                encoding="utf-8",
            )
            proc = subprocess.run(
                [node, str(harness)], capture_output=True, text=True, check=False
            )
            self.assertEqual(
                proc.returncode, 0, f"stderr:\n{proc.stderr}\nstdout:\n{proc.stdout}"
            )

    def test_resolve_quorum_config_evidence(self) -> None:
        cfg = {"membros": 13, "regras_por_tipo": {"LC": "maioriaAbsoluta"}}
        lc = _make_meta(702, "LC", "151", "2024-04-12", materia_id=9002)
        vot = [
            {
                "id": 7002,
                "materia": 9002,
                "numero_votos_sim": 6,
                "numero_votos_nao": 5,
                "numero_votos_abstencoes": 1,
                "resultado_nome": "Aprovado",
                "resultado_natureza": "A",
            }
        ]
        achados, _ = analyze_corpus([lc], {}, quorum_config=cfg, votacoes=vot)
        qa = next(a for a in achados if a.categoria == "quorum_insuficiente")
        cfg_ev = next(ev for ev in qa.evidencias if ev.papel == "config_quorum")

        with tempfile.TemporaryDirectory() as tmp:
            cfg_path = Path(tmp) / "quorum_config.json"
            cfg_path.write_text(json.dumps(cfg), encoding="utf-8")
            ok, detail_ok = resolve_quorum_config_evidence(cfg_path, asdict(cfg_ev))
            self.assertTrue(ok, detail_ok)

            cfg_path.write_text(
                json.dumps(
                    {"membros": 15, "regras_por_tipo": {"LC": "maioriaAbsoluta"}}
                ),
                encoding="utf-8",
            )
            with self.assertRaises(ValueError):
                resolve_quorum_config_evidence(cfg_path, asdict(cfg_ev))

    def test_dotted_catalog_number_uniqueness(self) -> None:
        # Single dotted catalog number must be treated as unique (kernel-verifiable).
        lo_target = _make_meta(1234, "LO", "1.234", "2024-05-10")
        lo_src = _make_meta(1235, "LO", "900", "2020-06-15")
        ach_single, _ = _run_fixture(
            [
                (lo_src, "Art. 1º Aplica-se o art. 1º da Lei nº 1.234/2024.\n"),
                (lo_target, "Art. 1º Norma posterior.\n"),
            ]
        )
        rem_single = [a for a in ach_single if a.categoria == "remissao_futura"]
        self.assertEqual(len(rem_single), 1)
        self.assertEqual(rem_single[0].extracao, "verificada_no_kernel")

        # Two catalog entries spelled "1.234" and "1234" normalize to the same key -> ambiguous.
        lo_target_plain = _make_meta(1236, "LO", "1234", "2024-05-12")
        ach_dup, _ = _run_fixture(
            [
                (lo_src, "Art. 1º Aplica-se o art. 1º da Lei nº 1.234/2024.\n"),
                (lo_target, "Art. 1º Norma posterior A.\n"),
                (lo_target_plain, "Art. 1º Norma posterior B.\n"),
            ]
        )
        rem_dup = [a for a in ach_dup if a.categoria == "remissao_futura"]
        self.assertEqual(len(rem_dup), 1)
        self.assertEqual(rem_dup[0].extracao, "nao_verificada")
        self.assertEqual(rem_dup[0].extracao_motivo, "chave_catalogo_ambigua")

    def test_fail_closed_cross_ref_and_quorum_guards(self) -> None:
        # 1. Duplicate catalog key (LC, 10, 2010) must fail closed on promotion
        lc10_a = _make_meta(10, "LC", "10", "2010-05-10")
        lc10_b = _make_meta(11, "LC", "10", "2010-05-12")
        lc_rep = _make_meta(20, "LC", "20", "2015-03-01")
        lc_src = _make_meta(30, "LC", "30", "2020-08-10")
        ach_dup, _ = _run_fixture(
            [
                (lc10_a, "Art. 1º Base A.\n"),
                (lc10_b, "Art. 1º Base B.\n"),
                (
                    lc_rep,
                    "Art. 1º Fica revogada, na íntegra, a Lei Complementar nº 10/2010.\n",
                ),
                (lc_src, "Art. 1º Aplica-se a Lei Complementar nº 10/2010.\n"),
            ]
        )
        rem_dup = [a for a in ach_dup if a.categoria == "remissao_norma_revogada"]
        self.assertTrue(rem_dup)
        self.assertEqual(rem_dup[0].extracao, "nao_verificada")
        self.assertEqual(rem_dup[0].extracao_motivo, "chave_catalogo_ambigua")

        # 2. Written date conflicting with catalog date must fail closed
        lo_fut = _make_meta(50, "LO", "5400", "2022-01-20")
        lo_src = _make_meta(51, "LO", "900", "2018-06-15")
        ach_date_conflict, _ = _run_fixture(
            [
                (
                    lo_src,
                    "Art. 1º Aplica-se a Lei nº 5400, de 25 de janeiro de 2022.\n",
                ),
                (lo_fut, "Art. 1º Norma posterior.\n"),
            ]
        )
        rem_fut = [a for a in ach_date_conflict if a.categoria == "remissao_futura"]
        self.assertEqual(len(rem_fut), 1)
        self.assertEqual(rem_fut[0].extracao, "nao_verificada")

        # 3. Consolidated-header-only repeal: strict pre-article header upgrades to narrow
        # RemissaoCabecalhoRevogacaoConfere witness without claiming operative repeal or date,
        # while bare/inline/date-conflicting headers fail closed as nao_verificada.
        lc_hdr = _make_meta(60, "LC", "60", "2010-05-10")
        lc_ref_hdr = _make_meta(61, "LC", "61", "2020-08-10")
        ach_hdr, _ = _run_fixture(
            [
                (
                    lc_hdr,
                    "LEI COMPLEMENTAR Nº 60/2010.\n"
                    "(Revogada pela Lei Complementar nº 99/2015)\n"
                    "Art. 1º Base.\n",
                ),
                (lc_ref_hdr, "Art. 1º Aplica-se a Lei Complementar nº 60/2010.\n"),
            ]
        )
        rem_hdr = [a for a in ach_hdr if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_hdr), 1)
        self.assertEqual(rem_hdr[0].extracao, "verificada_no_kernel")
        self.assertEqual(rem_hdr[0].payload.get("modo"), "cabecalho_consolidado")
        self.assertEqual(
            rem_hdr[0].payload.get("revogadora_reportada"),
            {"tipo": "LC", "numero": 99, "ano": 2015},
        )
        for forbidden_key in (
            "revogada",
            "base_data",
            "data_corte",
            "resultado_temporal",
            "data_revogacao",
        ):
            self.assertNotIn(forbidden_key, rem_hdr[0].payload)
        self.assertIn("cabeçalho consolidado", rem_hdr[0].detalhe)
        self.assertIn("LC 99/2015", rem_hdr[0].detalhe)

        # 3b. Inline notice inside Art. 1º or after enacting clause (even when OCR drops Art. 1º)
        # must not trigger whole-norm self_revogada or any false-positive finding
        lc_inline_art = _make_meta(62, "LC", "62", "2010-05-10")
        lc_ref_inline = _make_meta(63, "LC", "63", "2020-08-10")
        ach_inline_hdr, _ = _run_fixture(
            [
                (
                    lc_inline_art,
                    "LEI COMPLEMENTAR Nº 62/2010.\n"
                    "Art. 1º Base. (Revogado pela Lei Complementar nº 99/2015)\n",
                ),
                (lc_ref_inline, "Art. 1º Aplica-se a Lei Complementar nº 62/2010.\n"),
            ]
        )
        self.assertEqual(
            [a for a in ach_inline_hdr if a.categoria == "remissao_norma_revogada"], []
        )

        lo_post_enacting = _make_meta(162, "LO", "3671", "2006-04-20")
        lo_ref_post = _make_meta(163, "LO", "4535", "2013-04-30")
        ach_post_enacting, _ = _run_fixture(
            [
                (
                    lo_post_enacting,
                    "LEI Nº 3671, DE 20 DE ABRIL DE 2006.\n"
                    "A CÂMARA MUNICIPAL APROVOU E EU, PREFEITO, SANCIONO A SEGUINTE LEI:\n"
                    "Fica instituído o Programa.\n"
                    "(Revogado pela Lei nº 5138/2019)\n",
                ),
                (
                    lo_ref_post,
                    "Art. 1º Aplica-se a Lei nº 3.671, de 20 de abril de 2006.\n",
                ),
            ]
        )
        self.assertEqual(
            [a for a in ach_post_enacting if a.categoria == "remissao_norma_revogada"],
            [],
        )

        # 3b2. Masculine (Revogado ...) before enacting clause on a feminine LO fails closed
        lo_bad_gender = _make_meta(164, "LO", "164", "2010-05-10")
        lo_ref_bg = _make_meta(165, "LO", "165", "2020-08-10")
        ach_bad_gender, _ = _run_fixture(
            [
                (
                    lo_bad_gender,
                    "LEI Nº 164/2010.\n(Revogado pela Lei nº 200/2015)\nArt. 1º Base.\n",
                ),
                (lo_ref_bg, "Art. 1º Aplica-se a Lei nº 164/2010.\n"),
            ]
        )
        rem_bg = [a for a in ach_bad_gender if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_bg), 1)
        self.assertEqual(rem_bg[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_bg[0].extracao_motivo,
            "cabecalho_consolidado_sem_clausula_operativa",
        )

        # 3c. Bare/trailing-text consolidated header must fail closed
        lc_bare = _make_meta(64, "LC", "64", "2010-05-10")
        lc_ref_bare = _make_meta(65, "LC", "65", "2020-08-10")
        ach_bare, _ = _run_fixture(
            [
                (
                    lc_bare,
                    "(Revogada pela Lei Complementar nº 99/2015 - parcialmente)\n"
                    "Art. 1º Base.\n",
                ),
                (lc_ref_bare, "Art. 1º Aplica-se a Lei Complementar nº 64/2010.\n"),
            ]
        )
        rem_bare = [a for a in ach_bare if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_bare), 1)
        self.assertEqual(rem_bare[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_bare[0].extracao_motivo,
            "cabecalho_consolidado_sem_clausula_operativa",
        )

        # 3d. Written citation date conflicting with target catalog date on header target must fail closed
        lo_hdr_dc = _make_meta(66, "LO", "3428", "2002-09-02")
        lo_ref_dc = _make_meta(67, "LO", "3805", "2007-05-10")
        ach_hdr_dc, _ = _run_fixture(
            [
                (
                    lo_hdr_dc,
                    "LEI Nº 3.428/2002.\n(Revogada pela Lei nº 4620/2013)\nArt. 1º Base.\n",
                ),
                (
                    lo_ref_dc,
                    "Art. 1º Aplica-se a Lei nº 3428, de 03 de setembro de 2002.\n",
                ),
            ]
        )
        rem_hdr_dc = [a for a in ach_hdr_dc if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_hdr_dc), 1)
        self.assertEqual(rem_hdr_dc[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_hdr_dc[0].extracao_motivo,
            "citacao_nao_decodificavel_ou_conflito_data",
        )

        # 3e. Self-revoking consolidated header (names target itself) must fail closed
        lo_self_hdr = _make_meta(68, "LO", "68", "2010-05-10")
        lo_ref_self = _make_meta(69, "LO", "69", "2020-08-10")
        ach_self_hdr, _ = _run_fixture(
            [
                (
                    lo_self_hdr,
                    "(Revogada pela Lei nº 68/2010)\nArt. 1º Base.\n",
                ),
                (lo_ref_self, "Art. 1º Aplica-se a Lei nº 68/2010.\n"),
            ]
        )
        rem_self_hdr = [
            a for a in ach_self_hdr if a.categoria == "remissao_norma_revogada"
        ]
        self.assertEqual(len(rem_self_hdr), 1)
        self.assertEqual(rem_self_hdr[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_self_hdr[0].extracao_motivo,
            "cabecalho_consolidado_sem_clausula_operativa",
        )

        # 3f. Lean renderer rejects consolidated-header payload carrying operative/date fields or unknown modo
        valid_hdr_dict = asdict(rem_hdr[0])
        valid_hdr_dict["id"] = "HDR-VAL-001"
        valid_hdr_dict["teorema"] = "hdr_val_ok"
        rendered_hdr, rendered_hdr_count = _render_module("HdrValOk", [valid_hdr_dict])
        self.assertEqual(rendered_hdr_count, 1)
        self.assertIn("RemissaoCabecalhoRevogacaoConfere", rendered_hdr)

        for bad_key, bad_val in (
            ("revogada", True),
            ("base_data", "publicacao"),
            ("data_corte", "2026-04-12"),
            ("resultado_temporal", "revogadaAteCorte"),
            ("data_revogacao", "2015-01-01"),
        ):
            forged_hdr = copy.deepcopy(valid_hdr_dict)
            forged_hdr["payload"][bad_key] = bad_val
            with self.assertRaises(ValueError):
                _render_module("HdrValForbidden", [forged_hdr])

        forged_modo = copy.deepcopy(valid_hdr_dict)
        forged_modo["payload"]["modo"] = "desconhecido"
        with self.assertRaises(ValueError):
            _render_module("HdrValBadModo", [forged_modo])

        forged_esperado = copy.deepcopy(valid_hdr_dict)
        forged_esperado["payload"]["esperado"] = "normaRevogada"
        with self.assertRaises(ValueError):
            _render_module("HdrValBadEsperado", [forged_esperado])

        # 3g. Inline notice inside ementa (describing another law) must not be treated as target header
        lo_ementa_t = _make_meta(73, "LO", "73", "2010-05-10")
        lo_ementa_s = _make_meta(74, "LO", "74", "2020-08-10")
        ach_ementa, _ = _run_fixture(
            [
                (
                    lo_ementa_t,
                    "LEI Nº 73/2010.\n"
                    "Súmula: altera a Lei nº 7/2000 (Revogada pela Lei nº 99/2015)\n"
                    "Art. 1º Base.\n",
                ),
                (lo_ementa_s, "Art. 1º Aplica-se a Lei nº 73/2010.\n"),
            ]
        )
        self.assertEqual(
            [a for a in ach_ementa if a.categoria == "remissao_norma_revogada"],
            [],
        )

        # 3h. Slash-year citation immediately followed by an unconsumed written date must fail closed
        # on BOTH the consolidated-header path and the operative repeal path.
        lc_sd_t = _make_meta(75, "LC", "75", "2010-05-10")
        lc_sd_s = _make_meta(76, "LC", "76", "2020-08-10")
        ach_sd_hdr, _ = _run_fixture(
            [
                (
                    lc_sd_t,
                    "LEI COMPLEMENTAR Nº 75, DE 10 DE MAIO DE 2010.\n"
                    "(Revogada pela Lei Complementar nº 99/2015)\n"
                    "Art. 1º Base.\n",
                ),
                (
                    lc_sd_s,
                    "Art. 1º Aplica-se a Lei Complementar nº 75/2010, de 11 de maio de 2010.\n",
                ),
            ]
        )
        rem_sd_hdr = [a for a in ach_sd_hdr if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_sd_hdr), 1)
        self.assertEqual(rem_sd_hdr[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_sd_hdr[0].extracao_motivo,
            "citacao_nao_decodificavel_ou_conflito_data",
        )

        lc_sd_rev = _make_meta(77, "LC", "77", "2015-03-01")
        ach_sd_op, _ = _run_fixture(
            [
                (lc_sd_t, "Art. 1º Base.\n"),
                (
                    lc_sd_rev,
                    "Art. 1º Fica revogada a Lei Complementar nº 75/2010.\n",
                ),
                (
                    lc_sd_s,
                    "Art. 1º Aplica-se a Lei Complementar nº 75/2010, de 11 de maio de 2010.\n",
                ),
            ]
        )
        rem_sd_op = [a for a in ach_sd_op if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_sd_op), 1)
        self.assertEqual(rem_sd_op[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_sd_op[0].extracao_motivo,
            "citacao_nao_decodificavel_ou_conflito_data",
        )

        # 4. Fixed as_of_date before repeal date -> revogadaAposCorte, does not promote
        lc_t = _make_meta(70, "LC", "70", "2010-05-10")
        lc_r = _make_meta(71, "LC", "71", "2025-03-01")
        lc_s = _make_meta(72, "LC", "72", "2020-08-10")
        ach_cutoff, summary_cutoff = analyze_corpus(
            [lc_t, lc_r, lc_s],
            {
                lc_t.urn: parse_norma_text("Art. 1º Base.\n"),
                lc_r.urn: parse_norma_text(
                    "Art. 1º Fica revogada, na íntegra, a Lei Complementar nº 70/2010.\n"
                ),
                lc_s.urn: parse_norma_text(
                    "Art. 1º Aplica-se a Lei Complementar nº 70/2010.\n"
                ),
            },
            as_of_date="2024-01-01",
        )
        self.assertEqual(summary_cutoff["data_corte"], 20240101)
        rem_cut = [a for a in ach_cutoff if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_cut), 1)
        self.assertEqual(rem_cut[0].extracao, "nao_verificada")
        self.assertEqual(rem_cut[0].extracao_motivo, "revogada_apos_corte")

        # 5. Inline undated (Revogado) article marker without external repealer stays nao_verificada
        lc_art = _make_meta(80, "LC", "80", "2010-05-10")
        lc_ref_art = _make_meta(81, "LC", "81", "2024-06-15")
        ach_inline, _ = _run_fixture(
            [
                (lc_art, "Art. 1º Um.\nArt. 2º (Revogado)\nArt. 3º Vigência.\n"),
                (
                    lc_ref_art,
                    "Art. 1º Aplica-se o art. 2º da Lei Complementar nº 80/2010.\n",
                ),
            ]
        )
        rem_inline = [
            a for a in ach_inline if a.categoria == "remissao_artigo_revogado"
        ]
        self.assertEqual(len(rem_inline), 1)
        self.assertEqual(rem_inline[0].extracao, "nao_verificada")
        self.assertEqual(rem_inline[0].extracao_motivo, "marcador_inline_sem_data")

        # 6. Quorum with duplicate vote ID fails closed
        lc_q = _make_meta(90, "LC", "90", "2024-04-12", materia_id=9900)
        cfg = {"membros": 13, "regras_por_tipo": {"LC": "maioriaAbsoluta"}}
        dup_vots = [
            {
                "id": 9901,
                "materia": 9900,
                "numero_votos_sim": 6,
                "numero_votos_nao": 5,
                "numero_votos_abstencoes": 1,
                "resultado_nome": "Aprovado",
                "resultado_natureza": "A",
            },
            {
                "id": 9901,
                "materia": 9900,
                "numero_votos_sim": 6,
                "numero_votos_nao": 5,
                "numero_votos_abstencoes": 1,
                "resultado_nome": "Aprovado",
                "resultado_natureza": "A",
            },
        ]
        ach_q, _ = analyze_corpus([lc_q], {}, quorum_config=cfg, votacoes=dup_vots)
        qa_dup = [a for a in ach_q if a.categoria == "quorum_insuficiente"]
        self.assertEqual(qa_dup, [])

        # 7. Qualified whole-law repeal must not be clipped or promoted to verificada_no_kernel (P1 #1)
        lo_base = _make_meta(100, "LO", "10", "2010-05-10")
        lo_qual = _make_meta(101, "LO", "20", "2015-03-01")
        lo_src = _make_meta(102, "LO", "30", "2020-08-10")
        ach_qual, _ = _run_fixture(
            [
                (lo_base, "Art. 1º Regra base.\n"),
                (
                    lo_qual,
                    "Art. 1º Fica revogada a Lei nº 10/2010 apenas quanto aos benefícios fiscais.\n",
                ),
                (lo_src, "Art. 1º Aplica-se a Lei nº 10/2010.\n"),
            ]
        )
        rem_qual = [a for a in ach_qual if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_qual), 1)
        self.assertEqual(rem_qual[0].extracao, "nao_verificada")
        rev_evs = [e for e in rem_qual[0].evidencias if e.papel == "revogacao_alvo"]
        self.assertTrue(rev_evs)
        self.assertIn("apenas quanto aos benefícios fiscais", rev_evs[0].trecho_exato)

        ach_unqual, _ = _run_fixture(
            [
                (lo_base, "Art. 1º Regra base.\n"),
                (lo_qual, "Art. 1º Fica revogada a Lei nº 10/2010.\n"),
                (lo_src, "Art. 1º Aplica-se a Lei nº 10/2010.\n"),
            ]
        )
        rem_unqual = [a for a in ach_unqual if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_unqual), 1)
        self.assertEqual(rem_unqual[0].extracao, "verificada_no_kernel")

        # 7b. Negated, semicolon-ended, and scan-truncated repeal clauses fail closed
        for label, rep_text, ref_text, expect_prefix in (
            (
                "negacao_inicio",
                "Não fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Não ",
            ),
            (
                "negacao_artigo",
                "Art. 1º Não fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Não ",
            ),
            (
                "negacao_atras_401_espacos",
                "Não" + (" " * 401) + "fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "ponto_e_virgula_ressalva",
                "Art. 1º Fica revogada a Lei nº 10/2010; fica ressalvado o art. 2º da mesma lei.\n",
                "Art. 1º Aplica-se o art. 2º da Lei nº 10/2010.\n",
                None,
            ),
            (
                "linha_em_branco",
                "Art. 1º Fica revogada a Lei nº 10/2010\n\napenas quanto aos benefícios fiscais.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "limite_400_chars",
                "Art. 1º Fica revogada a Lei nº 10/2010"
                + (" " * 420)
                + "apenas quanto aos benefícios fiscais.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_citacao_aspas",
                "Art. 1º Fica rejeitada a seguinte proposta: “A medida produz efeitos imediatos. Fica revogada a Lei nº 10/2010.”\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Fica rejeitada",
            ),
            (
                "proposta_rejeitada_multilinha_aspas",
                "Art. 1º Fica rejeitada a seguinte proposta:\n“A medida produz efeitos imediatos.\nArt. 2º Fica revogada a Lei nº 10/2010.”\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_aspas_simples_multilinha",
                "Art. 1º Fica rejeitada a seguinte proposta:\n‘A medida produz efeitos imediatos.\nArt. 2º Fica revogada a Lei nº 10/2010.\nArt. 3º Outra disposição.’\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_aspas_simples_retas",
                "Art. 1º Fica rejeitada a seguinte proposta:\n'A medida produz efeitos imediatos.\nArt. 2º Fica revogada a Lei nº 10/2010.\nArt. 3º Outra disposição.'\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_aspas_simples_apostrofo",
                "Art. 1º Fica rejeitada a seguinte proposta:\n‘Local: James’ Bar.\nArt. 2º Fica revogada a Lei nº 10/2010.\nArt. 3º Outra disposição.’\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_aspas_simples_minuto",
                "Art. 1º Fica rejeitada a seguinte proposta:\n'Coordenada 54° 02' oeste.\nArt. 2º Fica revogada a Lei nº 10/2010.\nArt. 3º Outra disposição.'\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_aspas_duplas_polegada",
                'Art. 1º Fica rejeitada a seguinte proposta:\n"Art. 2º O tubo mede 12" de diâmetro.\nArt. 3º Fica revogada a Lei nº 10/2010.\nArt. 4º Outra disposição."\n',
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "proposta_rejeitada_guillemet_nao_fechado",
                "Art. 1º Fica rejeitada a seguinte proposta:\n«A medida produz efeitos imediatos.\nArt. 2º Fica revogada a Lei nº 10/2010.\nArt. 3º Outra disposição.»\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "inciso_condicional_caput",
                "Art. 1º Se for constatada fraude, aplicam-se as seguintes medidas:\nI - Fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Se for constatada fraude",
            ),
            (
                "paragrafo_condicional_caput",
                "Art. 1º Se for constatada fraude, aplicam-se as seguintes medidas:\n§ 1º Fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Se for constatada fraude",
            ),
            (
                "abreviacao_condicional_etc",
                "Em caso de fraude, omissão etc. fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Em caso de fraude",
            ),
            (
                "abreviacao_desconhecida_minuscula",
                "Salvo decisão adm. fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                "Salvo decisão",
            ),
            (
                "digitos_nao_ascii_revogacao",
                "Art. 1º Fica revogada a Lei nº 10/٢٠١٠.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
            (
                "digitos_nao_ascii_citacao",
                "Art. 1º Fica revogada a Lei nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/٢٠١٠.\n",
                None,
            ),
            (
                "espaco_unicode_nao_suportado",
                "Art. 1º Fica revogada a Lei\u2003nº 10/2010.\n",
                "Art. 1º Aplica-se a Lei nº 10/2010.\n",
                None,
            ),
        ):
            with self.subTest(repeal_guard=label):
                ach_guard, _ = _run_fixture(
                    [
                        (lo_base, "Art. 1º Regra base.\nArt. 2º Regra ressalvada.\n"),
                        (lo_qual, rep_text),
                        (lo_src, ref_text),
                    ]
                )
                rem_guard = [
                    a for a in ach_guard if a.categoria == "remissao_norma_revogada"
                ]
                self.assertEqual(len(rem_guard), 1)
                self.assertEqual(rem_guard[0].extracao, "nao_verificada")
                if expect_prefix is not None:
                    rev_evs_g = [
                        e
                        for e in rem_guard[0].evidencias
                        if e.papel == "revogacao_alvo"
                    ]
                    self.assertTrue(rev_evs_g)
                    self.assertTrue(
                        rev_evs_g[0].trecho_exato.startswith(expect_prefix),
                        rev_evs_g[0].trecho_exato,
                    )

        # 7b1. Balanced guillemet quotation in a prior article does not block a later repeal witness (P2)
        ach_guil, _ = _run_fixture(
            [
                (lo_base, "Art. 1º Regra base.\n"),
                (
                    lo_qual,
                    "Art. 1º Fica instituído o programa «Cidade Limpa».\nArt. 2º Fica revogada a Lei nº 10/2010.\n",
                ),
                (lo_src, "Art. 1º Aplica-se a Lei nº 10/2010.\n"),
            ]
        )
        rem_guil = [a for a in ach_guil if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_guil), 1)
        self.assertEqual(rem_guil[0].extracao, "verificada_no_kernel")

        # 7b2. Nonbreaking space (U+00A0) in repeal clause verifies identically in Python and Lean (P2)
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

        # 7c. Configured DL quorum shortfall generates a valid Lean kernel witness (P2)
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

        # 8. Uppercase final article (`ART. 4º`) must never be certified as missing in the kernel (P1 #2)
        lo_upper = _make_meta(110, "LO", "40", "2010-05-10")
        lo_ref_upper = _make_meta(111, "LO", "41", "2020-08-10")
        ach_upper, _ = _run_fixture(
            [
                (
                    lo_upper,
                    "Art. 1º Primeira regra.\n"
                    "Art. 2º Segunda regra.\n"
                    "Art. 3º Terceira regra.\n"
                    "ART. 4º Esta Lei entra em vigor na data de sua publicação.\n",
                ),
                (lo_ref_upper, "Art. 1º Aplica-se o art. 4º da Lei nº 40/2010.\n"),
            ]
        )
        rem_upper = [
            a for a in ach_upper if a.categoria == "remissao_artigo_inexistente"
        ]
        for finding in rem_upper:
            self.assertEqual(finding.extracao, "nao_verificada")
            self.assertEqual(
                finding.extracao_motivo, "ausencia_sem_cobertura_integral_no_kernel"
            )
            forged = asdict(finding)
            forged["extracao"] = "verificada_no_kernel"
            with self.assertRaises(ValueError):
                _render_module("ForgedMissingArt", [forged])

    def test_fallback_duplicates_prove_all_designators_and_reject_empty(self) -> None:
        base_ev = {
            "papel": "recorte_estrutural",
            "tipo_fonte": "texto_extraido",
            "urn": "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-15;9001",
            "source_id": 9001,
            "snapshot": "txt/9001.txt",
            "sha256": "0" * 64,
            "trecho_exato": "Art. 1º A.",
            "inicio": 0,
            "fim": 10,
            "linha_inicio": 1,
            "linha_fim": 1,
            "ponteiro_json": "",
        }
        cases = [
            (
                "numeracao_duplicada",
                "artigos_ordem",
                [100, 200, 100, 300, 200],
                [100, 200],
            ),
            ("paragrafo_duplicado", "sequencia", [100, 200, 100, 200], [100, 200]),
            ("inciso_duplicado", "sequencia", [400, 500, 400, 600, 500], [400, 500]),
            ("alinea_duplicada", "sequencia", [100, 200, 300, 100, 200], [100, 200]),
        ]
        for cat, seq_key, seq, dups in cases:
            with self.subTest(categoria=cat):
                item = {
                    "id": f"FB-{cat}",
                    "categoria": cat,
                    "grau": "certo",
                    "norma_origem": "LO 9001/2024",
                    "detalhe": "Duplicidade sintética",
                    "teorema": f"fb_{cat}",
                    "payload": {seq_key: seq, "duplicados": dups},
                    "evidencias": [base_ev],
                    "extracao": "nao_verificada",
                }
                content, count = _render_module("FallbackDups", [item])
                self.assertEqual(count, 1)
                seq_str = ", ".join(str(x) for x in seq)
                dups_str = ", ".join(str(x) for x in dups)
                self.assertIn(
                    f"BrLaw.todosDuplicados [{seq_str}] [{dups_str}] = true", content
                )
                self.assertNotIn("BrLaw.duplicados", content)

                empty_item = dict(item, payload={seq_key: seq, "duplicados": []})
                with self.assertRaises(ValueError):
                    _render_module("FallbackDupsEmpty", [empty_item])

    def test_clausula_revogacao_generica_verified_extraction_and_validation(
        self,
    ) -> None:
        for phrase in (
            "Revogam-se as disposições em contrário",
            "revogadas as\ndisposições em\ncontrário",
            "revogada as disposicoes em contrario",
            "Revogam-se    as Disposições em contrário",
        ):
            with self.subTest(valid_phrase=phrase):
                self.assertTrue(is_generic_repeal_clause_strict(phrase))

        for bad_phrase in (
            "",
            "Esta Lei entra em vigor na data",
            " Revogam-se as disposições em contrário",
            "Revogam-se as disposições em contrário ",
            "Revogam-se as disposições em contrário, especialmente a Lei 1/2000",
            "Revogam as disposições em contrário",
        ):
            with self.subTest(invalid_phrase=bad_phrase):
                self.assertFalse(is_generic_repeal_clause_strict(bad_phrase))

        meta = _make_meta(
            9201, "LO", "9201", "2001-04-27", data_publicacao="2001-04-28"
        )
        text = "Art. 1º Disposição.\nArt. 2º Esta Lei entra em vigor, revogadas as\ndisposicoes em contrario.\n"
        achados, _ = _run_fixture([(meta, text)])
        rev_gen = [a for a in achados if a.categoria == "clausula_revogacao_generica"]
        self.assertEqual(len(rev_gen), 1)
        self.assertEqual(rev_gen[0].extracao, "verificada_no_kernel")
        content, count = _render_module("RevGenVerified", [asdict(rev_gen[0])])
        self.assertEqual(count, 1)
        self.assertIn("BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere", content)
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # Python validation rejects forged clause quote, pre-cutoff date, and mismatched source_id.
        base_dict = asdict(rev_gen[0])
        forged_phrase = json.loads(json.dumps(base_dict))
        forged_phrase["evidencias"][0]["trecho_exato"] = (
            "Esta Lei entra em vigor na data"
        )
        forged_phrase["evidencias"][0]["fim"] = forged_phrase["evidencias"][0][
            "inicio"
        ] + len(forged_phrase["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("RevGenBadPhrase", [forged_phrase])

        forged_cutoff = json.loads(json.dumps(base_dict))
        forged_cutoff["evidencias"][1]["trecho_exato"] = '"data":"2001-04-26"'
        forged_cutoff["payload"]["data_norma"] = 20010426
        with self.assertRaises(ValueError):
            _render_module("RevGenBadCutoff", [forged_cutoff])

        forged_source = json.loads(json.dumps(base_dict))
        forged_source["evidencias"][1]["source_id"] = 99999
        with self.assertRaises(ValueError):
            _render_module("RevGenBadSource", [forged_source])

    def test_vigencia_anterior_sancao_verified_extraction_and_guardrails(self) -> None:
        self.assertEqual(
            decode_fixed_vigencia_clause_strict(
                "Esta LEl entrará em vigor em 1° de fevereiro de 2016."
            ),
            (20160201, False),
        )
        self.assertEqual(
            decode_fixed_vigencia_clause_strict(
                "Esta Lei entrará em vigor a partir de 1° de janeiro de 2000,\nrevogadas as disposições em contrário."
            ),
            (20000101, False),
        )
        self.assertEqual(
            decode_fixed_vigencia_clause_strict(
                "Esta Lei entra em vigor em 1º de fevereiro de 2016, com efeitos retroativos."
            ),
            (20160201, True),
        )
        self.assertIsNone(
            decode_fixed_vigencia_clause_strict(
                "Esta Lei entra em vigor na data de sua publicação, retroagindo seus efeitos a 1º de fevereiro de 2016."
            )
        )
        self.assertEqual(
            decode_signature_date_strict(
                "Gabinete do Prefeito do Município de Marechal Cândido Rondon, Estado do\nParaná, em 18 de fevereiro de 2016."
            ),
            20160218,
        )
        self.assertEqual(
            decode_signature_date_strict("GABINETE DO PRESIDENTE, 10 de março de 2000"),
            20000310,
        )
        self.assertIsNone(decode_signature_date_strict("Art. 1º 10 de março de 2000"))

        # True violation: both SAPL catalog date and internal signature strictly after fixed vigência
        meta_bad = _make_meta(9210, "LO", "9210", "2016-02-18", data_publicacao=None)
        text_bad = (
            "Art. 1º Regra.\n"
            "Art. 4º Esta LEl entrará em vigor em 1° de fevereiro de 2016.\n"
            "Gabinete do Prefeito do Município de Marechal Cândido Rondon, Estado do\n"
            "Paraná, em 18 de fevereiro de 2016.\n"
        )
        achados, _ = _run_fixture([(meta_bad, text_bad)])
        vig_hits = [a for a in achados if a.categoria == "vigencia_anterior_sancao"]
        self.assertEqual(len(vig_hits), 1)
        self.assertEqual(vig_hits[0].extracao, "verificada_no_kernel")
        self.assertEqual(
            [ev.papel for ev in vig_hits[0].evidencias],
            ["clausula_vigencia", "data_assinatura_texto", "data_sancao_catalogo"],
        )
        content, count = _render_module("VigAntVerified", [asdict(vig_hits[0])])
        self.assertEqual(count, 1)
        self.assertIn("BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere", content)
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # True violation with preceding article deadline mentioning Câmara Municipal
        meta_deadline = _make_meta(
            9220, "LO", "9220", "2016-02-18", data_publicacao=None
        )
        text_deadline = (
            "Art. 1º A proposta será elaborada pela Câmara Municipal e encaminhada ao Executivo "
            "até a data de 15 de março de 2016.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de fevereiro de 2016.\n"
            "Gabinete do Prefeito, em 18 de fevereiro de 2016.\n"
        )
        achados_dl, _ = _run_fixture([(meta_deadline, text_deadline)])
        dl_hits = [a for a in achados_dl if a.categoria == "vigencia_anterior_sancao"]
        self.assertEqual(len(dl_hits), 1)
        self.assertEqual(dl_hits[0].extracao, "verificada_no_kernel")
        self.assertEqual(dl_hits[0].payload["data_vigencia"], 20160201)
        self.assertEqual(dl_hits[0].payload["data_assinatura_texto"], 20160218)

        # Guardrail 1: SAPL catalog error (signature <= vigência) must not fire
        meta_sapl_err = _make_meta(
            9211, "LO", "9211", "2013-05-11", data_publicacao=None
        )
        text_sapl_err = (
            "Art. 1º Regra.\n"
            "Art. 2º Esta Lei entra em vigor no dia 1° de maio de 2013.\n"
            "Gabinete do Prefeito, em 22 de abril de 2013.\n"
        )
        achados_err, _ = _run_fixture([(meta_sapl_err, text_sapl_err)])
        self.assertEqual(
            [a for a in achados_err if a.categoria == "vigencia_anterior_sancao"], []
        )

        # Guardrail 2: proper retroactivity technique must not fire
        text_retro_ok = (
            "Art. 1º Regra.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação, "
            "retroagindo seus efeitos a 1º de fevereiro de 2016.\n"
            "Gabinete do Prefeito, em 18 de fevereiro de 2016.\n"
        )
        achados_retro_ok, _ = _run_fixture([(meta_bad, text_retro_ok)])
        self.assertEqual(
            [a for a in achados_retro_ok if a.categoria == "vigencia_anterior_sancao"],
            [],
        )

        # Distinction from publicacao_anterior_sancao
        meta_pub_ant = _make_meta(
            9212, "LO", "9212", "2020-05-10", data_publicacao="2020-05-01"
        )
        text_pub_ant = (
            "Art. 1º Regra.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
            "Gabinete do Prefeito, em 10 de maio de 2020.\n"
        )
        achados_pub, _ = _run_fixture([(meta_pub_ant, text_pub_ant)])
        self.assertEqual(
            len(
                [a for a in achados_pub if a.categoria == "publicacao_anterior_sancao"]
            ),
            1,
        )
        self.assertEqual(
            [a for a in achados_pub if a.categoria == "vigencia_anterior_sancao"], []
        )

        # Negative 4: express effects-date phrase without retroag-/retroativ- word
        self.assertEqual(
            decode_fixed_vigencia_clause_strict(
                "Esta Lei entra em vigor em 1º de fevereiro de 2016, com efeitos a contar de 1º de fevereiro de 2016."
            ),
            (20160201, True),
        )
        meta_effects = _make_meta(
            9216, "LO", "9216", "2016-02-18", data_publicacao=None
        )
        text_effects = (
            "LEI Nº 9216, DE 18 DE FEVEREIRO DE 2016.\n"
            "Art. 1º Fica autorizada a revisao.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de fevereiro de 2016, "
            "com efeitos a contar de 1º de fevereiro de 2016.\n"
            "Gabinete do Prefeito, em 18 de fevereiro de 2016.\n"
        )
        achados_eff, _ = _run_fixture([(meta_effects, text_effects)])
        self.assertEqual(
            [a for a in achados_eff if a.categoria == "vigencia_anterior_sancao"], []
        )

        # Negative 5: host law closes normally, followed by attached protocol without ANEXO heading
        for idx, (host_closing, proto_closing) in enumerate(
            (
                (
                    "Gabinete do Prefeito, em 18 de fevereiro de 2016.",
                    "Gabinete do Presidente, 20 de fevereiro de 2016.",
                ),
                (
                    "Câmara Municipal de Marechal Cândido Rondon, em 18 de fevereiro de 2016.",
                    "Prefeitura Municipal, em 20 de fevereiro de 2016.",
                ),
                (
                    "Prefeitura Municipal de Marechal Cândido Rondon, em 18 de fevereiro de 2016.",
                    "Câmara Municipal, em 20 de fevereiro de 2016.",
                ),
            )
        ):
            sid = 9217 + idx
            meta_attached = _make_meta(
                sid, "LO", str(sid), "2016-02-18", data_publicacao=None
            )
            text_attached = (
                f"LEI Nº {sid}, DE 18 DE FEVEREIRO DE 2016.\n"
                "Art. 1º Fica ratificado o protocolo anexo.\n"
                "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
                f"{host_closing}\n"
                "PROTOCOLO DE INTENÇÕES\n"
                "Cláusula 10ª Esta Lei entra em vigor em 1º de fevereiro de 2016.\n"
                f"{proto_closing}\n"
            )
            achados_att, _ = _run_fixture([(meta_attached, text_attached)])
            self.assertEqual(
                [a for a in achados_att if a.categoria == "vigencia_anterior_sancao"],
                [],
            )

        # Validation rejects tampered evidence
        base_dict = asdict(vig_hits[0])
        for forged_text in (
            "Esta Lei entra em vigor em 1° de fevereiro de 2016, com efeitos retroativos.",
            "Esta Lei entra em vigor em 1º de fevereiro de 2016, com efeitos a contar de 1º de fevereiro de 2016.",
        ):
            forged_retro = json.loads(json.dumps(base_dict))
            forged_retro["evidencias"][0]["trecho_exato"] = forged_text
            forged_retro["evidencias"][0]["fim"] = forged_retro["evidencias"][0][
                "inicio"
            ] + len(forged_text)
            with self.assertRaises(ValueError):
                _render_module("VigAntBadRetro", [forged_retro])

        forged_sha = json.loads(json.dumps(base_dict))
        forged_sha["evidencias"][1]["sha256"] = "f" * 64
        with self.assertRaises(ValueError):
            _render_module("VigAntBadSha", [forged_sha])

    def test_vinculacao_salario_minimo_verified_extraction_and_validation(self) -> None:
        valid_cases = (
            (
                "bolsa de estágio equivalente a 85% (oitenta e cinco por cento) do salário mínimo",
                8500,
            ),
            (
                "auxílio-transporte no valor equivalente a 10% (dez por cento) do salário mínimo",
                1000,
            ),
            (
                "bolsa de estágio equivalente a 1,25 (um vírgula vinte e cinco) salário mínimo",
                12500,
            ),
            ("subsídio financeiro acrescido de ½ salário mínimo", 5000),
            (
                "adicional de insalubridade incide à razão de 20% sobre o salário mínimo",
                2000,
            ),
            (
                "adicional de insalubridade na ordem de 20% (vinte por cento) sobre o valor do salário mínimo",
                2000,
            ),
            (
                "adicional de insalubridade será calculado com base no salário mínimo",
                10000,
            ),
            (
                "adicional de insalubridade tem como base de cálculo o salário mínimo",
                10000,
            ),
            ("auxílio financeiro em importância não superior ao salário mínimo", 10000),
            (
                "Os membros do Conselho Deliberativo receberão auxílio financeiro para exercício de suas funções e comparecimento à reuniões ordinárias em importância não superior ao salário mínimo vigente, sendo vedada a remuneração para comparecimento a sessões extraordinárias.",
                10000,
            ),
            ("subvenção financeira de até três salários mínimos", 30000),
        )
        for phrase, expected_bps in valid_cases:
            with self.subTest(valid_sm=phrase):
                self.assertTrue(is_sm_indexation_clause_strict(phrase))
                self.assertEqual(decode_sm_multiplier_bps_strict(phrase), expected_bps)

        # OCR corruption ("sobre 0 valor do") or unparsed token before a percentage
        # must never silently fall back to 10000 bps (100% of minimum wage).
        for unparsed_pct_phrase in (
            "adicional de insalubridade na ordem de 20% (vinte por cento) sobre 0 valor do salário mínimo",
            "adicional de insalubridade na ordem de 20% sobre x valor do salário mínimo",
        ):
            with self.subTest(unparsed_pct_sm=unparsed_pct_phrase):
                self.assertIsNone(decode_sm_multiplier_bps_strict(unparsed_pct_phrase))

        rejected_cases = (
            "",
            " bolsa de 85% do salário mínimo",
            "bolsa de 85% do salário mínimo ",
            "multa de 5 (cinco) salários mínimos",
            "A infração sujeita o infrator a multa de 5 (cinco) salários mínimos vigentes",
            "O adicional de insalubridade não será calculado com base no salário mínimo",
            "O adicional de insalubridade não tem como base de cálculo o salário mínimo",
            "É vedada a vinculação da bolsa de estágio ao salário mínimo",
            "A vinculação da bolsa de estágio ao salário mínimo é vedada",
            "O auxílio será pago em valor fixo, sem qualquer vinculação ao salário mínimo",
            "O auxílio será pago em valor fixo, sem vinculação ao salário mínimo",
            "O servidor mencionou o salário mínimo em sua declaração de auxílio",
            "isenção de taxa para renda familiar de até 3 salários mínimos",
            "benefício assistencial para renda per capita inferior a ½ salário mínimo",
            "nenhum servidor receberá vencimento abaixo do salário mínimo",
            "fica assegurado o piso salarial nunca inferior ao salário mínimo",
            "débitos judiciais de até 10 salários mínimos serão pagos por RPV",
            "benefício de prestação continuada (BPC/LOAS) de 1 salário mínimo",
            "menciona o salário mínimo em exposição de motivos sem indexação",
        )
        for bad_phrase in rejected_cases:
            with self.subTest(rejected_sm=bad_phrase):
                self.assertFalse(is_sm_indexation_clause_strict(bad_phrase))

        # Exact CF/88 boundary: 1988-10-05 emits finding, 1988-10-04 does not.
        meta_on = _make_meta(
            9301, "LO", "9301", "1988-10-05", data_publicacao="1988-10-06"
        )
        meta_pre = _make_meta(
            9302, "LO", "9302", "1988-10-04", data_publicacao="1988-10-05"
        )
        text = "Art. 1º Fica instituído auxílio-transporte no valor equivalente a 2 (dois) salários mínimos.\n"
        ach_on, _ = _run_fixture([(meta_on, text)])
        ach_pre, _ = _run_fixture([(meta_pre, text)])
        vsm_on = [a for a in ach_on if a.categoria == "vinculacao_salario_minimo"]
        vsm_pre = [a for a in ach_pre if a.categoria == "vinculacao_salario_minimo"]
        self.assertEqual(len(vsm_on), 1)
        self.assertEqual(len(vsm_pre), 0)
        self.assertEqual(vsm_on[0].extracao, "verificada_no_kernel")
        self.assertEqual(
            vsm_on[0].payload,
            {
                "data_norma": 19881005,
                "uso": "indexadorAuxilioBolsaTaxa",
                "multiplicador_bps": 20000,
            },
        )

        content, count = _render_module("VincSMVerified", [asdict(vsm_on[0])])
        self.assertEqual(count, 1)
        self.assertIn("BrLaw.Evidencia.VinculacaoSalarioMinimoConfere", content)

        # Corpus positive control: LO 4542/2013 with unrelated trailing prohibition ('sendo vedada ...').
        lo4542_meta = _make_meta(
            1579, "LO", "4542", "2013-05-03", data_publicacao="2013-05-04"
        )
        lo4542_text = (
            "Art. 4º Os membros do Conselho Deliberativo receberão auxílio financeiro para exercício "
            "de suas funções e comparecimento à reuniões ordinárias em importância não superior ao "
            "salário mínimo vigente, sendo vedada a remuneração para comparecimento a sessões extraordinárias.\n"
        )
        ach_4542, _ = _run_fixture([(lo4542_meta, lo4542_text)])
        vsm_4542 = [a for a in ach_4542 if a.categoria == "vinculacao_salario_minimo"]
        self.assertEqual(len(vsm_4542), 1)
        self.assertEqual(vsm_4542[0].extracao, "verificada_no_kernel")
        self.assertEqual(vsm_4542[0].payload["multiplicador_bps"], 10000)

        # Express negation ('não tem como base de cálculo') vs affirmative counterpart.
        neg_meta = _make_meta(
            9304, "LO", "9304", "2023-03-16", data_publicacao="2023-03-17"
        )
        ach_aff, _ = _run_fixture(
            [
                (
                    neg_meta,
                    "Art. 1º O adicional de insalubridade tem como base de cálculo o salário mínimo.\n",
                )
            ]
        )
        ach_neg, _ = _run_fixture(
            [
                (
                    neg_meta,
                    "Art. 1º O adicional de insalubridade não tem como base de cálculo o salário mínimo.\n",
                )
            ]
        )
        vsm_aff = [a for a in ach_aff if a.categoria == "vinculacao_salario_minimo"]
        vsm_neg = [a for a in ach_neg if a.categoria == "vinculacao_salario_minimo"]
        self.assertEqual(len(vsm_aff), 1)
        self.assertEqual(vsm_aff[0].extracao, "verificada_no_kernel")
        self.assertEqual(vsm_aff[0].payload["multiplicador_bps"], 10000)
        self.assertEqual(len(vsm_neg), 0)
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # Python validation rejects forged clause, forged multiplier, pre-CF/88 cutoff, and mismatched source_id.
        base_dict = asdict(vsm_on[0])
        forged_phrase = json.loads(json.dumps(base_dict))
        forged_phrase["evidencias"][0]["trecho_exato"] = (
            "renda familiar de até 2 salários mínimos"
        )
        forged_phrase["evidencias"][0]["fim"] = forged_phrase["evidencias"][0][
            "inicio"
        ] + len(forged_phrase["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("VincSMBadPhrase", [forged_phrase])

        forged_bps = json.loads(json.dumps(base_dict))
        forged_bps["payload"]["multiplicador_bps"] = 30000
        with self.assertRaises(ValueError):
            _render_module("VincSMBadBps", [forged_bps])

        forged_cutoff = json.loads(json.dumps(base_dict))
        forged_cutoff["evidencias"][1]["trecho_exato"] = '"data":"1988-10-04"'
        forged_cutoff["payload"]["data_norma"] = 19881004
        with self.assertRaises(ValueError):
            _render_module("VincSMBadCutoff", [forged_cutoff])

        forged_source = json.loads(json.dumps(base_dict))
        forged_source["evidencias"][1]["source_id"] = 99999
        with self.assertRaises(ValueError):
            _render_module("VincSMBadSource", [forged_source])

    def test_anterioridade_tributaria_extraction_validation_and_controls(self) -> None:
        # 1. Irretroatividade + anterioridade anual + noventena (LO 5174/2020 pattern)
        meta_retro = _make_meta(
            9301,
            "LO",
            "9301",
            "2020-04-23",
            data_publicacao="2020-04-24",
            ementa="Dispõe sobre a Planta Genérica de Valores do IPTU.",
        )
        text_retro = (
            "Art. 1º Fica aprovada a Planta Genérica de Valores para fins de cálculo do IPTU.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação, com efeitos a partir de 1º de janeiro de 2020.\n"
        )
        ach_retro, _ = _run_fixture([(meta_retro, text_retro)])
        hits_retro = [
            a
            for a in ach_retro
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_retro), 1)
        self.assertEqual(hits_retro[0].extracao, "verificada_no_kernel")
        self.assertEqual(hits_retro[0].payload["especie"], "iptuBaseCalculo")
        self.assertIn("irretroatividade", hits_retro[0].payload["violacoes"])
        self.assertIn("anterioridade_anual", hits_retro[0].payload["violacoes"])
        self.assertNotIn("noventena", hits_retro[0].payload["violacoes"])

        # 2. Post-EC 42/2003 noventena-only violation (10-day vacatio into next year)
        meta_nov = _make_meta(
            9302,
            "LC",
            "9302",
            "2003-12-22",
            data_publicacao=None,
            ementa="Institui a taxa de expediente municipal.",
        )
        text_nov = (
            "Art. 1º Fica instituída a taxa de expediente municipal no valor de R$ 20,00.\n"
            "Art. 2º Esta Lei entrará em vigor a partir de 01 de janeiro de 2004.\n"
        )
        ach_nov, _ = _run_fixture([(meta_nov, text_nov)])
        hits_nov = [
            a
            for a in ach_nov
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_nov), 1)
        self.assertEqual(hits_nov[0].payload["violacoes"], ["noventena"])
        self.assertEqual(hits_nov[0].evidencias[2].ponteiro_json, "/data")

        # 3. Pre-EC 42/2003 (before 2003-12-19) with next-year vacatio -> clean (no noventena yet)
        meta_pre_ec42 = _make_meta(
            9303,
            "LC",
            "9303",
            "2003-12-18",
            data_publicacao="2003-12-18",
            ementa="Institui a taxa de expediente municipal.",
        )
        ach_pre_ec42, _ = _run_fixture([(meta_pre_ec42, text_nov)])
        self.assertFalse(
            any(
                a.categoria == "anterioridade_e_irretroatividade_tributaria"
                for a in ach_pre_ec42
            )
        )

        # 4. Safeguard clause referencing CF/88 art. 150, III -> clean
        meta_safe = _make_meta(
            9304,
            "LC",
            "9304",
            "2019-11-10",
            data_publicacao="2019-11-11",
            ementa="Majora alíquota do ISSQN.",
        )
        text_safe = (
            "Art. 1º Fica majorada a alíquota do ISSQN para 5%.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação, observado o art. 150, III da Constituição Federal.\n"
        )
        ach_safe, _ = _run_fixture([(meta_safe, text_safe)])
        self.assertFalse(
            any(
                a.categoria == "anterioridade_e_irretroatividade_tributaria"
                for a in ach_safe
            )
        )

        # 4b. Negative control: disclosure-only IPTU bill rule (no tax institution or increase)
        meta_disclosure = _make_meta(
            9306,
            "LO",
            "9306",
            "2024-11-19",
            data_publicacao="2024-11-20",
            ementa="Dispõe sobre informações obrigatórias no carnê do IPTU.",
        )
        text_disclosure = (
            "Art. 1º O carnê do IPTU deverá informar a alíquota vigente e o prazo para pagamento.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        ach_disclosure, _ = _run_fixture([(meta_disclosure, text_disclosure)])
        self.assertFalse(
            any(
                a.categoria == "anterioridade_e_irretroatividade_tributaria"
                for a in ach_disclosure
            )
        )

        # 4c. Negative control: distinct general commencement date vs express compliant tax-effects date
        meta_eff = _make_meta(
            9307,
            "LC",
            "9307",
            "2024-11-19",
            data_publicacao="2024-11-20",
            ementa="Altera a alíquota do ISSQN no Município.",
        )
        text_eff = (
            "Art. 1º Fica majorada a alíquota do ISSQN para 5%.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de dezembro de 2024, produzindo efeitos tributários a partir de 1º de abril de 2025.\n"
        )
        ach_eff, _ = _run_fixture([(meta_eff, text_eff)])
        self.assertFalse(
            any(
                a.categoria == "anterioridade_e_irretroatividade_tributaria"
                for a in ach_eff
            )
        )

        # 4d. Negative control: December IPTU tax-base increase without PGV naming, effective Jan 1 next year
        # (CF/88 art. 150 § 1º exempts base de cálculo do IPTU from noventena)
        meta_iptu_base = _make_meta(
            9308,
            "LO",
            "9308",
            "2024-12-19",
            data_publicacao="2024-12-20",
            ementa="Altera a base de cálculo do IPTU.",
        )
        text_iptu_base = (
            "Art. 1º Fica majorada a base de cálculo do IPTU.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
        )
        ach_iptu_base, _ = _run_fixture([(meta_iptu_base, text_iptu_base)])
        self.assertFalse(
            any(
                a.categoria == "anterioridade_e_irretroatividade_tributaria"
                for a in ach_iptu_base
            )
        )
        # Same-year immediate IPTU base increase (no PGV) still flags annual anteriority as iptuBaseCalculo
        text_iptu_base_imm = (
            "Art. 1º Fica majorada a base de cálculo do IPTU.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        ach_iptu_base_imm, _ = _run_fixture([(meta_iptu_base, text_iptu_base_imm)])
        hits_iptu_base_imm = [
            a
            for a in ach_iptu_base_imm
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_iptu_base_imm), 1)
        self.assertEqual(hits_iptu_base_imm[0].payload["especie"], "iptuBaseCalculo")
        self.assertEqual(
            hits_iptu_base_imm[0].payload["violacoes"], ["anterioridade_anual"]
        )

        # Explicit IPTU rate increase in December effective Jan 1 next year flags noventena as iptuAliquota
        meta_iptu_aliq = _make_meta(
            9309,
            "LO",
            "9309",
            "2024-12-19",
            data_publicacao="2024-12-20",
            ementa="Altera a alíquota do IPTU.",
        )
        text_iptu_aliq = (
            "Art. 1º Fica majorada a alíquota do IPTU para 2%.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
        )
        ach_iptu_aliq, _ = _run_fixture([(meta_iptu_aliq, text_iptu_aliq)])
        hits_iptu_aliq = [
            a
            for a in ach_iptu_aliq
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_iptu_aliq), 1)
        self.assertEqual(hits_iptu_aliq[0].payload["especie"], "iptuAliquota")
        self.assertEqual(hits_iptu_aliq[0].payload["violacoes"], ["noventena"])

        # 4e. Negative control: IPTU base increase with unchanged rates ("mantidas as alíquotas vigentes")
        meta_iptu_kept = _make_meta(
            9310,
            "LO",
            "9310",
            "2024-12-19",
            data_publicacao="2024-12-20",
            ementa="Altera a base de cálculo do IPTU.",
        )
        text_iptu_kept = (
            "Art. 1º Fica majorada a base de cálculo do IPTU, mantidas as alíquotas vigentes.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
        )
        ach_iptu_kept, _ = _run_fixture([(meta_iptu_kept, text_iptu_kept)])
        self.assertFalse(
            any(
                a.categoria == "anterioridade_e_irretroatividade_tributaria"
                for a in ach_iptu_kept
            )
        )

        # Positive control: clause raising BOTH IPTU base and rate flags noventena as iptuAliquota
        meta_iptu_both = _make_meta(
            9311,
            "LO",
            "9311",
            "2024-12-19",
            data_publicacao="2024-12-20",
            ementa="Altera a base de cálculo e a alíquota do IPTU.",
        )
        text_iptu_both = (
            "Art. 1º Fica majorada a base de cálculo e a alíquota do IPTU para 2%.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
        )
        ach_iptu_both, _ = _run_fixture([(meta_iptu_both, text_iptu_both)])
        hits_iptu_both = [
            a
            for a in ach_iptu_both
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_iptu_both), 1)
        self.assertEqual(hits_iptu_both[0].payload["especie"], "iptuAliquota")
        self.assertEqual(hits_iptu_both[0].payload["violacoes"], ["noventena"])

        # Positive control: spelled-out full IPTU tax name in rate phrase still flags noventena
        meta_iptu_full = _make_meta(
            9312,
            "LO",
            "9312",
            "2024-12-19",
            data_publicacao="2024-12-20",
            ementa="Altera a alíquota do Imposto Predial e Territorial Urbano.",
        )
        text_iptu_full = (
            "Art. 1º A alíquota do Imposto Predial e Territorial Urbano (IPTU) fica majorada para 2%.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
        )
        ach_iptu_full, _ = _run_fixture([(meta_iptu_full, text_iptu_full)])
        hits_iptu_full = [
            a
            for a in ach_iptu_full
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_iptu_full), 1)
        self.assertEqual(hits_iptu_full[0].payload["especie"], "iptuAliquota")
        self.assertEqual(hits_iptu_full[0].payload["violacoes"], ["noventena"])

        # Positive control: official IPTU name without the IPTU acronym in text or ementa
        meta_iptu_official = _make_meta(
            9313,
            "LO",
            "9313",
            "2024-12-19",
            data_publicacao="2024-12-20",
            ementa="Altera a alíquota do Imposto sobre a Propriedade Predial e Territorial Urbana.",
        )
        text_iptu_official = (
            "Art. 1º A alíquota do Imposto sobre a Propriedade Predial e Territorial Urbana fica majorada para 2%.\n"
            "Art. 2º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
        )
        ach_iptu_official, _ = _run_fixture([(meta_iptu_official, text_iptu_official)])
        hits_iptu_official = [
            a
            for a in ach_iptu_official
            if a.categoria == "anterioridade_e_irretroatividade_tributaria"
        ]
        self.assertEqual(len(hits_iptu_official), 1)
        self.assertEqual(hits_iptu_official[0].payload["especie"], "iptuAliquota")
        self.assertEqual(hits_iptu_official[0].payload["violacoes"], ["noventena"])
        self.assertEqual(hits_iptu_official[0].extracao, "verificada_no_kernel")

        # 5. Python validation rejects forged tax clause, vigência, pub date, and source_id
        content, count = _render_module("AntTribVerified", [asdict(hits_retro[0])])
        self.assertEqual(count, 1)
        self.assertIn("BrLaw.Evidencia.AnterioridadeTributariaConfere", content)
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        base_dict = asdict(hits_retro[0])
        for label, mutator in (
            (
                "bad_tax",
                lambda d: d["evidencias"][0].update(
                    trecho_exato="Art. 1º Disposição administrativa."
                ),
            ),
            (
                "bad_vig",
                lambda d: d["evidencias"][1].update(
                    trecho_exato="Art. 2º Disposição final."
                ),
            ),
            (
                "bad_pub",
                lambda d: d["evidencias"][2].update(
                    trecho_exato='"data_publicacao":"1988-10-04"'
                ),
            ),
            ("bad_src", lambda d: d["evidencias"][2].update(source_id=99999)),
        ):
            with self.subTest(validation_mutation=label):
                forged = json.loads(json.dumps(base_dict))
                mutator(forged)
                if label in ("bad_tax", "bad_vig"):
                    idx = 0 if label == "bad_tax" else 1
                    forged["evidencias"][idx]["fim"] = forged["evidencias"][idx][
                        "inicio"
                    ] + len(forged["evidencias"][idx]["trecho_exato"])
                with self.assertRaises(ValueError):
                    _render_module(f"AntTrib_{label}", [forged])

    def test_despesa_pessoal_periodo_eleitoral_lrf_extraction_and_guardrails(
        self,
    ) -> None:
        for formula in (
            "sanciono a seguinte LEI",
            "sanciono seguinte LEI",
            "promulgo a seguinte Lei",
            "sanciono e promulgo a seguinte lei",
        ):
            with self.subTest(valid_formula=formula):
                self.assertTrue(is_sanction_formula_strict(formula))
        for bad_formula in (
            "",
            "aprovou a seguinte LEI",
            "PROJETO DE LEI",
            "sanciono esta lei",
        ):
            with self.subTest(invalid_formula=bad_formula):
                self.assertFalse(is_sanction_formula_strict(bad_formula))

        self.assertEqual(decode_brl_value_strict("R$ 26.535,60"), 2653560)
        self.assertEqual(decode_brl_value_strict("R$\n7.654,50"), 765450)
        self.assertEqual(decode_brl_value_strict("R$900,00"), 90000)
        self.assertIsNone(decode_brl_value_strict("R$ 1234,00"))
        self.assertIsNone(decode_brl_value_strict("26.535,60"))

        self.assertEqual(
            decode_written_date_dia_strict("1º de janeiro de 2021"), 20210101
        )
        self.assertEqual(
            decode_written_date_dia_strict("1 ° de janeiro de 2021"), 20210101
        )
        self.assertIsNone(decode_written_date_dia_strict("31 de fevereiro de 2021"))

        # Boundary checks matching BrLaw.Regras.violaLrfArt21.
        self.assertEqual(
            violates_lrf_art21(20000504, 20010101, 100000, 200000), (False, False)
        )
        self.assertEqual(
            violates_lrf_art21(20040704, 20050101, 100000, 200000), (False, False)
        )
        self.assertEqual(
            violates_lrf_art21(20040705, 20050101, 100000, 200000), (True, False)
        )
        self.assertEqual(
            violates_lrf_art21(20201008, 20210101, 2600000, 2653560), (True, True)
        )
        self.assertEqual(
            violates_lrf_art21(20240603, 20250101, 2653560, 3211500), (False, True)
        )
        self.assertEqual(
            violates_lrf_art21(20201008, 20210101, 2600000, 2600000), (False, False)
        )
        self.assertEqual(
            violates_lrf_art21(20210801, 20220101, 2600000, 2800000), (False, False)
        )

        # Synthetic multi-legislature corpus with positive cases and negative controls.
        fixtures = [
            # 1998 pre-LRF baseline
            (
                _make_meta(
                    9301,
                    "LO",
                    "9301",
                    "1998-09-01",
                    ementa="Fixa subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 9.550,00.\n"
                "Gabinete, em 01 de setembro de 1998.\n",
            ),
            # 2000 reduction (NOT a violation: 9.000,00 < 9.550,00)
            (
                _make_meta(
                    9302,
                    "LO",
                    "9302",
                    "2000-09-26",
                    ementa="Fixa subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 9.000,00.\n"
                "Art. 2º Esta Lei produz efeitos a partir de 1º de janeiro de 2001.\n"
                "Gabinete, em 26 de setembro de 2000.\n",
            ),
            # 2004 pre-LC 173 violation (LRF art. 21, II)
            (
                _make_meta(
                    9303,
                    "LO",
                    "9303",
                    "2004-08-25",
                    ementa="Fixa subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 14.777,40.\n"
                "Art. 2º Esta Lei produz efeitos a partir de 1º de janeiro de 2005.\n"
                "Gabinete, em 25 de agosto de 2004.\n",
            ),
            # 2012 draft bill without sanction formula (NOT a violation)
            (
                _make_meta(
                    9304,
                    "LO",
                    "9304",
                    "2012-09-10",
                    ementa="Fixa subsídios do Prefeito.",
                ),
                "PROJETO DE LEI nº 101/2012.\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 19.000,00.\n",
            ),
            # 2012 internal signature date mismatch vs SAPL /data (NOT a violation)
            (
                _make_meta(
                    9305,
                    "LO",
                    "9305",
                    "2012-07-10",
                    ementa="Fixa subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 20.000,00.\n"
                "Gabinete, em 27 de junho de 2012.\n",
            ),
            # 2020 post-LC 173 violation (LRF art. 21, II, III e IV) with OCR-glitched year Q020
            (
                _make_meta(
                    9306,
                    "LO",
                    "9306",
                    "2020-10-08",
                    ementa="Define os subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 26.535,60.\n"
                "Art. 2º Esta Lei produz efeitos a partir de 1 ° de janeiro de 2021.\n"
                "Gabinete, em 08 de outubro de Q020.\n",
            ),
            # 2024 post-LC 173 pre-July-5 violation (LRF art. 21, III e IV only)
            (
                _make_meta(
                    9307,
                    "LO",
                    "9307",
                    "2024-06-03",
                    ementa="Define os subsídios do Prefeito.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 32.115,00.\n"
                "Art. 2º Esta Lei produz efeitos a partir de 1º de janeiro de 2025.\n"
                "Gabinete, em 03 de junho de 2024.\n",
            ),
            # 2024 RGA subsidy-fixing increase inside final 180 days (LRF art. 21, II violation)
            (
                _make_meta(
                    9308,
                    "LO",
                    "9308",
                    "2024-08-10",
                    ementa="Fixa os subsídios do Prefeito por revisão geral anual.",
                ),
                "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 34.000,00.\n"
                "Gabinete, em 10 de agosto de 2024.\n",
            ),
        ]

        achados, _ = _run_fixture(fixtures)
        lrf = [
            a for a in achados if a.categoria == "despesa_pessoal_periodo_eleitoral_lrf"
        ]
        self.assertEqual(
            [a.norma_origem for a in lrf],
            ["LO 9303/2004", "LO 9306/2020", "LO 9307/2024", "LO 9308/2024"],
        )
        self.assertTrue(all(a.extracao == "verificada_no_kernel" for a in lrf))
        self.assertEqual(lrf[0].payload["regime"], "pre_lc173")
        self.assertTrue(lrf[0].payload["viola_inciso_ii"])
        self.assertFalse(lrf[0].payload["viola_incisos_iii_iv"])
        self.assertEqual(lrf[1].payload["regime"], "pos_lc173")
        self.assertTrue(lrf[1].payload["viola_inciso_ii"])
        self.assertTrue(lrf[1].payload["viola_incisos_iii_iv"])
        self.assertEqual(lrf[2].payload["regime"], "pos_lc173")
        self.assertFalse(lrf[2].payload["viola_inciso_ii"])
        self.assertTrue(lrf[2].payload["viola_incisos_iii_iv"])
        self.assertEqual(lrf[3].payload["regime"], "pos_lc173")
        self.assertTrue(lrf[3].payload["viola_inciso_ii"])
        self.assertFalse(lrf[3].payload["viola_incisos_iii_iv"])

        # Paired LC 173/2020 publication-date boundary (DOU 2020-05-28, art. 11):
        # 2020-05-27 with post-mandate effective date 2021-01-01 is NOT a violation;
        # 2020-05-28 with the same post-mandate effective date IS an incisos III/IV violation.
        base_2016 = (
            _make_meta(
                9320, "LO", "9320", "2016-06-10", ementa="Fixa subsídios do Prefeito."
            ),
            "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
            "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 26.000,00.\n"
            "Gabinete, em 10 de junho de 2016.\n",
        )
        may27_achados, _ = _run_fixture(
            [
                base_2016,
                (
                    _make_meta(
                        9321,
                        "LO",
                        "9321",
                        "2020-05-27",
                        ementa="Fixa subsídios do Prefeito.",
                    ),
                    "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                    "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 26.535,60.\n"
                    "Art. 2º Esta Lei produz efeitos a partir de 1º de janeiro de 2021.\n"
                    "Gabinete, em 27 de maio de 2020.\n",
                ),
            ]
        )
        self.assertEqual(
            [
                a
                for a in may27_achados
                if a.categoria == "despesa_pessoal_periodo_eleitoral_lrf"
            ],
            [],
        )
        may28_achados, _ = _run_fixture(
            [
                base_2016,
                (
                    _make_meta(
                        9322,
                        "LO",
                        "9322",
                        "2020-05-28",
                        ementa="Fixa subsídios do Prefeito.",
                    ),
                    "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"
                    "Art. 1º O subsídio do Prefeito Municipal fica fixado em R$ 26.535,60.\n"
                    "Art. 2º Esta Lei produz efeitos a partir de 1º de janeiro de 2021.\n"
                    "Gabinete, em 28 de maio de 2020.\n",
                ),
            ]
        )
        may28_lrf = [
            a
            for a in may28_achados
            if a.categoria == "despesa_pessoal_periodo_eleitoral_lrf"
        ]
        self.assertEqual([a.norma_origem for a in may28_lrf], ["LO 9322/2020"])
        self.assertEqual(may28_lrf[0].payload["regime"], "pos_lc173")
        self.assertFalse(may28_lrf[0].payload["viola_inciso_ii"])
        self.assertTrue(may28_lrf[0].payload["viola_incisos_iii_iv"])

        content, count = _render_module("LrfVerified", [asdict(a) for a in lrf])
        self.assertEqual(count, 4)
        self.assertIn(
            "BrLaw.Evidencia.DespesaPessoalPeriodoEleitoralLrfConfere", content
        )
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # Python validation rejects forged sanction formula, reduction, and same-URN baseline.
        base_dict = asdict(lrf[1])
        forged_formula = json.loads(json.dumps(base_dict))
        forged_formula["evidencias"][0]["trecho_exato"] = "aprovou a seguinte LEI"
        forged_formula["evidencias"][0]["fim"] = forged_formula["evidencias"][0][
            "inicio"
        ] + len(forged_formula["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("LrfBadFormula", [forged_formula])

        forged_reduction = json.loads(json.dumps(base_dict))
        forged_reduction["evidencias"][2]["trecho_exato"] = "R$ 10.000,00"
        forged_reduction["evidencias"][2]["fim"] = forged_reduction["evidencias"][2][
            "inicio"
        ] + len("R$ 10.000,00")
        forged_reduction["payload"]["valor_novo"] = 1000000
        with self.assertRaises(ValueError):
            _render_module("LrfBadReduction", [forged_reduction])

        forged_same_urn = json.loads(json.dumps(base_dict))
        forged_same_urn["evidencias"][3]["urn"] = forged_same_urn["evidencias"][2][
            "urn"
        ]
        with self.assertRaises(ValueError):
            _render_module("LrfBadSameUrn", [forged_same_urn])

        # Political-pay findings cite only incisos II/III, never inciso IV,
        # and keep their legacy payload schema so MCR finding IDs stay stable.
        for a in lrf:
            self.assertNotIn("escopo", a.payload)
            self.assertNotIn("IV", a.detalhe)

    def test_lrf_art21_split_incisos_and_career_plan_controls(self) -> None:
        # 1. Split inciso rule semantics (II, III, IV(a), IV(b)).
        m2024 = municipal_executive_mandate(2024)
        self.assertEqual(m2024, (20210101, 20241231))
        self.assertEqual(municipal_executive_mandate(2020), (20170101, 20201231))

        # Explicit mandate start prevents 2020-12-31 from matching 2021-2024.
        v_prev = evaluate_lrf_art21(
            data_ato=20201231,
            papel_data="sancao",
            agente="chefe_executivo",
            escopo="plano_carreira",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[],
            comprova_aumento=True,
        )
        self.assertFalse(v_prev.any_violation)

        # July 4 vs July 5 boundary for inciso II and IV(a).
        v_jul4 = evaluate_lrf_art21(
            data_ato=20240704,
            papel_data="sancao",
            agente="chefe_executivo",
            escopo="plano_carreira",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[],
            comprova_aumento=True,
        )
        self.assertFalse(v_jul4.any_violation)
        v_jul5 = evaluate_lrf_art21(
            data_ato=20240705,
            papel_data="sancao",
            agente="chefe_executivo",
            escopo="plano_carreira",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[],
            comprova_aumento=True,
        )
        self.assertTrue(v_jul5.viola_ii)
        self.assertFalse(v_jul5.viola_iii)
        self.assertTrue(v_jul5.viola_iv_a)
        self.assertFalse(v_jul5.viola_iv_b)

        # IV(a) checks financial effect date inside Executive's last 180 days even when act is earlier.
        v_iva_effect = evaluate_lrf_art21(
            data_ato=20240603,
            papel_data="sancao",
            agente="chefe_executivo",
            escopo="plano_carreira",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[20240705],
            comprova_aumento=True,
        )
        self.assertFalse(v_iva_effect.viola_ii)
        self.assertFalse(v_iva_effect.viola_iii)
        self.assertTrue(v_iva_effect.viola_iv_a)
        self.assertFalse(v_iva_effect.viola_iv_b)

        # Constitutional anteriority for elected pay disables III without disabling II or enabling IV.
        v_ant = evaluate_lrf_art21(
            data_ato=20240810,
            papel_data="sancao",
            agente="chefe_executivo",
            escopo="subsidio_agente_politico",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[20250101],
            comprova_aumento=True,
            anterioridade_constitucional_eletiva=True,
        )
        self.assertTrue(v_ant.viola_ii)
        self.assertFalse(v_ant.viola_iii)
        self.assertFalse(v_ant.viola_iv)

        # Distinct biennial Mesa mandate (2021-2022) triggers II against Mesa without IV against Executive (2021-2024).
        v_mesa_biennial = evaluate_lrf_art21(
            data_ato=20220810,
            papel_data="promulgacao",
            agente="mesa_legislativo",
            escopo="plano_carreira",
            mandato_titular=(20210101, 20221231),
            mandato_executivo=m2024,
            datas_parcelas=[],
            comprova_aumento=True,
        )
        self.assertTrue(v_mesa_biennial.viola_ii)
        self.assertFalse(v_mesa_biennial.viola_iv)

        # Unknown Mesa mandate (None) still evaluates IV against Executive without guessing Mesa's term.
        v_mesa_unknown = evaluate_lrf_art21(
            data_ato=20240810,
            papel_data="promulgacao",
            agente="mesa_legislativo",
            escopo="plano_carreira",
            mandato_titular=None,
            mandato_executivo=m2024,
            datas_parcelas=[],
            comprova_aumento=True,
        )
        self.assertFalse(v_mesa_unknown.viola_ii)
        self.assertFalse(v_mesa_unknown.viola_iii)
        self.assertTrue(v_mesa_unknown.viola_iv_a)

        # Reelection never exempts LRF art. 21; publication date never qualifies.
        v_reelected = evaluate_lrf_art21(
            data_ato=20240810,
            papel_data="sancao",
            agente="chefe_executivo",
            escopo="plano_carreira",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[20250101],
            comprova_aumento=True,
            titular_reeleito=True,
        )
        self.assertEqual(
            (v_reelected.viola_ii, v_reelected.viola_iii, v_reelected.viola_iv_b),
            (True, True, True),
        )
        v_pub = evaluate_lrf_art21(
            data_ato=20240810,
            papel_data="publicacao",
            agente="chefe_executivo",
            escopo="plano_carreira",
            mandato_titular=m2024,
            mandato_executivo=m2024,
            datas_parcelas=[20250101],
            comprova_aumento=True,
        )
        self.assertFalse(v_pub.any_violation)

        # 2. Strict decoder checks.
        self.assertEqual(
            decode_lrf_enacting_formula_actor(
                "eu, Prefeito Municipal, sanciono a seguinte LEI"
            ),
            ("chefe_executivo", "sancao"),
        )
        self.assertEqual(
            decode_lrf_enacting_formula_actor(
                "eu, Presidente da Câmara Municipal, promulgo a seguinte LEI"
            ),
            ("mesa_legislativo", "promulgacao"),
        )
        self.assertIsNone(decode_lrf_enacting_formula_actor("promulgo a seguinte LEI"))
        self.assertIsNone(decode_lrf_enacting_formula_actor("aprovou a seguinte LEI"))

        self.assertTrue(
            is_lrf_career_plan_clause(
                "Altera o Plano de Cargos, Carreira e Remuneração dos Servidores."
            )
        )
        self.assertFalse(
            is_lrf_career_plan_clause("Cria 5 vagas de Enfermeiro no quadro efetivo.")
        )

        self.assertEqual(
            decode_lrf_stated_cost_increase(
                "O impacto orçamentário-financeiro anual será de R$ 480.000,00."
            ),
            48000000,
        )
        self.assertIsNone(
            decode_lrf_stated_cost_increase(
                "Esta reorganização administrativa ocorre sem aumento de despesa com pessoal."
            )
        )
        self.assertIsNone(
            decode_lrf_stated_cost_increase(
                "O impacto orçamentário-financeiro estimado é de R$ 0,00."
            )
        )

        self.assertEqual(
            decode_lrf_career_pay_entry("Enfermeiro - Nível I - 40h - R$ 4.800,00"),
            (CareerPayIdentity("enfermeiro", "nivel:i", 40), 480000),
        )
        self.assertIsNone(
            decode_lrf_career_pay_entry("Enfermeiro - Nível I - 40 - R$ 4.800,00")
        )
        self.assertIsNone(
            decode_lrf_career_pay_entry(
                "Enfermeiro - Nível I - Nível II - 40h - R$ 4.800,00"
            )
        )
        self.assertIsNone(
            decode_lrf_career_pay_entry(
                "Enfermeiro - Nível I - 40h - R$ 4.800,00 extra"
            )
        )

        self.assertEqual(
            decode_lrf_installment_date_clause(
                "A primeira parcela produz efeitos a partir de 1º de setembro de 2024."
            ),
            20240901,
        )
        self.assertIsNone(
            decode_lrf_installment_date_clause(
                "A parcela vigora até 1º de setembro de 2024."
            )
        )
        self.assertIsNone(
            decode_lrf_installment_date_clause(
                "Esta Lei entra em vigor na data de sua publicação."
            )
        )

        # 3. End-to-end career-plan corpus (positives + negative controls).
        fixtures = [
            # Baseline 2022 career plan (valid enacted predecessor)
            (
                _make_meta(
                    9401,
                    "LC",
                    "9401",
                    "2022-03-10",
                    ementa="Dispõe sobre o Plano de Cargos, Carreira e Remuneração dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Fica instituído o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Enfermeiro - Nível I - 40h - R$ 4.200,00\n"
                "Contador - Nível I - 20h - R$ 3.500,00\n"
                "Gabinete, em 10 de março de 2022.\n",
            ),
            # Positive 1: Stated aggregate cost increase (preferred even when a row is present) + multi-installment
            (
                _make_meta(
                    9402,
                    "LC",
                    "9402",
                    "2024-08-15",
                    ementa="Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera a tabela de vencimentos do Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º O impacto orçamentário-financeiro anual será de R$ 480.000,00.\n"
                "Art. 3º A primeira parcela produz efeitos a partir de 1º de setembro de 2024.\n"
                "Art. 4º A segunda parcela produz efeitos a partir de 1º de janeiro de 2025.\n"
                "Enfermeiro - Nível I - 40h - R$ 4.800,00\n"
                "Gabinete, em 15 de agosto de 2024.\n",
            ),
            # Positive 2: Predecessor comparable row (same cargo, nivel, 40h) before July 5 with post-mandate installment (III + IV(b))
            (
                _make_meta(
                    9403,
                    "LC",
                    "9403",
                    "2024-06-10",
                    ementa="Reestrutura a tabela do Plano de Carreira dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Reestrutura o Plano de Carreira e Remuneração dos Servidores.\n"
                "Enfermeiro - Nível I - 40h - R$ 4.600,00\n"
                "Art. 2º A implementação das parcelas ocorre a partir de 1º de janeiro de 2025.\n"
                "Gabinete, em 10 de junho de 2024.\n",
            ),
            # Positive 3: Legislative Mesa promulgation in Executive's last 180 days (IV(a) only; Mesa term unproved)
            (
                _make_meta(
                    9404,
                    "LC",
                    "9404",
                    "2024-08-20",
                    ementa="Reestrutura o Plano de Carreira dos Servidores do Legislativo.",
                ),
                "A Câmara aprovou e eu, Presidente da Câmara Municipal, promulgo a seguinte LEI:\n"
                "Art. 1º Reestrutura o Plano de Cargos, Carreira e Remuneração dos Servidores da Câmara.\n"
                "Art. 2º O aumento de despesa com pessoal anual estimado será de R$ 120.000,00.\n"
                "Gabinete, em 20 de agosto de 2024.\n",
            ),
            # Negative control 1: Reconstructed MCR LO 4667/2014 (non-election mid-term year 2014-06-03)
            (
                _make_meta(
                    9405,
                    "LO",
                    "4667",
                    "2014-06-03",
                    ementa="Altera o Plano de Cargos e Carreira dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º O impacto orçamentário-financeiro anual será de R$ 300.000,00.\n"
                "Gabinete, em 03 de junho de 2014.\n",
            ),
            # Negative control 2: Reconstructed MCR LO 4477/2012 (SAPL /data 2012-07-10 vs internal signature 2012-06-27)
            (
                _make_meta(
                    9406,
                    "LO",
                    "4477",
                    "2012-07-10",
                    ementa="Altera o Plano de Cargos e Carreira dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º O impacto orçamentário-financeiro anual será de R$ 250.000,00.\n"
                "Gabinete, em 27 de junho de 2012.\n",
            ),
            # Negative control 3: Pure vacancy-creation law (even referencing an existing pay grade)
            (
                _make_meta(
                    9407,
                    "LO",
                    "9407",
                    "2024-08-22",
                    ementa="Cria vagas no quadro de pessoal efetivo.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Ficam criadas 5 vagas no quadro efetivo.\n"
                "Enfermeiro - Nível I - 40h - R$ 5.000,00\n"
                "Gabinete, em 22 de agosto de 2024.\n",
            ),
            # Negative control 4: Career reorganization without cost increase (unchanged salary)
            (
                _make_meta(
                    9408,
                    "LC",
                    "9408",
                    "2024-08-25",
                    ementa="Reorganiza a estrutura do Plano de Carreira dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Reorganiza o Plano de Carreira e Remuneração dos Servidores.\n"
                "Enfermeiro - Nível I - 40h - R$ 4.200,00\n"
                "Gabinete, em 25 de agosto de 2024.\n",
            ),
            # Negative control 5: Explicit zero-cost disclaimer defeats fallback row comparison
            (
                _make_meta(
                    9409,
                    "LC",
                    "9409",
                    "2024-08-26",
                    ementa="Reestrutura o Plano de Carreira dos Servidores sem aumento de despesa.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Reestrutura o Plano de Carreira e Remuneração dos Servidores.\n"
                "Art. 2º A reestruturação ocorre sem aumento de despesa com pessoal.\n"
                "Enfermeiro - Nível I - 40h - R$ 5.200,00\n"
                "Gabinete, em 26 de agosto de 2024.\n",
            ),
            # Negative control 6: Workload mismatch (20h predecessor vs 40h new law)
            (
                _make_meta(
                    9410,
                    "LC",
                    "9410",
                    "2024-08-27",
                    ementa="Altera a tabela do Plano de Carreira para Contador.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Contador - Nível I - 40h - R$ 6.500,00\n"
                "Gabinete, em 27 de agosto de 2024.\n",
            ),
            # Negative control 7: Draft/un-enacted predecessor cannot supply a baseline
            (
                _make_meta(
                    9411,
                    "LC",
                    "9411",
                    "2022-04-01",
                    ementa="Projeto de Plano de Carreira de Arquiteto.",
                ),
                "A Câmara Municipal aprovou a seguinte LEI:\n"
                "Art. 1º Institui o Plano de Carreira dos Servidores.\n"
                "Arquiteto - Nível I - 40h - R$ 4.000,00\n",
            ),
            (
                _make_meta(
                    9412,
                    "LC",
                    "9412",
                    "2024-08-28",
                    ementa="Altera o Plano de Carreira de Arquiteto.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Arquiteto - Nível I - 40h - R$ 5.000,00\n"
                "Gabinete, em 28 de agosto de 2024.\n",
            ),
            # Negative control 8: Bare "promulgo" without actor never qualifies
            (
                _make_meta(
                    9413,
                    "LC",
                    "9413",
                    "2024-08-29",
                    ementa="Altera o Plano de Carreira dos Servidores.",
                ),
                "A Câmara aprovou e promulgo a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º O impacto orçamentário-financeiro anual será de R$ 200.000,00.\n"
                "Gabinete, em 29 de agosto de 2024.\n",
            ),
            # Negative control 9: Vacancy law referencing existing pay table + explicit cost reduction
            (
                _make_meta(
                    9414,
                    "LC",
                    "9414",
                    "2024-08-30",
                    ementa="Cria vagas conforme a tabela de vencimentos vigente com redução de despesa.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Cria 5 vagas conforme a tabela de vencimentos vigente.\n"
                "Art. 2º A despesa com pessoal será reduzida em R$ 10.000,00.\n"
                "Gabinete, em 30 de agosto de 2024.\n",
            ),
            # Negative control 10: Pre-July 5 career act with unrelated non-pay date (no III / IV(b))
            (
                _make_meta(
                    9415,
                    "LC",
                    "9415",
                    "2024-06-12",
                    ementa="Altera o Plano de Carreira dos Servidores.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Cargos, Carreira e Remuneração dos Servidores.\n"
                "Art. 2º O impacto orçamentário-financeiro anual será de R$ 150.000,00.\n"
                "Art. 3º As inscrições abrem a partir de 01/01/2025.\n"
                "Gabinete, em 12 de junho de 2024.\n",
            ),
            # Negative control 11: Predecessor whose pay table only takes effect AFTER target act
            (
                _make_meta(
                    9416,
                    "LC",
                    "9416",
                    "2024-05-01",
                    ementa="Institui tabela futura do Plano de Carreira de Farmacêutico.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Institui o Plano de Carreira dos Servidores.\n"
                "Art. 2º Farmacêutico - Nível I - 40h - R$ 4.000,00\n"
                "Art. 3º Os efeitos financeiros desta Lei entram em vigor em 1º de janeiro de 2025.\n"
                "Gabinete, em 1º de maio de 2024.\n",
            ),
            (
                _make_meta(
                    9417,
                    "LC",
                    "9417",
                    "2024-08-31",
                    ementa="Altera a tabela do Plano de Carreira de Farmacêutico.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Carreira dos Servidores.\n"
                "Art. 2º Farmacêutico - Nível I - 40h - R$ 4.500,00\n"
                "Gabinete, em 31 de agosto de 2024.\n",
            ),
            # Negative control 12: Rejected draft containing a model sanction formula inside body
            (
                _make_meta(
                    9418,
                    "LC",
                    "9418",
                    "2022-05-01",
                    ementa="Projeto de Lei rejeitado de Plano de Carreira de Biólogo.",
                ),
                "Projeto de Lei nº 10/2022.\n"
                "Art. 1º Institui o Plano de Carreira dos Servidores.\n"
                "Art. 2º Modelo: eu, Prefeito Municipal, sanciono a seguinte LEI.\n"
                "Biólogo - Nível I - 40h - R$ 3.800,00\n"
                "Gabinete, em 1º de maio de 2022.\n",
            ),
            (
                _make_meta(
                    9419,
                    "LC",
                    "9419",
                    "2024-09-02",
                    ementa="Altera o Plano de Carreira de Biólogo.",
                ),
                "A Câmara aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
                "Art. 1º Altera o Plano de Carreira dos Servidores.\n"
                "Biólogo - Nível I - 40h - R$ 4.300,00\n"
                "Gabinete, em 2 de setembro de 2024.\n",
            ),
        ]

        # Direct decoder checks for Art. 1º ordinal stripping, cost reductions, and non-pay dates.
        self.assertEqual(
            decode_lrf_career_pay_entry(
                "Art. 1º Enfermeiro - Nível I - 40h - R$ 4.600,00"
            ),
            (CareerPayIdentity("enfermeiro", "nivel:i", 40), 460000),
        )
        self.assertFalse(
            is_lrf_career_plan_clause(
                "Art. 1º Cria 5 vagas conforme a tabela de vencimentos vigente."
            )
        )
        self.assertIsNone(
            decode_lrf_stated_cost_increase(
                "Art. 2º A despesa com pessoal será reduzida em R$ 10.000,00."
            )
        )
        self.assertIsNone(
            decode_lrf_installment_date_clause(
                "Art. 3º As inscrições abrem a partir de 01/01/2025."
            )
        )

        achados, _ = _run_fixture(fixtures)
        lrf_career = [
            a for a in achados if a.categoria == "despesa_pessoal_periodo_eleitoral_lrf"
        ]
        self.assertEqual(
            [a.norma_origem for a in lrf_career],
            ["LC 9403/2024", "LC 9402/2024", "LC 9404/2024"],
        )
        self.assertTrue(all(a.extracao == "verificada_no_kernel" for a in lrf_career))
        by_norma = {a.norma_origem: a for a in lrf_career}

        # LC 9402/2024: stated cost preferred over predecessor row; triggers II, III, IV(a), IV(b)
        p1 = by_norma["LC 9402/2024"].payload
        self.assertEqual(p1["escopo"], "plano_carreira")
        self.assertEqual(p1["base_aumento_tipo"], "custo_declarado")
        self.assertEqual(p1["valor_aumento"], 48000000)
        self.assertEqual(p1["datas_parcelas"], [20240901, 20250101])
        self.assertTrue(
            p1["viola_inciso_ii"]
            and p1["viola_inciso_iii"]
            and p1["viola_inciso_iv_a"]
            and p1["viola_inciso_iv_b"]
        )

        # LC 9403/2024: predecessor comparison before July 5 with post-mandate installment -> III + IV(b)
        p2 = by_norma["LC 9403/2024"].payload
        self.assertEqual(p2["base_aumento_tipo"], "comparacao_predecessor")
        self.assertEqual(p2["cargo"], "enfermeiro")
        self.assertEqual(p2["nivel"], "nivel:i")
        self.assertEqual(p2["carga_horaria_semanal"], 40)
        self.assertEqual(p2["valor_anterior"], 420000)
        self.assertEqual(p2["valor_novo"], 460000)
        self.assertFalse(p2["viola_inciso_ii"])
        self.assertTrue(p2["viola_inciso_iii"])
        self.assertFalse(p2["viola_inciso_iv_a"])
        self.assertTrue(p2["viola_inciso_iv_b"])

        # LC 9404/2024: Mesa promulgation with unproved Mesa term -> IV(a) only
        p3 = by_norma["LC 9404/2024"].payload
        self.assertEqual(p3["agente"], "mesa_legislativo")
        self.assertIsNone(p3["mandato_titular_inicio"])
        self.assertFalse(p3["viola_inciso_ii"])
        self.assertFalse(p3["viola_inciso_iii"])
        self.assertTrue(p3["viola_inciso_iv_a"])
        self.assertFalse(p3["viola_inciso_iv_b"])

        # 4. Lean handler rendering, fail-closed validation, and unchanged MCR shard byte-identity.
        content, count = _render_module(
            "LrfCareerVerified", [asdict(a) for a in lrf_career]
        )
        self.assertEqual(count, 3)
        self.assertIn(
            "BrLaw.Evidencia.PlanoCarreiraPeriodoEleitoralLrfConfere", content
        )
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # Unverified fallback renderer emits refactored AtoPessoalLRF fields.
        unverified_item = json.loads(json.dumps(asdict(by_norma["LC 9402/2024"])))
        unverified_item["extracao"] = "nao_verificada"
        unverified_item["evidencias"] = []
        unverified_content, _ = _render_module("LrfCareerUnverified", [unverified_item])
        self.assertIn("papelData := .sancao", unverified_content)
        self.assertNotIn("dataSancao", unverified_content)

        # Fail-closed validation checks: unknown escopo, mixed roles, zero cost, unproved Mesa term.
        bad_escopo = json.loads(json.dumps(asdict(by_norma["LC 9402/2024"])))
        bad_escopo["payload"]["escopo"] = "outro"
        with self.assertRaises(ValueError):
            _render_module("LrfBadEscopo", [bad_escopo])

        bad_zero = json.loads(json.dumps(asdict(by_norma["LC 9402/2024"])))
        for ev in bad_zero["evidencias"]:
            if ev["papel"] == "custo_declarado":
                ev["trecho_exato"] = (
                    "O impacto orçamentário-financeiro anual será de R$ 0,00."
                )
                ev["fim"] = ev["inicio"] + len(ev["trecho_exato"])
        bad_zero["payload"]["valor_aumento"] = 0
        with self.assertRaises(ValueError):
            _render_module("LrfBadZeroCost", [bad_zero])

        bad_mesa = json.loads(json.dumps(asdict(by_norma["LC 9404/2024"])))
        bad_mesa["payload"]["mandato_titular_inicio"] = 20210101
        bad_mesa["payload"]["mandato_titular_fim"] = 20241231
        with self.assertRaises(ValueError):
            _render_module("LrfBadMesaTerm", [bad_mesa])

        bad_inciso = json.loads(json.dumps(asdict(by_norma["LC 9404/2024"])))
        bad_inciso["payload"]["viola_inciso_ii"] = True
        with self.assertRaises(ValueError):
            _render_module("LrfBadInciso", [bad_inciso])

        bad_urn_alvo = json.loads(json.dumps(asdict(by_norma["LC 9403/2024"])))
        bad_urn_alvo["urn_alvo"] = (
            "urn:lex:br;parana;test:municipal:lei:2020-01-01;9999"
        )
        with self.assertRaises(ValueError):
            _render_module("LrfBadUrnAlvo", [bad_urn_alvo])

        # Existing 11 MCR political-pay findings render byte-identically to the checked-in shard.
        repo_root = Path(__file__).resolve().parent.parent
        mcr_items = sorted(
            (
                item
                for item in json.loads(
                    (repo_root / "resultados" / "mcr" / "achados.json").read_text(
                        encoding="utf-8"
                    )
                )
                if item.get("categoria") == "despesa_pessoal_periodo_eleitoral_lrf"
            ),
            key=lambda item: str(item["teorema"]),
        )
        self.assertEqual(len(mcr_items), 11)
        rendered_mcr, rendered_count = _render_module("Mcr", mcr_items)
        self.assertEqual(rendered_count, 11)
        checked_in = (
            repo_root
            / "BrLaw"
            / "Achados"
            / "Mcr_despesa_pessoal_periodo_eleitoral_lrf.lean"
        ).read_text(encoding="utf-8")
        self.assertEqual(rendered_mcr, checked_in)

    def test_lrf_art44_requires_explicit_current_expense_earmark(self) -> None:
        category = "receita_alienacao_despesa_corrente_lrf"
        cases = (
            ("vigência inclusiva", "2000-05-05", LRF_ART44_DIRECT, ("direto", None)),
            ("valor coincidente", "2024-01-01", LRF_ART44_AMOUNT, ("valor", 120000)),
            (
                "separador não reconhecido pelo kernel",
                "2024-01-01",
                LRF_ART44_AMOUNT.replace("R$ 1", "R$\u202f1"),
                None,
            ),
            ("fonte coincidente", "2024-01-01", LRF_ART44_SOURCE, ("fonte", "0501")),
            ("antes da vigência", "2000-05-04", LRF_ART44_DIRECT, None),
            (
                "capital",
                "2024-01-01",
                LRF_ART44_DIRECT.replace("pessoal.", "equipamentos (4.4.90.52)."),
                None,
            ),
            (
                "RGPS",
                "2024-01-01",
                LRF_ART44_DIRECT.replace("pessoal.", "pessoal inativo do RGPS."),
                None,
            ),
            (
                "RPPS",
                "2024-01-01",
                LRF_ART44_DIRECT.replace("pessoal.", "pessoal inativo do RPPS."),
                None,
            ),
            (
                "autorização",
                "2024-01-01",
                "Fica o Executivo autorizado a alienar o imóvel municipal.",
                None,
            ),
            (
                "realização",
                "2024-01-01",
                LRF_ART44_DIRECT.replace("será destinado", "foi destinado"),
                None,
            ),
            (
                "proibição",
                "2024-01-01",
                LRF_ART44_DIRECT.replace("será", "não será"),
                None,
            ),
            (
                "quantias distintas",
                "2024-01-01",
                LRF_ART44_AMOUNT.replace("R$1.200,00", "R$1.201,00"),
                None,
            ),
            (
                "quantias sem referência",
                "2024-01-01",
                LRF_ART44_AMOUNT.replace("dessa receita, ", ""),
                None,
            ),
            (
                "fontes distintas",
                "2024-01-01",
                LRF_ART44_SOURCE.replace(
                    "recursos da fonte 0501", "recursos da fonte 0502"
                ),
                None,
            ),
            (
                "cláusula interposta",
                "2024-01-01",
                LRF_ART44_AMOUNT.replace("dessa", "Registra-se outra receita; dessa"),
                None,
            ),
            ("tabela", "2024-01-01", "Dotação | Destinação\n" + LRF_ART44_DIRECT, None),
            (
                "ressalva após ponto",
                "2024-01-01",
                LRF_ART44_DIRECT + " A destinação será exclusiva ao RPPS.",
                None,
            ),
            (
                "exemplo em anexo",
                "2024-01-01",
                f"Fica publicado o exemplo sem força normativa.\n"
                f"Anexo I — Exemplo\nArt. 2º {LRF_ART44_DIRECT}",
                None,
            ),
        )
        for label, date, body, expected in cases:
            with self.subTest(case=label):
                meta = _make_meta(9440, "LO", "9440", date)
                text = _lrf_art44_text(body)
                findings, _ = _run_fixture([(meta, text)])
                claims = [a for a in findings if a.categoria == category]
                if expected is None:
                    self.assertEqual(claims, [])
                    continue
                (claim,) = claims
                self.assertEqual(
                    (claim.payload["vinculo"], claim.payload["valor_vinculo"]), expected
                )
                self.assertEqual(claim.artigo, 100)
                receita, destino = claim.evidencias[2:]
                self.assertEqual(receita.fim, destino.inicio)
                self.assertEqual(
                    receita.trecho_exato + destino.trecho_exato, claim.trecho
                )
                self.assertEqual(text[receita.inicio : destino.fim], claim.trecho)
                rendered, count = _render_module("Art44", [asdict(claim)])
                self.assertEqual(count, 1)
                self.assertIn("ReceitaAlienacaoDespesaCorrenteLrfConfere", rendered)
                item = asdict(claim)
                item["payload"]["vinculo"] = "invalido"
                with self.assertRaisesRegex(ValueError, "art. 44 payload"):
                    _render_module("Art44", [item])
                item = asdict(claim)
                item["evidencias"][3]["sha256"] = "0" * 64
                with self.assertRaisesRegex(ValueError, "different snapshot/sha256"):
                    _render_module("Art44", [item])

    def test_lrf_art44_mcr_negative_controls(self) -> None:
        # Condensed from the public SAPL texts: 15751, 10135 and 13476.
        fixtures = [
            (
                _make_meta(15751, "LO", "3738", "2007-03-16"),
                _lrf_art44_text(
                    "Fica autorizado crédito adicional suplementar para a seguinte dotação:\n"
                    "4.4.90.52.0000 — Aquisição de Equipamentos Rodoviários\n"
                    "Fonte 3.1.501 R$ 300.135,64.\n"
                    "Art. 3º Servirão de recurso os provenientes da alienação de bens "
                    "inservíveis no valor de R$ 300.135,64."
                ),
            ),
            (
                _make_meta(10135, "LO", "5204", "2020-10-08"),
                _lrf_art44_text(
                    "Fica o Executivo Municipal autorizado a alienar bens imóveis municipais.\n"
                    "Art. 3º Ficam os valores arrecadados vinculados para investimento em "
                    "infraestrutura dos Parques Industriais existentes, bem como construção "
                    "de barracões com fins industriais."
                ),
            ),
            (
                _make_meta(13476, "LO", "813", "1972-06-08"),
                _lrf_art44_text(
                    "Fica o Poder Executivo Municipal autorizado a alienar no corrente "
                    "exercício parte de uma casa de madeira."
                ),
            ),
        ]
        findings, _ = _run_fixture(fixtures)
        self.assertEqual(
            [
                a
                for a in findings
                if a.categoria == "receita_alienacao_despesa_corrente_lrf"
            ],
            [],
        )

    def test_beneficio_fiscal_lrf_art14_detection_and_negative_controls(self) -> None:
        category = "beneficio_fiscal_lrf_art14"
        header = "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"

        # 1. Explicit waiver (inclusive effective date 2000-05-05 + modern date)
        for label, dt in (
            ("vigência inclusiva", "2000-05-05"),
            ("moderna", "2025-06-10"),
        ):
            with self.subTest(waiver=label):
                meta = _make_meta(9501, "LO", "9501", dt, data_publicacao=dt)
                text = (
                    header
                    + "Art. 1º Fica concedida isenção de ISS às empresas de base tecnológica.\n"
                    + "Art. 2º A renúncia de receita fica dispensada da observância do art. 14 da LC 101/2000.\n"
                    + "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
                )
                findings, _ = _run_fixture([(meta, text)])
                hits = [a for a in findings if a.categoria == category]
                self.assertEqual(len(hits), 1)
                self.assertEqual(hits[0].extracao, "verificada_no_kernel")
                self.assertEqual(
                    hits[0].payload,
                    {
                        "data_sancao": int(dt.replace("-", "")),
                        "via": "nao_especificada",
                        "contradicao": "dispensa_expressa_art14",
                    },
                )

        # 2. Wrong 3-year schedule with explicit fixed start date
        meta_sched = _make_meta(
            9502, "LO", "9502", "2025-11-10", data_publicacao="2025-11-12"
        )
        text_sched = (
            header
            + "Art. 1º Fica concedida redução de alíquota de IPTU aos estabelecimentos comerciais.\n"
            + "Art. 2º A estimativa de impacto orçamentário-financeiro compreende os exercícios de 2024, 2025 e 2026.\n"
            + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2026.\n"
        )
        findings, _ = _run_fixture([(meta_sched, text_sched)])
        hits = [a for a in findings if a.categoria == category]
        self.assertEqual(len(hits), 1)
        self.assertEqual(
            hits[0].payload,
            {
                "data_sancao": 20251110,
                "via": "nao_especificada",
                "contradicao": "cronograma_exercicios_incorreto",
                "data_inicio": 20260101,
                "ano1": 2024,
                "ano2": 2025,
                "ano3": 2026,
            },
        )

        # 3. Wrong 3-year schedule with publication-date effective clause + catalog /data_publicacao
        meta_pub = _make_meta(
            9503, "LO", "9503", "2025-02-20", data_publicacao="2025-03-01"
        )
        text_pub = (
            header
            + "Art. 1º Fica concedida isenção de ITBI às cooperativas habitacionais.\n"
            + "Art. 2º A estimativa de impacto orçamentário-financeiro abrange os exercícios de 2024, 2025 e 2026.\n"
            + "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        findings, _ = _run_fixture([(meta_pub, text_pub)])
        hits = [a for a in findings if a.categoria == category]
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].payload["data_inicio"], 20250301)
        self.assertIn("data_publicacao", {ev.papel for ev in hits[0].evidencias})

        # 4. Exclusive route II: benefit starts before compensation implementation
        meta_r2 = _make_meta(
            9504, "LC", "9504", "2024-12-01", data_publicacao="2024-12-02"
        )
        text_r2 = (
            header
            + "Art. 1º Fica concedida isenção de ISS às oficinas mecânicas cadastradas.\n"
            + "Art. 2º A renúncia observará o art. 14, inciso II, da LRF mediante medida de compensação.\n"
            + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
            + "Art. 4º A medida de compensação entrará em vigor em 1º de julho de 2025.\n"
        )
        findings, _ = _run_fixture([(meta_r2, text_r2)])
        hits = [a for a in findings if a.categoria == category]
        self.assertEqual(len(hits), 1)
        self.assertEqual(
            hits[0].payload,
            {
                "data_sancao": 20241201,
                "via": "inciso_ii",
                "contradicao": "vigencia_anterior_compensacao_inciso_ii",
                "data_inicio": 20250101,
                "data_compensacao": 20250701,
            },
        )

        # 5. Negative controls (must produce zero findings)
        negative_cases = (
            (
                "antes da vigência da LRF",
                _make_meta(9510, "LO", "9510", "2000-05-04"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas.\n"
                + "Art. 2º A concessão fica dispensada da observância do art. 14 da LC 101/2000.\n",
            ),
            (
                "omissão silenciosa (estudo pode ser externo)",
                _make_meta(9511, "LO", "9511", "2025-05-01"),
                header
                + "Art. 1º Fica concedida isenção de IPTU aos imóveis atingidos por alagamento.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
            ),
            (
                "cronograma compatível com o triênio",
                _make_meta(9512, "LO", "9512", "2025-11-10"),
                header
                + "Art. 1º Fica concedida isenção de ISS às cooperativas.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro compreende os exercícios de 2026, 2027 e 2028.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2026.\n",
            ),
            (
                "cronograma sem data explícita de início (não usa data de sanção)",
                _make_meta(9513, "LO", "9513", "2025-11-10"),
                header
                + "Art. 1º Fica concedida isenção de ISS às cooperativas.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro compreende os exercícios de 2024, 2025 e 2026.\n",
            ),
            (
                "cronograma aberto (inclusive)",
                _make_meta(9514, "LO", "9514", "2025-11-10"),
                header
                + "Art. 1º Fica concedida isenção de ISS às cooperativas.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro abrange, inclusive, os exercícios de 2024, 2025 e 2026.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2026.\n",
            ),
            (
                "via do inciso I (estimativa LOA)",
                _make_meta(9515, "LO", "9515", "2024-12-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas.\n"
                + "Art. 2º A renúncia atende ao art. 14, inciso I, da LRF pois foi considerada na estimativa de receita da lei orçamentária.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
                + "Art. 4º A medida de compensação adicional entrará em vigor em 1º de julho de 2025.\n",
            ),
            (
                "vias I e II conjuntas",
                _make_meta(9516, "LO", "9516", "2024-12-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas.\n"
                + "Art. 2º A renúncia atende ao art. 14, inciso I e inciso II, da LRF.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
                + "Art. 4º A medida de compensação entrará em vigor em 1º de julho de 2025.\n",
            ),
            (
                "prazo-limite até data na compensação",
                _make_meta(9517, "LO", "9517", "2024-12-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas.\n"
                + "Art. 2º A renúncia observará o art. 14, inciso II, da LRF.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
                + "Art. 4º A medida de compensação será implementada até 01/07/2025.\n",
            ),
            (
                "débito não tributário / tarifa",
                _make_meta(9518, "LO", "9518", "2024-06-01"),
                header
                + "Art. 1º Fica concedida remissão de débitos não tributários de tarifas de água.\n"
                + "Art. 2º A concessão fica dispensada da observância do art. 14 da LC 101/2000.\n",
            ),
            (
                "cancelamento abaixo do custo de cobrança (art. 14, § 3º, II)",
                _make_meta(9519, "LO", "9519", "2024-06-01"),
                header
                + "Art. 1º Fica concedida remissão de créditos tributários cujo montante seja inferior ao custo de cobrança.\n"
                + "Art. 2º A remissão fica dispensada da observância do art. 14 da LC 101/2000.\n",
            ),
            (
                "calamidade pública",
                _make_meta(9520, "LO", "9520", "2024-06-01"),
                header
                + "Art. 1º Em razão do estado de calamidade pública, fica concedida isenção de IPTU.\n"
                + "Art. 2º A concessão fica dispensada da observância do art. 14 da LC 101/2000.\n",
            ),
            (
                "isenção de caráter geral",
                _make_meta(9521, "LO", "9521", "2024-06-01"),
                header
                + "Art. 1º Fica concedida isenção de caráter geral sobre a taxa de expedição de certidões.\n"
                + "Art. 2º A concessão fica dispensada da observância do art. 14 da LC 101/2000.\n",
            ),
            (
                "parcelamento puro sem desconto + não será dispensada",
                _make_meta(9522, "LO", "9522", "2024-06-01"),
                header
                + "Art. 1º Fica instituído o parcelamento do IPTU, sem desconto ou redução de juros.\n"
                + "Art. 2º Não será dispensada a observância do art. 14 da LRF.\n",
            ),
            (
                "dispensa apenas do inciso II (via I pode ser aplicável)",
                _make_meta(9523, "LO", "9523", "2024-06-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às cooperativas locais.\n"
                + "Art. 2º Fica dispensada a aplicação do inciso II do art. 14 da LRF.\n",
            ),
            (
                "base histórica de arrecadação não é cronograma do triênio",
                _make_meta(9524, "LO", "9524", "2025-11-10"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas de inovação.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro foi calculada com base na arrecadação dos exercícios de 2022, 2023 e 2024.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2026.\n",
            ),
            (
                "prazo-limite até o dia / antes de na compensação",
                _make_meta(9525, "LO", "9525", "2024-12-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas.\n"
                + "Art. 2º A renúncia observará o art. 14, inciso II, da LRF.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
                + "Art. 4º A medida de compensação será implementada até o dia 01/07/2025.\n",
            ),
            (
                "prazo-limite antes de na compensação",
                _make_meta(9526, "LO", "9526", "2024-12-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas.\n"
                + "Art. 2º A renúncia observará o art. 14, inciso II, da LRF.\n"
                + "Art. 3º Esta Lei entra em vigor em 1º de janeiro de 2025.\n"
                + "Art. 4º A medida de compensação será implementada antes de 01/07/2025.\n",
            ),
            (
                "vigência retroativa em 1999 com triênio compatível 1999-2001",
                _make_meta(9527, "LO", "9527", "2000-06-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às cooperativas locais.\n"
                + "Art. 2º A estimativa de impacto orçamentário-financeiro compreende os exercícios de 1999, 2000 e 2001.\n"
                + "Art. 3º Esta Lei produzirá efeitos a partir de 1º de janeiro de 1999.\n",
            ),
            (
                "múltiplos benefícios distintos na mesma lei (sem vínculo cruzado)",
                _make_meta(9528, "LO", "9528", "2025-11-10"),
                header
                + "Art. 1º Fica concedida isenção de IPTU às cooperativas habitacionais.\n"
                + "Art. 2º Fica concedida isenção de ISS às oficinas mecânicas.\n"
                + "Art. 3º A estimativa de impacto orçamentário-financeiro compreende os exercícios de 2024, 2025 e 2026.\n"
                + "Art. 4º Esta Lei entra em vigor em 1º de janeiro de 2026.\n",
            ),
            (
                "MCR LO 5423/2023 (trecho real REFIS 2023 de resultados/mcr/achados.json)",
                _make_meta(
                    10912, "LO", "5423", "2023-06-01", data_publicacao="2023-06-02"
                ),
                header
                + 'Art. 1° Fica instituído o "REFIS 2023" - Programa de Arrecadação de Créditos Tributários e Não Tributários de competência do Município de Marechal Cândido Rondon, com o objetivo de assegurar a efetividade na arrecadação, promover e incentivar a regularização de débitos, evitando o endividamento de contribuintes, devedores e/ou seus responsáveis, nos termos desta Lei.\n'
                + '§ 1° Os benefícios desta Lei não serão somados a outros já concedidos em razão de programas "REFIS" anteriores ou similares de parcelamento, tanto de natureza tributária, quanto de não tributária.\n',
            ),
            (
                "MCR LO 5588/2025 (trecho real REFIS 2025 de resultados/mcr/achados.json)",
                _make_meta(
                    11419, "LO", "5588", "2025-05-29", data_publicacao="2025-05-30"
                ),
                header
                + "Art. 1º Fica instituído o programa de parcelamento tributário nos termos desta Lei.\n"
                + "IV- Parcelamento em até 24 (vinte e quatro) parcelas com vencimentos mensais.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
            ),
            (
                "controle sintético 2026 sem incentivo específico",
                _make_meta(
                    9529, "LO", "9529", "2026-03-10", data_publicacao="2026-03-11"
                ),
                header
                + "Art. 1º Fica atualizada a alíquota geral do ISSQN conforme a tabela anexa, sem concessão de incentivo específico.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
            ),
        )
        for name, meta, text in negative_cases:
            with self.subTest(negative_case=name):
                findings, _ = _run_fixture([(meta, text)])
                self.assertEqual(
                    [a for a in findings if a.categoria == category],
                    [],
                )

    def test_beneficio_pj_longo_prazo_lrf_art14a_detection_and_negative_controls(
        self,
    ) -> None:
        category = "beneficio_pj_longo_prazo_lrf_art14a"
        header = "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"

        # Positive cases
        positive_cases = (
            (
                "vigência inclusiva 2026-01-01 em frase única (6 anos)",
                _make_meta(
                    9601, "LO", "9601", "2026-01-01", data_publicacao="2026-01-02"
                ),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas prestadoras de serviços pelo prazo de 6 (seis) anos.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                ("vigencia_beneficio", 72),
            ),
            (
                "parágrafo único imediatamente adjacente (8 anos)",
                _make_meta(
                    9602, "LC", "9602", "2026-04-15", data_publicacao="2026-04-16"
                ),
                header
                + "Art. 1º Fica concedida isenção de IPTU às pessoas jurídicas industriais instaladas no Município.\n"
                + "Parágrafo único. O benefício previsto neste artigo vigorará pelo prazo de 8 (oito) anos.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                ("vigencia_beneficio", 96),
            ),
            (
                "artigo subsequente com remissão explícita ao art. 1º (65 meses)",
                _make_meta(
                    9603, "LO", "9603", "2026-05-20", data_publicacao="2026-05-21"
                ),
                header
                + "Art. 1º Fica concedida redução de alíquota de ISS às empresas de logística.\n"
                + "Art. 2º O benefício previsto no art. 1º terá vigência de 65 (sessenta e cinco) meses.\n"
                + "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                ("vigencia_beneficio", 65),
            ),
            (
                "diferimento tributário acima de 60 meses (6 anos)",
                _make_meta(
                    9604, "LO", "9604", "2026-06-10", data_publicacao="2026-06-11"
                ),
                header
                + "Art. 1º Fica concedido diferimento tributário de ISS às pessoas jurídicas pelo prazo de 6 (seis) anos.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                ("diferimento_tributario", 72),
            ),
            (
                "diferimento tributário direto em meses (84 meses sem 'pelo prazo de')",
                _make_meta(
                    9605, "LO", "9605", "2026-06-15", data_publicacao="2026-06-16"
                ),
                header
                + "Art. 1º Fica concedido diferimento tributário de ISS para pessoas jurídicas por 84 (oitenta e quatro) meses.\n"
                + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                ("diferimento_tributario", 84),
            ),
        )
        for name, meta, text, (exp_tipo, exp_meses) in positive_cases:
            with self.subTest(positive_case=name):
                findings, _ = _run_fixture([(meta, text)])
                hits = [a for a in findings if a.categoria == category]
                self.assertEqual(len(hits), 1)
                self.assertEqual(hits[0].extracao, "verificada_no_kernel")
                self.assertEqual(hits[0].payload["tipo_prazo"], exp_tipo)
                self.assertEqual(hits[0].payload["prazo_meses"], exp_meses)

        # Negative controls
        negative_cases = (
            (
                "véspera da vigência da LC 224/2025 (2025-12-31)",
                _make_meta(9610, "LO", "9610", "2025-12-31"),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas pelo prazo de 6 (seis) anos.\n",
            ),
            (
                "exatamente 5 anos (limite legal)",
                _make_meta(9611, "LO", "9611", "2026-02-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas pelo prazo de 5 (cinco) anos.\n",
            ),
            (
                "exatamente 60 meses (limite legal)",
                _make_meta(9612, "LO", "9612", "2026-02-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas pelo prazo de 60 (sessenta) meses.\n",
            ),
            (
                "parcelamento REFIS em 72 parcelas / 84 meses",
                _make_meta(9613, "LO", "9613", "2026-02-01"),
                header
                + "Art. 1º Fica instituída anistia de juros às empresas com parcelamento de débitos tributários em 72 (setenta e duas) parcelas.\n",
            ),
            (
                "benefício exclusivo a pessoas físicas",
                _make_meta(9614, "LO", "9614", "2026-02-01"),
                header
                + "Art. 1º Fica concedida isenção de IPTU às pessoas físicas aposentadas pelo prazo de 10 (dez) anos.\n",
            ),
            (
                "ressalva de investimento de longo prazo (art. 14-A, § 1º)",
                _make_meta(9615, "LO", "9615", "2026-02-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas vinculada a projeto de investimento de longo prazo pelo prazo de 10 (dez) anos.\n",
            ),
            (
                "diferimento de 60 meses (art. 14-A, § 5º, I)",
                _make_meta(9616, "LO", "9616", "2026-02-01"),
                header
                + "Art. 1º Fica concedido diferimento tributário de ISS às pessoas jurídicas pelo prazo de 60 (sessenta) meses.\n",
            ),
            (
                "emergência pública (art. 14-A, § 5º, II)",
                _make_meta(9617, "LO", "9617", "2026-02-01"),
                header
                + "Art. 1º Em razão de estado de emergência pública, fica concedida isenção de ISS às pessoas jurídicas pelo prazo de 8 (oito) anos.\n",
            ),
            (
                "dois benefícios distintos na mesma lei (PJ 2 anos + PF 8 anos — sem vínculo cruzado)",
                _make_meta(9618, "LO", "9618", "2026-03-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas pelo prazo de 2 (dois) anos.\n"
                + "Art. 2º Fica concedida isenção de IPTU exclusivamente às pessoas físicas aposentadas.\n"
                + "§ 1º O benefício previsto no caput terá vigência de 8 (oito) anos.\n",
            ),
            (
                "aposentados que trabalharam em empresa local por 6 anos (não é PJ nem prazo de benefício)",
                _make_meta(9619, "LO", "9619", "2026-03-01"),
                header
                + "Art. 1º Fica concedida isenção de IPTU aos aposentados que tenham trabalhado em empresa local por 6 anos.\n",
            ),
            (
                "empresas estabelecidas há/por 6 anos (requisito de elegibilidade em relativa)",
                _make_meta(9620, "LO", "9620", "2026-03-01"),
                header
                + "Art. 1º Fica concedida isenção de IPTU às empresas estabelecidas no Município por 6 anos.\n",
            ),
            (
                "situação de emergência em artigo separado (art. 14-A, § 5º, II)",
                _make_meta(9621, "LO", "9621", "2026-03-01"),
                header
                + "Art. 1º Fica concedida isenção de ISS às pessoas jurídicas pelo prazo de 8 (oito) anos.\n"
                + "Art. 2º O benefício vigorará durante a situação de emergência municipal.\n",
            ),
            (
                "MCR LO 5423/2023 (trecho real REFIS 2023 — pré-2026)",
                _make_meta(10912, "LO", "5423", "2023-06-01"),
                header
                + 'Art. 1° Fica instituído o "REFIS 2023" - Programa de Arrecadação de Créditos Tributários e Não Tributários de competência do Município de Marechal Cândido Rondon, nos termos desta Lei.\n',
            ),
            (
                "MCR LO 5588/2025 (trecho real REFIS 2025 — pré-2026 e parcelamento)",
                _make_meta(11419, "LO", "5588", "2025-05-29"),
                header
                + "Art. 1º Fica instituído o programa de parcelamento tributário nos termos desta Lei.\n"
                + "IV- Parcelamento em até 24 (vinte e quatro) parcelas com vencimentos mensais.\n",
            ),
            (
                "controle sintético 2026 com teto de 5 anos",
                _make_meta(9622, "LO", "9622", "2026-03-10"),
                header
                + "Art. 1º Fica concedida isenção de ISS às empresas pelo prazo máximo de 5 (cinco) anos.\n",
            ),
        )
        for name, meta, text in negative_cases:
            with self.subTest(negative_case=name):
                findings, _ = _run_fixture([(meta, text)])
                self.assertEqual(
                    [a for a in findings if a.categoria == category],
                    [],
                )

    def test_subvencao_lrf_art26_detection_and_negative_controls(self) -> None:
        category = "subvencao_lrf_art26"
        header = "A Câmara aprovou e eu, Prefeito, sanciono a seguinte LEI:\n"

        # Positive cases covering all 4 contradiction variants + LOA & additional credit
        positive_cases = (
            (
                "vedacao_expressa_ldo (entidade privada com fins lucrativos)",
                [
                    (
                        _make_meta(9701, "LO", "9701", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 18. É vedada a concessão de subvenção social ou auxílio financeiro a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9702, "LO", "9702", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n"
                        + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                    ),
                ],
                {
                    "contradicao": "vedacao_expressa_ldo",
                    "exercicio": 2025,
                    "exercicio_referencia": 2025,
                    "alvo_ato": "entidade_com_fins_lucrativos",
                    "alvo_vedado_ldo": "entidade_com_fins_lucrativos",
                    "valor_centavos": 5000000,
                },
            ),
            (
                "vedacao_expressa_ldo (finalidade vedada: eventos festivos)",
                [
                    (
                        _make_meta(9703, "LO", "9703", "2024-06-25"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício financeiro de 2025.\n"
                        + "Art. 2º Fica proibida a concessão de subvenção ou auxílio financeiro a entidades privadas para eventos festivos.\n",
                    ),
                    (
                        _make_meta(9704, "LO", "9704", "2025-04-02"),
                        header
                        + "Art. 1º Fica o Prefeito Municipal autorizado a conceder auxílio financeiro no valor de R$ 80.000,00 à Associação Comunitária Beta, CNPJ 22.333.444/0001-10, para realização de rodeio e eventos festivos.\n"
                        + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                    ),
                ],
                {
                    "contradicao": "vedacao_expressa_ldo",
                    "exercicio": 2025,
                    "exercicio_referencia": 2025,
                    "alvo_ato": "finalidade:eventos_festivos",
                    "alvo_vedado_ldo": "finalidade:eventos_festivos",
                    "valor_centavos": 8000000,
                },
            ),
            (
                "teto_valor_ldo_excedido (valor acima do teto individual da LDO)",
                [
                    (
                        _make_meta(9705, "LO", "9705", "2024-06-28"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9706, "LO", "9706", "2025-05-05"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 150.000,00 à Associação de Assistência Social Esperança, CNPJ 33.444.555/0001-20.\n"
                        + "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                    ),
                ],
                {
                    "contradicao": "teto_valor_ldo_excedido",
                    "exercicio": 2025,
                    "exercicio_referencia": 2025,
                    "valor_centavos": 15000000,
                    "teto_ldo_centavos": 10000000,
                },
            ),
            (
                "dotacao_beneficiario_divergente (LOA com vinculação exclusiva a outro CNPJ + dotação no art. 2º)",
                [
                    (
                        _make_meta(9707, "LO", "9707", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 8º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Comunitária Alfa, CNPJ 11.222.333/0001-44.\n",
                    ),
                    (
                        _make_meta(9708, "LO", "9708", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Comunitária Gama, CNPJ 99.888.777/0001-55.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
                {
                    "contradicao": "dotacao_beneficiario_divergente",
                    "exercicio": 2025,
                    "exercicio_referencia": 2025,
                    "chave_dotacao_ato": "02.017.08.241.0065.2091",
                    "chave_dotacao_orcamento": "02.017.08.241.0065.2091",
                    "raiz_cnpj_ato": "99888777",
                    "raiz_cnpj_orcamento": "11222333",
                    "vinculacao_exclusiva": True,
                },
            ),
            (
                "dotacao_finalidade_divergente (crédito adicional citado expressamente com finalidade exclusiva)",
                [
                    (
                        _make_meta(9709, "LO", "9709", "2025-02-15"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial no orçamento vigente de 2025.\n"
                        + "Art. 2º A dotação 06.01.28.846.0603.0002 é restrita à aplicação exclusivamente em ações de saúde hospitalar.\n",
                    ),
                    (
                        _make_meta(9710, "LO", "9710", "2025-07-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 35.000,00 à Associação Cultural Rondon, CNPJ 44.555.666/0001-88, para atividades de teatro e cultura.\n"
                        + "Art. 2º As despesas previstas no art. 1º correrão à conta da dotação 06.01.28.846.0603.0002 da Lei nº 9709/2025.\n",
                    ),
                ],
                {
                    "contradicao": "dotacao_finalidade_divergente",
                    "exercicio": 2025,
                    "exercicio_referencia": 2025,
                    "chave_dotacao_ato": "06.01.28.846.0603.0002",
                    "chave_dotacao_orcamento": "06.01.28.846.0603.0002",
                    "finalidade_ato": "cultura",
                    "finalidade_orcamento": "saude",
                    "vinculacao_exclusiva": True,
                },
            ),
        )
        for name, corpus, exp_subset in positive_cases:
            with self.subTest(positive_case=name):
                findings, _ = _run_fixture(corpus)
                hits = [a for a in findings if a.categoria == category]
                self.assertEqual(
                    len(hits),
                    1,
                    f"expected 1 finding for {name}, got {[(h.norma_origem, h.payload) for h in hits]}",
                )
                self.assertEqual(hits[0].extracao, "verificada_no_kernel")
                for key, val in exp_subset.items():
                    self.assertEqual(hits[0].payload[key], val)

        # Negative controls (including MCR controls LO 5505/2024, LO 5601/2025, LO 5631/2025, LDO 5643/2025)
        negative_cases = (
            (
                "MCR LO 5505/2024 (subvenção social sem contradição com LDO/LOA)",
                [
                    (
                        _make_meta(
                            11150,
                            "LO",
                            "5505",
                            "2024-04-03",
                            ementa="AUTORIZA O PODER EXECUTIVO MUNICIPAL A CONCEDER SUBVENÇÃO SOCIAL, NA FORMA DE AUXÍLIO FINANCEIRO A ASSOCIAÇÃO DE PAIS E AMIGOS DOS EXCEPCIONAIS – APAE DE MARECHAL CÂNDIDO RONDON – PR.",
                        ),
                        header
                        + "Art. 1º Fica o Chefe do Executivo Municipal autorizado a conceder Subvenção Social, na forma de Auxílio Financeiro, no valor de R$ 110.000,00 à Associação de Pais e Amigos dos Excepcionais - APAE de Marechal Cândido Rondon, CNPJ 77.812.345/0001-10.\n"
                        + "Art. 2º As despesas correrão por conta de dotações próprias do orçamento vigente.\n",
                    )
                ],
            ),
            (
                "MCR LO 5601/2025 (duas entidades + código de natureza 3.1.50.43.0000 não gera falso positivo)",
                [
                    (
                        _make_meta(
                            11468,
                            "LO",
                            "5601",
                            "2025-08-15",
                            ementa="AUTORIZA O PODER EXECUTIVO MUNICIPAL A CONCEDER SUBVENÇÃO SOCIAL, NA FORMA DE AUXÍLIO FINANCEIRO À ASSOCIAÇÃO LAR ROSAS UNIDAS E AO CENTRO DE INTEGRAÇÃO COMUNITÁRIA 12 DE OUTUBRO – GUARDA MIRIM DE MARECHAL CÂNDIDO RONDON – PR.",
                        ),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 180.000,00 à Associação Lar Rosas Unidas e ao Centro de Integração Comunitária 12 de Outubro, com recursos classificados na natureza 3.1.50.43.0000.\n",
                    ),
                    (
                        _make_meta(11400, "LO", "5600", "2024-12-12"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual para o exercício de 2025.\n"
                        + "Art. 5º A natureza de despesa 3.1.50.43.0000 destina-se exclusivamente à Associação Outra, CNPJ 11.222.333/0001-44.\n",
                    ),
                ],
            ),
            (
                "MCR LO 5631/2025 (lei alteradora da LO 5601/2025 com grafia divergente)",
                [
                    (
                        _make_meta(
                            11536,
                            "LO",
                            "5631",
                            "2025-10-14",
                            ementa="ALTERA A REDAÇÃO DO ART. 2º DA LEI Nº 5.601, DE 15 DE AGOSTO DE 2025, QUE AUTORIZA A CONCESSÃO DE SUBVENÇÃO SOCIAL, NA FORMA DE AUXÍLIO FINANCEIRO, À ASSOCIAÇÃO LAR ROSAS UNIDOS.",
                        ),
                        header
                        + "Art. 1º O art. 2º da Lei nº 5.601/2025 passa a vigorar com a seguinte redação para corrigir a denominação da Associação Lar Rosas Unidos, no valor de R$ 200.000,00.\n",
                    ),
                    (
                        _make_meta(9720, "LO", "9720", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                ],
            ),
            (
                "MCR LDO 5643/2025 (exercício de 2026 não se aplica a subvenção de 2025)",
                [
                    (
                        _make_meta(
                            11574,
                            "LO",
                            "5643",
                            "2025-11-27",
                            ementa="DISPÕE SOBRE AS DIRETRIZES ORÇAMENTÁRIAS DA ADMINISTRAÇÃO DIRETA E INDIRETA DO MUNICÍPIO DE MARECHAL CÂNDIDO RONDON, PARA O EXERCÍCIO FINANCEIRO DE 2026, E DÁ OUTRAS PROVIDÊNCIAS",
                        ),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício financeiro de 2026.\n"
                        + "Art. 2º É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9721, "LO", "9721", "2025-08-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "véspera da LRF (2000-05-04)",
                [
                    (
                        _make_meta(9722, "LO", "9722", "1999-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2000.\n"
                        + "Art. 18. É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9723, "LO", "9723", "2000-05-04"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "valor exatamente igual ao teto da LDO (fronteira legal)",
                [
                    (
                        _make_meta(9724, "LO", "9724", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9725, "LO", "9725", "2025-03-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 100.000,00 à Associação Esperança, CNPJ 33.444.555/0001-20.\n",
                    ),
                ],
            ),
            (
                "repasse periódico mensal não comparado a teto global da LDO",
                [
                    (
                        _make_meta(9726, "LO", "9726", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9727, "LO", "9727", "2025-03-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social de R$ 120.000,00 mensais à Associação Esperança, CNPJ 33.444.555/0001-20.\n",
                    ),
                ],
            ),
            (
                "LDO com ressalva expressa ('salvo autorização em lei específica')",
                [
                    (
                        _make_meta(9728, "LO", "9728", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 18. É vedada a concessão de subvenção social a entidades privadas com fins lucrativos, salvo autorização em lei específica.\n",
                    ),
                    (
                        _make_meta(9729, "LO", "9729", "2025-03-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "contratação pública / licitação excluída do art. 26",
                [
                    (
                        _make_meta(9730, "LO", "9730", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 18. É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9731, "LO", "9731", "2025-03-01"),
                        header
                        + "Art. 1º Fica autorizado contrato administrativo mediante licitação para prestação de serviços no valor de R$ 200.000,00 com empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "subsídio político de vereadores excluído do art. 26",
                [
                    (
                        _make_meta(9732, "LO", "9732", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 5.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9733, "LO", "9733", "2025-03-01"),
                        header
                        + "Art. 1º Fica fixado o subsídio dos vereadores para a legislatura 2025-2028 no valor de R$ 10.000,00.\n",
                    ),
                ],
            ),
            (
                "exceção do art. 26, § 1º (instituição financeira / Banco Central)",
                [
                    (
                        _make_meta(9734, "LO", "9734", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 18. É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9735, "LO", "9735", "2025-03-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 50.000,00 à instituição financeira sob atuação própria do Banco Central, empresa privada com fins lucrativos, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "beneficiário público (consórcio público / autarquia municipal)",
                [
                    (
                        _make_meta(9736, "LO", "9736", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 50.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9737, "LO", "9737", "2025-03-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 150.000,00 ao consórcio público intermunicipal de saúde, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "LOA sem sinal de exclusividade (fail closed)",
                [
                    (
                        _make_meta(9738, "LO", "9738", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 8º A dotação 02.017.08.241.0065.2091 contempla repasses à Associação Lar dos Idosos, CNPJ 11.222.333/0001-44.\n",
                    ),
                    (
                        _make_meta(9739, "LO", "9739", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Esportiva Nova Era, CNPJ 99.888.777/0001-55.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
            ),
            (
                "mesma raiz de CNPJ (matriz vs filial da mesma entidade)",
                [
                    (
                        _make_meta(9740, "LO", "9740", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 8º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Lar dos Idosos, CNPJ 11.222.333/0001-44.\n",
                    ),
                    (
                        _make_meta(9741, "LO", "9741", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Lar dos Idosos Filial, CNPJ 11.222.333/0002-25.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
            ),
            (
                "citação explícita a outra lei orçamentária não cruza com norma diferente",
                [
                    (
                        _make_meta(9742, "LO", "9742", "2025-02-15"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial no orçamento vigente de 2025.\n"
                        + "Art. 2º A dotação 06.01.28.846.0603.0002 é restrita à aplicação exclusivamente em ações de saúde hospitalar.\n",
                    ),
                    (
                        _make_meta(9743, "LO", "9743", "2025-07-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 35.000,00 à Associação Cultural Rondon, CNPJ 44.555.666/0001-88, para atividades de teatro e cultura.\n"
                        + "Art. 2º As despesas previstas no art. 1º correrão à conta da dotação 06.01.28.846.0603.0002 da Lei nº 9999/2025.\n",
                    ),
                ],
            ),
            (
                "duas leis orçamentárias tocam a mesma dotação sem citação explícita (fail closed)",
                [
                    (
                        _make_meta(9744, "LO", "9744", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 8º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Lar dos Idosos, CNPJ 11.222.333/0001-44.\n",
                    ),
                    (
                        _make_meta(9745, "LO", "9745", "2025-04-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional suplementar no orçamento de 2025.\n"
                        + "Art. 2º Fica reforçada a dotação 02.017.08.241.0065.2091 no valor de R$ 50.000,00.\n",
                    ),
                    (
                        _make_meta(9746, "LO", "9746", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Esportiva Nova Era, CNPJ 99.888.777/0001-55.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
            ),
            (
                "norma em estado de calamidade pública (LRF art. 65)",
                [
                    (
                        _make_meta(9747, "LO", "9747", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 18. É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9748, "LO", "9748", "2025-03-10"),
                        header
                        + "Art. 1º Durante o estado de calamidade pública, fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "norma revogada não dispara achado",
                [
                    (
                        _make_meta(9749, "LO", "9749", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 18. É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9750, "LO", "9750", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                    (
                        _make_meta(9751, "LO", "9751", "2025-03-20"),
                        header
                        + "Art. 1º Fica revogada na íntegra a Lei nº 9750/2025.\n",
                    ),
                ],
            ),
            (
                "cláusula de concessão negativa/proibitiva não dispara achado",
                [
                    (
                        _make_meta(9752, "LO", "9752", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9753, "LO", "9753", "2025-03-10"),
                        header
                        + "Art. 1º É vedado ao Poder Executivo conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "rateio / múltiplos beneficiários na mesma cláusula (fail closed contra teto LDO)",
                [
                    (
                        _make_meta(9754, "LO", "9754", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9755, "LO", "9755", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 150.000,00 para rateio entre a Associação Alfa e o Clube Beta.\n",
                    ),
                ],
            ),
            (
                "periodicidade ('mensalmente' / 'parcela') não comparada a teto LDO",
                [
                    (
                        _make_meta(9756, "LO", "9756", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9757, "LO", "9757", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social de R$ 120.000,00 mensalmente em 12 parcelas à Associação Esperança, CNPJ 33.444.555/0001-20.\n",
                    ),
                ],
            ),
            (
                "ressalva em parágrafo único do mesmo artigo da LDO anula vedação",
                [
                    (
                        _make_meta(9758, "LO", "9758", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n"
                        + "Parágrafo único. O disposto no caput não se aplica quando houver autorização em lei específica.\n",
                    ),
                    (
                        _make_meta(9759, "LO", "9759", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
            (
                "vedação composta na LDO (fins lucrativos + finalidade) falha fechado",
                [
                    (
                        _make_meta(9760, "LO", "9760", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º É vedada a concessão de subvenção social a entidades com fins lucrativos para eventos festivos.\n",
                    ),
                    (
                        _make_meta(9761, "LO", "9761", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90, para ações de saúde.\n",
                    ),
                ],
            ),
            (
                "teto LDO restrito a finalidade ou natureza diversa não cruza",
                [
                    (
                        _make_meta(9762, "LO", "9762", "2024-06-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º A concessão de subvenção social para eventos festivos fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n"
                        + "Art. 3º A concessão de empréstimo a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade.\n",
                    ),
                    (
                        _make_meta(9763, "LO", "9763", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 150.000,00 à Associação Hospitalar Esperança, CNPJ 33.444.555/0001-20, para ações de saúde.\n",
                    ),
                ],
            ),
            (
                "nome próprio de beneficiária ('Associação Cultural') na LOA não gera divergência de finalidade",
                [
                    (
                        _make_meta(9764, "LO", "9764", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 2º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Cultural Alfa, CNPJ 11.222.333/0001-44.\n",
                    ),
                    (
                        _make_meta(9765, "LO", "9765", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Cultural Alfa, CNPJ 11.222.333/0001-44, para ações de saúde.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
            ),
            (
                "exclusividade negada ('não exclusivamente') na LOA não dispara achado",
                [
                    (
                        _make_meta(9766, "LO", "9766", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 2º A dotação 02.017.08.241.0065.2091 destina-se não exclusivamente a ações de saúde hospitalar.\n",
                    ),
                    (
                        _make_meta(9767, "LO", "9767", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 40.000,00 à Associação Cultural Rondon, CNPJ 44.555.666/0001-88, para atividades de teatro e cultura.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
            ),
            (
                "artigo explícito ('art. 2º desta Lei') não vincula concessão do art. 1º",
                [
                    (
                        _make_meta(9768, "LO", "9768", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 2º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Comunitária Alfa, CNPJ 11.222.333/0001-44.\n",
                    ),
                    (
                        _make_meta(9769, "LO", "9769", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Comunitária Gama, CNPJ 99.888.777/0001-55.\n"
                        + "Art. 2º Fica autorizado o custeio administrativo da secretaria.\n"
                        + "Art. 3º As despesas previstas no art. 2º desta Lei correrão por conta da dotação 02.017.08.241.0065.2091.\n",
                    ),
                ],
            ),
            (
                "crédito adicional não citado expressamente não vincula por chave isolada",
                [
                    (
                        _make_meta(9770, "LO", "9770", "2025-02-15"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial no orçamento vigente de 2025.\n"
                        + "Art. 2º A dotação 06.01.28.846.0603.0002 é restrita à aplicação exclusivamente em ações de saúde hospitalar.\n",
                    ),
                    (
                        _make_meta(9771, "LO", "9771", "2025-07-01"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder auxílio financeiro no valor de R$ 35.000,00 à Associação Cultural Rondon, CNPJ 44.555.666/0001-88, para atividades de teatro e cultura.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 06.01.28.846.0603.0002.\n",
                    ),
                ],
            ),
            (
                "duas linhas na mesma LOA para a mesma dotação falham fechado",
                [
                    (
                        _make_meta(9772, "LO", "9772", "2024-12-10"),
                        header
                        + "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.\n"
                        + "Art. 2º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Comunitária Alfa, CNPJ 11.222.333/0001-44.\n"
                        + "Art. 3º A dotação 02.017.08.241.0065.2091 também atende à Associação Comunitária Gama, CNPJ 99.888.777/0001-55.\n",
                    ),
                    (
                        _make_meta(9773, "LO", "9773", "2025-06-12"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 40.000,00 à Associação Comunitária Gama, CNPJ 99.888.777/0001-55.\n"
                        + "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091 da Lei nº 9772/2024.\n",
                    ),
                ],
            ),
            (
                "norma subordinada ('observadas as diretrizes') ou exercício relativo ('exercício seguinte') ou LDO posterior ao ato",
                [
                    (
                        _make_meta(9774, "LO", "9774", "2024-06-20"),
                        header
                        + "Art. 1º Regulamenta parcerias observadas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9775, "LO", "9775", "2025-05-20"),
                        header
                        + "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício de 2025.\n"
                        + "Art. 2º É vedada a concessão de subvenção social a entidades privadas com fins lucrativos.\n",
                    ),
                    (
                        _make_meta(9776, "LO", "9776", "2025-03-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                    (
                        _make_meta(9777, "LO", "9777", "2025-06-10"),
                        header
                        + "Art. 1º Fica o Poder Executivo autorizado a conceder subvenção social no valor de R$ 50.000,00 para o exercício seguinte à empresa privada com fins lucrativos Alfa Ltda, CNPJ 12.345.678/0001-90.\n",
                    ),
                ],
            ),
        )
        for name, corpus in negative_cases:
            with self.subTest(negative_case=name):
                findings, _ = _run_fixture(corpus)
                self.assertEqual(
                    [a for a in findings if a.categoria == category],
                    [],
                )

    def test_subvencao_lrf_art26_decoders_and_fail_closed(self) -> None:
        self.assertEqual(
            decode_lrf_art26_ldo_year(
                "Art. 1º Ficam estabelecidas as diretrizes orçamentárias para o exercício financeiro de 2025."
            ),
            2025,
        )
        self.assertIsNone(
            decode_lrf_art26_ldo_year(
                "Art. 1º Regulamenta parcerias observadas as diretrizes orçamentárias para o exercício de 2025."
            )
        )
        self.assertEqual(
            decode_lrf_art26_ldo_prohibition(
                "Art. 22. Fica proibida a concessão de subvenção ou auxílio financeiro a entidades privadas para eventos festivos."
            ),
            "finalidade:eventos_festivos",
        )
        self.assertIsNone(
            decode_lrf_art26_ldo_prohibition(
                "Art. 22. Não é vedada a concessão de subvenção social a entidades privadas com fins lucrativos."
            )
        )
        grant = decode_lrf_art26_grant_clause(
            "Art. 1º Fica o Prefeito Municipal autorizado a conceder auxílio financeiro no valor de R$\u202f80.000,00 à Associação Comunitária Beta, CNPJ 22.333.444/0001-10, para realização de rodeio e eventos festivos."
        )
        self.assertIsNotNone(grant)
        assert grant is not None
        self.assertEqual(grant.finalidade, "eventos_festivos")
        self.assertEqual(grant.valor_centavos, 8000000)
        self.assertEqual(
            decode_lrf_art26_ldo_cap(
                "Art. 15. A concessão de subvenção social a entidade privada fica limitada ao valor máximo de R$ 100.000,00 por entidade."
            ),
            10000000,
        )
        self.assertIsNone(
            decode_lrf_art26_ldo_cap(
                "Art. 15. A concessão de subvenção social a entidade privada não se limita ao valor máximo de R$ 100.000,00 por entidade."
            )
        )
        self.assertEqual(
            decode_lrf_art26_budget_year(
                "Art. 1º Fica estimado o orçamento anual do Município para o exercício financeiro de 2025.",
                20241210,
            ),
            (2025, True),
        )
        self.assertEqual(
            decode_lrf_art26_budget_year(
                "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial no orçamento vigente de 2025.",
                20250215,
            ),
            (2025, False),
        )
        self.assertEqual(
            decode_lrf_art26_budget_key(
                "Art. 2º As despesas decorrentes desta Lei correrão por conta da dotação 02.017.08.241.0065.2091."
            ),
            "02.017.08.241.0065.2091",
        )
        self.assertEqual(
            decode_lrf_art26_budget_earmark(
                "Art. 8º A dotação 02.017.08.241.0065.2091 destina-se exclusivamente à Associação Cultural Alfa, CNPJ 11.222.333/0001-44."
            ),
            ("02.017.08.241.0065.2091", "11222333", None),
        )
        # Fail-closed validation rejects malformed / incomplete claims and unverified extracao
        with self.assertRaises(ValueError):
            _validate_subvencao_lrf_art26(
                {"artigo": 100},
                {"contradicao": "vedacao_expressa_ldo"},
                [],
                "lrf26_bad",
            )
        with self.assertRaises(ValueError):
            _render_module(
                "LrfArt26Unverified",
                [
                    {
                        "id": "LRF26-BAD",
                        "teorema": "lrf26_bad",
                        "categoria": "subvencao_lrf_art26",
                        "extracao": "nao_verificada",
                        "artigo": 100,
                        "payload": {},
                        "evidencias": [],
                    }
                ],
            )

    def test_delegacao_decreto_reserva_legal_verified_extraction_and_guardrails(
        self,
    ) -> None:
        positive_cases = [
            (
                "Art. 3º A fixação do valor e do procedimento para fiscalização e aplicação da multa serão definidos pelo Poder Executivo Municipal através de Decreto.",
                ("fixacaoMultaSemFaixa", "decreto", False),
            ),
            (
                "Art. 29 - As multas terão seus valores fixados através de decreto regulamentar, conforme a gravidade da infração.",
                ("fixacaoMultaSemFaixa", "decreto", False),
            ),
            (
                "§ 4° O Poder Executivo fica autorizado a estabelecer, por Decreto, redução sobre o ISSQN Fixo limitada a 20% (vinte por cento) do tributo.",
                ("reducaoTributaria", "decreto", False),
            ),
            (
                "Art. 20 A atualização do Anexo 11 e Anexo 111 - Tabela de Valores por m2 se fará através de Decreto do Executivo Municipal.",
                ("atualizacaoTabelaIptuSemIndice", "decreto", False),
            ),
            (
                "Art. 1º O Poder Executivo poderá fixar por Decreto o valor da multa.",
                ("fixacaoMultaSemFaixa", "decreto", False),
            ),
        ]
        for clause, expected in positive_cases:
            with self.subTest(positive_clause=clause):
                self.assertEqual(decode_delegation_clause_strict(clause), expected)

        guarded_cases = [
            (
                "Art. 2º A atualização monetária da Tabela de Valores por m² do IPTU será feita por Decreto, limitada ao INPC.",
                ("atualizacaoTabelaIptuSemIndice", "decreto", True),
            ),
            (
                "Art. 2º A atualização da Tabela de Valores do IPTU por Decreto observará o IPCA.",
                ("atualizacaoTabelaIptuSemIndice", "decreto", True),
            ),
            (
                "Art. 2º A atualização da Tabela de Valores do IPTU por Decreto observará o IGP-M.",
                ("atualizacaoTabelaIptuSemIndice", "decreto", True),
            ),
            (
                "Art. 5º O valor da multa será fixado por Decreto, observados o mínimo de 10 UFM e o máximo de 100 UFM.",
                ("fixacaoMultaSemFaixa", "decreto", True),
            ),
            (
                "Art. 5º O valor da multa será fixado por Decreto de 100 a 500 reais.",
                ("fixacaoMultaSemFaixa", "decreto", True),
            ),
            (
                "Art. 1º O valor da multa será fixado por Decreto entre 0,5% e 2,5% do valor da operação.",
                ("fixacaoMultaSemFaixa", "decreto", True),
            ),
            (
                "Art. 1º O valor da multa será fixado por Decreto de R$ 1.000,50 a R$ 5.000,00.",
                ("fixacaoMultaSemFaixa", "decreto", True),
            ),
        ]
        for clause, expected in guarded_cases:
            with self.subTest(guarded_clause=clause):
                self.assertEqual(decode_delegation_clause_strict(clause), expected)

        non_matches = [
            "",
            " Art. 3º O valor da multa será fixado por Decreto.",
            "Art. 4º Fica o Poder Executivo autorizado a regulamentar esta Lei por Decreto no prazo de 90 dias.",
            "Art. 3º Fica o Executivo autorizado a promover, por Decreto, a redução de dotações orçamentárias.",
            "I - 50% de desconto sobre a Taxa de Licença para microempresas definidas pelo Decreto nº 613.",
            "Art. 26. O Executivo editará Decreto atualizando o descritivo do anexo da Planta Genérica de Valores.",
            "Art. 1º É vedado ao Poder Executivo fixar por Decreto o valor da multa.",
            "Art. 1º É proibida a fixação por Decreto do valor da multa.",
            "Art. 1º O Poder Executivo não poderá fixar por Decreto o valor da multa.",
            "Art. 1º Não será concedida redução sobre o ISSQN por Decreto.",
        ]
        for clause in non_matches:
            with self.subTest(non_match=clause):
                self.assertIsNone(decode_delegation_clause_strict(clause))

        # End-to-end fixture across all 3 domains
        entries = [
            (
                _make_meta(
                    9301, "LO", "9301", "2023-10-05", data_publicacao="2023-10-10"
                ),
                "Art. 1º Obrigação.\nArt. 2º A fixação do valor da multa será definida por Decreto.\n",
            ),
            (
                _make_meta(
                    9302, "LC", "9302", "2019-12-18", data_publicacao="2019-12-20"
                ),
                "Art. 1º O Executivo fica autorizado a estabelecer, por Decreto, redução sobre o ISSQN Fixo até 20%.\n",
            ),
            (
                _make_meta(
                    9303, "LO", "9303", "2020-04-23", data_publicacao="2020-04-24"
                ),
                "Art. 1º Inclui imóveis na Planta Genérica de Valores.\n"
                "Art. 2º A atualização da Tabela de Valores por m² se fará através de Decreto do Executivo.\n",
            ),
            # Guardrail: fine law that fixes a legal range in the same article
            (
                _make_meta(
                    9304, "LO", "9304", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º A infração sujeita o infrator à multa de 10 a 100 UFM.\n"
                "§ 1º O valor da multa será definido em Decreto conforme a gravidade.\n",
            ),
            # Guardrail: fine law that explicitly links to the article defining the legal range
            (
                _make_meta(
                    9306, "LO", "9306", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º A infração sujeita o infrator à multa de 10 a 100 UFM.\n"
                "Art. 2º O valor da multa prevista no art. 1º será definido em Decreto conforme a gravidade.\n",
            ),
            # Guardrail: explicit prohibition of delegation must NOT emit a violation
            (
                _make_meta(
                    9307, "LO", "9307", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º É vedado ao Poder Executivo fixar por Decreto o valor da multa.\n",
            ),
            # Mixed-offense positive case: unrelated fine range in Art. 1º must NOT suppress delegation in Art. 2º
            (
                _make_meta(
                    9308, "LO", "9308", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º A obstrução de via pública sujeita o infrator à multa de 10 a 100 UFM.\n"
                "Art. 2º O Poder Executivo poderá fixar por Decreto o valor da multa por fraude.\n",
            ),
            # Mixed-inciso positive case: fine range in inciso I must NOT suppress unbounded delegation in inciso II
            (
                _make_meta(
                    9309, "LO", "9309", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º São infrações administrativas:\n"
                "I - obstruir via pública, com multa de 10 a 100 UFM;\n"
                "II - fraudar licença, cujo valor da multa será fixado por Decreto.\n",
            ),
            # Guardrail: fractional percentage range bounds must NOT emit a violation
            (
                _make_meta(
                    9311, "LO", "9311", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º O valor da multa será fixado por Decreto entre 0,5% e 2,5% do valor da operação.\n",
            ),
            # Cross-article paragraph mismatch: § 1º range must NOT suppress delegation referencing § 2º do art. 1º
            (
                _make_meta(
                    9312, "LO", "9312", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º São infrações administrativas.\n"
                "§ 1º Obstruir via pública, com multa de 10 a 100 UFM.\n"
                "§ 2º Fraudar licença.\n"
                "Art. 2º O valor da multa pela infração prevista no § 2º do art. 1º será fixado por Decreto.\n",
            ),
            # Guardrail: cross-article paragraph match (§ 1º do art. 1º) DOES suppress delegation
            (
                _make_meta(
                    9313, "LO", "9313", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º São infrações administrativas.\n"
                "§ 1º Obstruir via pública, com multa de 10 a 100 UFM.\n"
                "§ 2º Fraudar licença.\n"
                "Art. 2º O valor da multa pela infração prevista no § 1º do art. 1º será fixado por Decreto.\n",
            ),
            # Revoked range must NOT suppress delegation on surviving clause
            (
                _make_meta(
                    9314, "LO", "9314", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º A infração sujeita o infrator à multa de 10 a 100 UFM. (Revogado)\n"
                "Art. 2º O valor da multa prevista no art. 1º será fixado por Decreto.\n",
            ),
            # Guardrail: enclosing paragraph heading (§ 2º) must not shadow attached suffix ref (art. 1º, § 1º)
            (
                _make_meta(
                    9315, "LO", "9315", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º São infrações administrativas.\n"
                "§ 1º Obstruir via pública, com multa de 10 a 100 UFM.\n"
                "Art. 2º Disposições gerais.\n"
                "§ 2º A multa do art. 1º, § 1º, terá seu valor fixado por Decreto.\n",
            ),
            # Guardrail: enclosing paragraph heading (§ 2º) with prefix ref (§ 1º do art. 1º) also suppresses
            (
                _make_meta(
                    9316, "LO", "9316", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º São infrações administrativas.\n"
                "§ 1º Obstruir via pública, com multa de 10 a 100 UFM.\n"
                "Art. 2º Disposições gerais.\n"
                "§ 2º A multa do § 1º do art. 1º terá seu valor fixado por Decreto.\n",
            ),
            # Guardrail: IPTU update with grouped thousands amount (R$ 1.000,00) keeps IPCA limit in clause
            (
                _make_meta(
                    9317, "LO", "9317", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º A atualização da Tabela de Valores do IPTU por Decreto, sobre a base de R$ 1.000,00, fica limitada à variação do IPCA.\n",
            ),
            # Cross-article subdivision (§ 1º do art. 1º) must NOT leak into same-article § 1º range matching
            (
                _make_meta(
                    9318, "LO", "9318", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º São infrações administrativas.\n"
                "§ 1º Fraudar licença.\n"
                "Art. 2º Infrações e multas.\n"
                "§ 1º Obstruir via pública, com multa de 10 a 100 UFM.\n"
                "§ 2º O valor da multa por fraude de licença prevista no § 1º do art. 1º será fixado por Decreto.\n",
            ),
            # Guardrail: IPTU update tied to official INPC index
            (
                _make_meta(
                    9305, "LO", "9305", "2023-11-01", data_publicacao="2023-11-02"
                ),
                "Art. 1º A atualização monetária da Tabela de Valores por m² se fará por Decreto, limitada ao INPC.\n",
            ),
        ]
        achados, _ = _run_fixture(entries)
        delegs = [
            a for a in achados if a.categoria == "delegacao_decreto_reserva_legal"
        ]
        self.assertEqual(
            len(delegs), 8, f"Expected 8 delegation findings, got {delegs}"
        )
        self.assertEqual(
            {a.norma_origem for a in delegs},
            {
                "LO 9301/2023",
                "LC 9302/2019",
                "LO 9303/2020",
                "LO 9308/2023",
                "LO 9309/2023",
                "LO 9312/2023",
                "LO 9314/2023",
                "LO 9318/2023",
            },
        )
        self.assertEqual(
            {a.payload["materia"] for a in delegs},
            {
                "fixacaoMultaSemFaixa",
                "reducaoTributaria",
                "atualizacaoTabelaIptuSemIndice",
            },
        )
        for finding in delegs:
            self.assertEqual(finding.extracao, "verificada_no_kernel")
            content, count = _render_module("DelegVerified", [asdict(finding)])
            self.assertEqual(count, 1)
            self.assertIn(
                "BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere", content
            )
            self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # Validation rejects forged quote (with INPC limit) and mismatched materia
        base_dict = asdict(delegs[0])
        forged_limit = json.loads(json.dumps(base_dict))
        forged_limit["evidencias"][0]["trecho_exato"] = (
            "Art. 2º O valor da multa será fixado por Decreto, respeitando o mínimo de 10 UFM."
        )
        forged_limit["evidencias"][0]["fim"] = forged_limit["evidencias"][0][
            "inicio"
        ] + len(forged_limit["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("DelegBadLimit", [forged_limit])

        forged_materia = json.loads(json.dumps(base_dict))
        forged_materia["payload"]["materia"] = "reducaoTributaria"
        with self.assertRaises(ValueError):
            _render_module("DelegBadMateria", [forged_materia])

    def test_comando_alterador_divergente_extraction_validation_and_guards(
        self,
    ) -> None:
        # Positive cases: quoted, unquoted with OCR noise, coupled letter suffixes.
        pos_cases = [
            (
                "quoted_lc162_style",
                "Art. 17. Acrescenta o parágrafo único ao art. 257 da Lei Complementar nº 026, de 23 de dezembro de 2002, que passa a vigorar com a seguinte redação:\n"
                "“Art. 297. Parágrafo único. Texto alterado.”\n",
                25700,
                29700,
            ),
            (
                "unquoted_lc168_style",
                "Art. 1º O Art. 122, da Lei Complementar nº 154/2024 passa a vigorar com a seguinte alteração:\n"
                "fa)\n"
                "Art. 88. Ao ocupante do cargo fica assegurada a gratificação.\n"
                "”\n"
                "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                12200,
                8800,
            ),
            (
                "coupled_suffix_mismatch",
                "Art. 1º O art. 10-A da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 10-B. Novo texto.”\n",
                1001,
                1002,
            ),
            (
                "coupled_suffix_en_dash_mismatch",
                "Art. 1º O art. 10-A da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 10–B. Novo texto.”\n",
                1001,
                1002,
            ),
            (
                "spaced_hyphen_not_suffix",
                "Art. 1º O art. 24 da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 25 - A concessão será regulamentada.”\n",
                2400,
                2500,
            ),
        ]
        for name, text, exp_decl, exp_trans in pos_cases:
            with self.subTest(positive=name):
                meta = _make_meta(
                    9301, "LC", "9301", "2025-05-01", data_publicacao="2025-05-02"
                )
                achados, _ = _run_fixture([(meta, text)])
                hits = [
                    a for a in achados if a.categoria == "comando_alterador_divergente"
                ]
                self.assertEqual(len(hits), 1, f"{name}: got {hits}")
                self.assertEqual(hits[0].extracao, "verificada_no_kernel")
                self.assertEqual(hits[0].payload["art_comando"], exp_decl)
                self.assertEqual(hits[0].payload["art_transcrito"], exp_trans)
                content, count = _render_module("CmdDivPos", [asdict(hits[0])])
                self.assertEqual(count, 1)
                self.assertIn(
                    "BrLaw.Evidencia.ComandoAlteradorDivergenteConfere", content
                )
                self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # Negative guardrails: must emit zero comando_alterador_divergente findings.
        neg_cases = [
            (
                "equal_articles",
                "Art. 1º O Art. 24 da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 24 - A concessão será regulamentada.”\n",
            ),
            (
                "same_suffix_en_dash",
                "Art. 1º O art. 10-A da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 10–A. Novo texto.”\n",
            ),
            (
                "same_suffix_em_dash",
                "Art. 1º O art. 10-A da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 10—A. Novo texto.”\n",
            ),
            (
                "insertion_anchor_apos",
                "Art. 1º Fica acrescido, após o art. 10 da Lei nº 100/2020, o seguinte dispositivo, com a seguinte redação:\n"
                "“Art. 10-A. O benefício será concedido na forma do regulamento.”\n",
            ),
            (
                "insertion_anchor_antes",
                "Art. 1º Fica inserido, antes do art. 10 da Lei nº 100/2020, novo artigo com a seguinte redação:\n"
                "“Art. 9º-A. Novo texto.”\n",
            ),
            (
                "plural_command",
                "Art. 1º Os arts. 10 e 11 da Lei nº 100/2020 passam a vigorar com a seguinte redação:\n"
                "“Art. 11. Texto.”\n",
            ),
            (
                "structural_chapter_command",
                "Art. 1º O Capítulo II da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Art. 10. Texto.”\n",
            ),
            (
                "missing_art_dot_prefix",
                "Art. 7º Altera o art. 19 da Lei nº 100/2020, que passa a vigorar com a seguinte redação:\n"
                "“Art 197. Texto com OCR corrompido.”\n",
            ),
            (
                "next_unquoted_amending_article",
                "Art. 19. Altera o art. 275 da Lei nº 100/2020, que passa a vigorar com a seguinte redação:\n"
                "CA 27S. Texto ilegível.\n"
                "Art. 20. Ficam alterados outros dispositivos.\n",
            ),
            (
                "sentence_break_ocr_merged_articles",
                "Art. 2º Fica revogado o art. 6º da Lei nº 100/2020. Fica alterado o dispositivo seguinte, que passa a vigorar com a seguinte redação:\n"
                "“Art. 7º Novo texto.”\n",
            ),
            (
                "two_target_articles_in_command",
                "Art. 1º O art. 10 e o art. 11 da Lei nº 100/2020 passam a vigorar com a seguinte redação:\n"
                "“Art. 11. Texto.”\n",
            ),
            (
                "wrapped_article_list_newline_e",
                "Art. 1º Dá-se nova redação ao art. 10 e\n"
                "11 da Lei nº 100/2020, com a seguinte redação:\n"
                "“Art. 11. Novo texto.”\n",
            ),
            (
                "wrapped_article_list_newline_e_ordinal",
                "Art. 1º Dá-se nova redação ao art. 8º e\n"
                "9º da Lei nº 100/2020, com a seguinte redação:\n"
                "“Art. 9º. Novo texto.”\n",
            ),
            (
                "wrapped_article_list_newline_comma",
                "Art. 1º Dá-se nova redação ao art. 10,\n"
                "11 da Lei nº 100/2020, com a seguinte redação:\n"
                "“Art. 11. Novo texto.”\n",
            ),
            (
                "later_quotation_after_completed_quote_and_introducer",
                "Art. 1º O art. 10 da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Parágrafo único. Texto novo.”\n"
                "§ 1º Para fins de comparação, transcreve-se o seguinte dispositivo:\n"
                "“Art. 11. Texto anterior.”\n",
            ),
            (
                "later_quotation_after_completed_quote_only",
                "Art. 1º O art. 10 da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "“Parágrafo único. Texto novo.”\n"
                "“Art. 11. Outro texto.”\n",
            ),
            (
                "later_quotation_after_new_introducer",
                "Art. 1º O art. 10 da Lei nº 100/2020 passa a vigorar com a seguinte redação:\n"
                "§ 1º Para fins de comparação, transcreve-se o seguinte dispositivo:\n"
                "“Art. 11. Texto anterior.”\n",
            ),
        ]
        for name, text in neg_cases:
            with self.subTest(negative=name):
                meta = _make_meta(
                    9302, "LO", "9302", "2025-05-01", data_publicacao="2025-05-02"
                )
                achados, _ = _run_fixture([(meta, text)])
                hits = [
                    a for a in achados if a.categoria == "comando_alterador_divergente"
                ]
                self.assertEqual(hits, [], f"{name}: unexpectedly emitted {hits}")

        # Python validation rejects tampered verified evidence.
        meta = _make_meta(
            9303, "LC", "9303", "2025-05-01", data_publicacao="2025-05-02"
        )
        text = (
            "Art. 1º O Art. 122 da Lei Complementar nº 154/2024 passa a vigorar com a seguinte redação:\n"
            "“Art. 88. Novo texto.”\n"
        )
        achados, _ = _run_fixture([(meta, text)])
        base_dict = asdict(
            next(a for a in achados if a.categoria == "comando_alterador_divergente")
        )

        forged_equal = json.loads(json.dumps(base_dict))
        forged_equal["payload"]["art_transcrito"] = 12200
        with self.assertRaises(ValueError):
            _render_module("CmdDivBadEqual", [forged_equal])

        forged_plural = json.loads(json.dumps(base_dict))
        forged_plural["evidencias"][0]["trecho_exato"] = forged_plural["evidencias"][0][
            "trecho_exato"
        ].replace("O Art. 122", "Os Arts. 122")
        forged_plural["evidencias"][0]["fim"] = forged_plural["evidencias"][0][
            "inicio"
        ] + len(forged_plural["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("CmdDivBadPlural", [forged_plural])

        forged_trans = json.loads(json.dumps(base_dict))
        forged_trans["payload"]["art_transcrito"] = 9900
        with self.assertRaises(ValueError):
            _render_module("CmdDivBadTrans", [forged_trans])

        # Fallback non-verified generation uses RegraSobreDadosExtraidos + comandoDivergente.
        fallback = json.loads(json.dumps(base_dict))
        fallback["extracao"] = "nao_verificada"
        fb_content, fb_count = _render_module("CmdDivFallback", [fallback])
        self.assertEqual(fb_count, 1)
        self.assertIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", fb_content)
        self.assertIn("comandoDivergente", fb_content)

    def test_hierarquia_normativa_verified_extraction_and_fail_closed_controls(
        self,
    ) -> None:
        # 1. Strict hierarchy clause decoder: positive forms
        valid_clauses = [
            (
                "Fica revogada a Lei Complementar nº 10/2010.",
                ("revoga", "LC", 10, 2010, 0, 0, None),
            ),
            (
                "Revoga o art. 5º da Lei Complementar nº 10/2010.",
                ("revoga", "LC", 10, 2010, 500, 0, None),
            ),
            (
                "Fica revogado o § 2º do art. 5º da Lei Complementar nº 10/2010.",
                ("revoga", "LC", 10, 2010, 500, 200, None),
            ),
            (
                "Altera a Lei Complementar nº 10/2010.",
                ("altera", "LC", 10, 2010, 0, 0, None),
            ),
            (
                "Altera o art. 3º da Lei Complementar Municipal nº 10, de 10 de maio de 2010.",
                ("altera", "LC", 10, 2010, 300, 0, 20100510),
            ),
            (
                "Dá nova redação ao art. 5º, parágrafo único, da Lei Orgânica Municipal nº 1/1990:",
                ("altera", "LOM", 1, 1990, 500, 1, None),
            ),
            (
                "Acrescenta o § 3º ao art. 12 da Emenda à Lei Orgânica nº 4/2015:",
                ("altera", "ELO", 4, 2015, 1200, 300, None),
            ),
            (
                "O art. 7º da Lei Complementar nº 10/2010 passa a vigorar com a seguinte redação:",
                ("altera", "LC", 10, 2010, 700, 0, None),
            ),
        ]
        for clause, exp in valid_clauses:
            with self.subTest(valid_clause=clause):
                dec = decode_hierarchy_clause_strict(clause)
                self.assertIsNotNone(dec)
                assert dec is not None
                self.assertEqual(
                    (
                        dec["operacao"],
                        dec["tipo"],
                        dec["numero"],
                        dec["ano"],
                        dec["artigo"],
                        dec["paragrafo"],
                        dec["data_escrita"],
                    ),
                    exp,
                )

        # 2. Strict hierarchy clause decoder: rejected non-operative / adversarial strings
        invalid_clauses = [
            "",
            "conforme a Lei Complementar nº 10/2010.",
            "nos termos da Lei Complementar nº 10/2010.",
            "“Fica revogada a Lei Complementar nº 10/2010.”",
            "Não fica revogada a Lei Complementar nº 10/2010.",
            "Se houver recurso, altera a Lei Complementar nº 10/2010.",
            "Fica revogada a Lei Complementar nº 10/2010 no que couber.",
            "Altera a Lei Complementar nº 10/2010",
            "Acrescenta a Lei Complementar nº 10/2010.",
            "O art. 7º da Lei Complementar nº 10/2010 passa a vigorar.",
        ]
        for bad in invalid_clauses:
            with self.subTest(invalid_clause=bad):
                self.assertIsNone(decode_hierarchy_clause_strict(bad))

        # 3. End-to-end positive hierarchy crossings (LO->LC, LO->LOM, LC->LOM, LC->ELO)
        lc_t = _make_meta(710, "LC", "10", "2010-05-10", data_publicacao="2010-05-11")
        lom_t = _make_meta(711, "LOM", "1", "1990-04-05", data_publicacao="1990-04-06")
        elo_t = _make_meta(712, "ELO", "4", "2015-03-10", data_publicacao="2015-03-11")
        fixtures_pos = [
            (lc_t, "Art. 1º Norma complementar.\nArt. 5º Disposição.\n"),
            (lom_t, "Art. 1º Lei Orgânica.\nArt. 5º Disposição.\n"),
            (elo_t, "Art. 1º Emenda à Lei Orgânica.\nArt. 12. Disposição.\n"),
            (
                _make_meta(720, "LO", "200", "2020-01-10"),
                "Art. 1º Fica revogado o art. 5º da Lei Complementar nº 10/2010.\n",
            ),
            (
                _make_meta(721, "LO", "201", "2020-02-10"),
                "Art. 1º O art. 5º da Lei Complementar nº 10/2010 passa a vigorar com a seguinte redação:\n"
                "“Art. 5º Novo texto.”\n",
            ),
            (
                _make_meta(722, "LO", "202", "2020-03-10"),
                "Art. 1º Dá nova redação ao art. 5º, parágrafo único, da Lei Orgânica Municipal nº 1/1990:\n"
                "“Parágrafo único. Texto.”\n",
            ),
            (
                _make_meta(723, "LC", "203", "2020-04-10"),
                "Art. 1º Acrescenta o § 3º ao art. 12 da Emenda à Lei Orgânica nº 4/2015:\n"
                "“§ 3º Texto.”\n",
            ),
        ]
        ach_pos, _ = _run_fixture(fixtures_pos)
        hier_pos = [a for a in ach_pos if a.categoria == "hierarquia_normativa"]
        self.assertEqual(len(hier_pos), 4, f"Expected 4 findings, got {hier_pos}")
        by_src = {a.norma_origem: a for a in hier_pos}
        self.assertEqual(by_src["LO 200/2020"].artigo, 500)
        self.assertEqual(by_src["LO 200/2020"].payload["operacao"], "revoga")
        self.assertEqual(by_src["LO 201/2020"].artigo, 500)
        self.assertEqual(by_src["LO 201/2020"].payload["operacao"], "altera")
        self.assertEqual(by_src["LO 202/2020"].artigo, 500)
        self.assertEqual(by_src["LO 202/2020"].paragrafo, 1)
        self.assertEqual(by_src["LO 202/2020"].payload["alvo"], "leiOrganica")
        self.assertEqual(by_src["LC 203/2020"].artigo, 1200)
        self.assertEqual(by_src["LC 203/2020"].paragrafo, 300)
        self.assertEqual(
            by_src["LC 203/2020"].payload,
            {"origem": "leiComplementar", "alvo": "leiOrganica", "operacao": "altera"},
        )
        for finding in hier_pos:
            self.assertEqual(finding.extracao, "verificada_no_kernel")
            content, count = _render_module("HierPosCheck", [asdict(finding)])
            self.assertEqual(count, 1)
            self.assertIn("BrLaw.Evidencia.HierarquiaNormativaConfere", content)
            self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", content)

        # 4. Allowed same/higher-level amendments & passive references emit zero findings
        lo_t = _make_meta(713, "LO", "15", "2010-05-10")
        ach_clean, _ = _run_fixture(
            [
                (lc_t, "Art. 1º LC.\n"),
                (lo_t, "Art. 1º LO.\n"),
                (lom_t, "Art. 1º LOM.\n"),
                (
                    _make_meta(730, "LC", "300", "2020-05-10"),
                    "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n"
                    "Art. 2º Altera a Lei nº 15/2010.\n",
                ),
                (
                    _make_meta(731, "LOM", "301", "2020-05-10"),
                    "Art. 1º Altera a Lei Complementar nº 10/2010.\n",
                ),
                (
                    _make_meta(732, "ELO", "302", "2020-05-10"),
                    "Art. 1º Altera o art. 1º da Lei Orgânica nº 1/1990.\n",
                ),
                (
                    _make_meta(733, "LO", "303", "2020-05-10"),
                    "Art. 1º Aplicam-se as regras nos termos da Lei Complementar nº 10/2010.\n",
                ),
            ]
        )
        self.assertEqual(
            [a for a in ach_clean if a.categoria == "hierarquia_normativa"], []
        )

        # 5. Adversarial fail-closed controls: never promote to verificada_no_kernel
        # 5a. Quoted, negated, conditional, or qualified clauses
        for label, body in (
            (
                "quoted_proposal",
                "Art. 1º Fica rejeitada a proposta: “Altera a Lei Complementar nº 10/2010.”\n",
            ),
            (
                "negated_altera",
                "Art. 1º Não fica alterada a Lei Complementar nº 10/2010.\n",
            ),
            (
                "qualifier_tail",
                "Art. 1º Altera a Lei Complementar nº 10/2010 no que couber.\n",
            ),
            (
                "written_date_conflict",
                "Art. 1º Altera a Lei Complementar nº 10, de 15 de maio de 2010.\n",
            ),
        ):
            with self.subTest(adversarial_clause=label):
                ach_adv, _ = _run_fixture(
                    [
                        (lc_t, "Art. 1º LC.\n"),
                        (_make_meta(740, "LO", "400", "2020-06-10"), body),
                    ]
                )
                for h in (a for a in ach_adv if a.categoria == "hierarquia_normativa"):
                    self.assertEqual(h.extracao, "nao_verificada")
                    self.assertEqual(
                        h.extracao_motivo, "clausula_hierarquia_nao_decodificavel"
                    )

        # 5b. Ambiguous target catalog key
        lc_dup1 = _make_meta(750, "LC", "10", "2010-05-10")
        lc_dup2 = _make_meta(751, "LC", "10", "2010-05-11")
        lo_ref_dup = _make_meta(752, "LO", "500", "2020-06-10")
        ach_dup, _ = _run_fixture(
            [
                (lc_dup1, "Art. 1º A.\n"),
                (lc_dup2, "Art. 1º B.\n"),
                (lo_ref_dup, "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n"),
            ]
        )
        hier_dup = [a for a in ach_dup if a.categoria == "hierarquia_normativa"]
        self.assertEqual(len(hier_dup), 1)
        self.assertEqual(hier_dup[0].extracao, "nao_verificada")
        self.assertEqual(hier_dup[0].extracao_motivo, "chave_catalogo_ambigua")

        # 5c. Incomplete catalog (missing target date)
        lc_nodate = _make_meta(760, "LC", "10", "2010-05-10")
        lc_nodate.data = ""
        lo_ref_nd = _make_meta(761, "LO", "501", "2020-06-10")
        ach_nd, _ = _run_fixture(
            [
                (lc_nodate, "Art. 1º A.\n"),
                (lo_ref_nd, "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n"),
            ]
        )
        hier_nd = [a for a in ach_nd if a.categoria == "hierarquia_normativa"]
        self.assertEqual(len(hier_nd), 1)
        self.assertEqual(hier_nd[0].extracao, "nao_verificada")
        self.assertEqual(hier_nd[0].extracao_motivo, "catalogo_incompleto_ou_invalido")

        # 5d. Same source_id across origin and target
        lc_same_sid = _make_meta(770, "LC", "10", "2010-05-10")
        lo_same_sid = _make_meta(770, "LO", "502", "2020-06-10")
        ach_sid, _ = _run_fixture(
            [
                (lc_same_sid, "Art. 1º A.\n"),
                (lo_same_sid, "Art. 1º Fica revogada a Lei Complementar nº 10/2010.\n"),
            ]
        )
        hier_sid = [a for a in ach_sid if a.categoria == "hierarquia_normativa"]
        self.assertEqual(len(hier_sid), 1)
        self.assertEqual(hier_sid[0].extracao, "nao_verificada")
        self.assertEqual(hier_sid[0].extracao_motivo, "emissor_invalido")

        # 6. Python gen_lean validation rejects forged verified claims
        base_dict = asdict(by_src["LO 200/2020"])

        forged_same_level = json.loads(json.dumps(base_dict))
        forged_same_level["payload"]["origem"] = "leiComplementar"
        with self.assertRaises(ValueError):
            _render_module("HierBadLevel", [forged_same_level])

        forged_op = json.loads(json.dumps(base_dict))
        forged_op["payload"]["operacao"] = "altera"
        with self.assertRaises(ValueError):
            _render_module("HierBadOp", [forged_op])

        forged_sid = json.loads(json.dumps(base_dict))
        forged_sid["evidencias"][0]["source_id"] = 99999
        with self.assertRaises(ValueError):
            _render_module("HierBadSid", [forged_sid])

        forged_quote = json.loads(json.dumps(base_dict))
        forged_quote["evidencias"][0]["trecho_exato"] = (
            "nos termos da Lei Complementar nº 10/2010."
        )
        forged_quote["evidencias"][0]["fim"] = forged_quote["evidencias"][0][
            "inicio"
        ] + len(forged_quote["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("HierBadQuote", [forged_quote])

        # Fallback nao_verificada rendering still uses RegraSobreDadosExtraidos + podeAlterar
        fallback_h = json.loads(json.dumps(base_dict))
        fallback_h["extracao"] = "nao_verificada"
        fb_h, fb_h_count = _render_module("HierFallback", [fallback_h])
        self.assertEqual(fb_h_count, 1)
        self.assertIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", fb_h)
        self.assertIn("BrLaw.Regras.podeAlterar", fb_h)

    def test_remissao_artigo_inexistente_verified_extraction_and_guardrails(
        self,
    ) -> None:
        from tests.test_invariants import (
            _extract_theorems,
            _is_valid_achados_proof,
        )

        clean_target = (
            "A Câmara Municipal aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
            "Art. 1º Primeira disposição geral.\n"
            "Art. 2º Segunda disposição complementar.\n"
            "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
        )

        def _expected_lf(text: str) -> int:
            nls = text.count("\n")
            return nls if text.endswith("\n") else nls + 1

        # 1. Direct Python mirror positive + fail-closed adversarial checks
        self.assertTrue(
            verify_remissao_artigo_inexistente_alvo_strict(
                clean_target, 9900, _expected_lf(clean_target)
            )
        )
        self.assertTrue(
            verify_remissao_artigo_inexistente_alvo_strict(
                clean_target, 201, _expected_lf(clean_target)
            )
        )
        self.assertFalse(
            verify_remissao_artigo_inexistente_alvo_strict(
                clean_target, 9900, _expected_lf(clean_target) + 1
            )
        )
        wrapped_and_repeal = (
            "Art. 1º Primeira disposição.\n"
            "Art. 2º Segunda disposição.\n"
            "Art. 3º Esta Lei entra em\n"
            "vigor na data de sua publicação.\n"
            "Art. 4º Revogam-se as disposições em contrário.\n"
            "Gabinete do Prefeito, em 10 de maio de 2020.\n"
        )
        self.assertTrue(
            verify_remissao_artigo_inexistente_alvo_strict(
                wrapped_and_repeal, 9900, _expected_lf(wrapped_and_repeal)
            )
        )

        # Target adversarial counterexamples that must fail closed
        for label, bad_text, art_code in (
            ("existing_article", clean_target, 200),
            (
                "revoked_article",
                "Art. 1º A.\nArt. 2º (Revogado)\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                200,
            ),
            (
                "uppercase_heading",
                "Art. 1º A.\nArt. 2º B.\nART. 4º Esta Lei entra em vigor na data de sua publicação.\n",
                400,
            ),
            (
                "spaced_suffix",
                "Art. 1º A.\nArt. 2º -A Regra.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                201,
            ),
            (
                "spaced_dash_space_suffix",
                "Art. 1º A.\nArt. 2º - B Disposição.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                202,
            ),
            (
                "article_range",
                "Art. 1º A.\nArt. 2º a 4º (Revogados)\nArt. 5º Esta Lei entra em vigor na data de sua publicação.\n",
                300,
            ),
            (
                "article_range_ate",
                "Art. 1º A.\nArt. 2º até 4º (Revogados)\nArt. 5º Esta Lei entra em vigor na data de sua publicação.\n",
                400,
            ),
            (
                "artigo_unico",
                "Art. 1º A.\nArtigo único Disposição.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "signature_embedded_heading",
                clean_target + "Gabinete do Prefeito. Art. 4º Outra regra.\n",
                400,
            ),
            (
                "truncated_closing_mid_sentence",
                "Art. 1º A.\nArt. 2º B.\nArt. 3º Esta Lei entra em vigor na data de",
                9900,
            ),
            (
                "truncated_closing_period",
                "Art. 1º A.\nArt. 2º B.\nArt. 3º Esta Lei entra em vigor na data de.\n",
                9900,
            ),
            (
                "non_operative_embedded_closing",
                "Art. 1º A.\nArt. 2º B.\nArt. 3º Não é verdade que esta lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "duplicate_closing_same_article",
                "Art. 1º A.\nArt. 2º B.\nArt. 3º Esta Lei entra em vigor na data de sua publicação. Esta Lei entra em vigor em 2025.\n",
                9900,
            ),
            (
                "double_enacting_same_line",
                "Sanciono a seguinte Lei: Sanciono a seguinte Lei:\nArt. 1º A.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "ocr_noise_char",
                "Art. 1º A.\nAr¢. 4º Regra.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                400,
            ),
            (
                "bullet_prefixed_heading",
                "Art. 1º Primeira regra.\nArt. 2º Segunda regra.\n• Art. 2º-A Regra especial.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                201,
            ),
            (
                "interrogative_closing",
                "Art. 1º Primeira regra.\nArt. 2º Segunda regra.\nArt. 3º Esta Lei entra em vigor? Não se conhece a data de sua publicação.\n",
                9900,
            ),
            (
                "enacting_formula_on_signature_line",
                clean_target + "Gabinete do Prefeito. Sanciono a seguinte Lei:\n",
                9900,
            ),
            (
                "glued_inline_heading",
                "Art. 1º Regra. Art. 2º Outra.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                200,
            ),
            ("empty_text", "", 100),
            ("prose_only", "Lei sem artigos estruturados.\n", 100),
            (
                "truncated_no_closing",
                "Art. 1º Primeira.\nArt. 2º Segunda.\n",
                9900,
            ),
            (
                "negated_closing",
                "Art. 1º Primeira.\nArt. 2º Esta Lei não entra em vigor sem decreto.\n",
                9900,
            ),
            (
                "annex_heading_or_mention",
                "Art. 1º Conforme Anexo Único.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "ellipsis_omissis",
                "Art. 1º Primeira...\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "word_omissis",
                "Art. 1º Texto omissis.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "word_ilegivel",
                "Art. 1º Texto ilegível.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "amending_redacao",
                "Art. 1º Passa a vigorar com a seguinte redação:\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "page_continuation",
                "Art. 1º Primeira.\nSegue / Fls. 02\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "consolidated_repeal",
                "(Revogada pela Lei nº 99/2021)\nArt. 1º Primeira.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "article_after_signature",
                "Art. 1º Aprova estatuto.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\nGabinete do Prefeito, em 10 de maio de 2020.\nArt. 1º Do Estatuto.\n",
                9900,
            ),
            (
                "double_enacting_formula",
                "Sanciono a seguinte Lei:\nArt. 1º A.\nSanciono a seguinte Lei:\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "out_of_order_articles",
                "Art. 1º A.\nArt. 3º C.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "duplicate_articles",
                "Art. 1º A.\nArt. 2º B.\nArt. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                9900,
            ),
            (
                "embedded_bullet_heading",
                "Art. 1º Primeira regra.\nArt. 2º Segunda regra. • Art. 2º-A Regra especial.\nArt. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                201,
            ),
            (
                "wrapped_enacting_on_signature",
                clean_target + "Gabinete do Prefeito. Sanciono a seguinte\nLei:\n",
                9900,
            ),
            ("zero_expected_article", clean_target, 0),
        ):
            with self.subTest(strict_target_reject=label):
                self.assertFalse(
                    verify_remissao_artigo_inexistente_alvo_strict(
                        bad_text, art_code, _expected_lf(bad_text)
                    )
                )

        # 2. End-to-end verified promotion: out-of-bounds, missing suffix, paragraph-qualified, chunked long target
        long_line = (
            "Disposição normativa extensa sobre organização administrativa municipal e controle interno "
            "das secretarias para ultrapassar o limite de 192 bytes UTF-8 em uma única linha física sem quebra."
        )
        self.assertGreater(len(long_line.encode("utf-8")), 192)
        chunked_target = (
            "A Câmara Municipal aprovou e eu, Prefeito Municipal, sanciono a seguinte LEI:\n"
            f"Art. 1º {long_line}\n"
            "Art. 2º Segunda disposição complementar com redação integral preservada.\n"
            "Art. 3º Esta Lei entra em\n"
            "vigor na data de sua publicação.\n"
            "Art. 4º Revogam-se as disposições em contrário.\n"
            "Gabinete do Prefeito, em 10 de maio de 2020.\n"
        )
        m_tgt = _make_meta(
            8501, "LC", "501", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_chunk_tgt = _make_meta(
            8502, "LO", "502", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_src = _make_meta(
            8503, "LO", "503", "2024-06-15", data_publicacao="2024-06-16"
        )
        src_text = (
            "Art. 1º Aplica-se o art. 99 da Lei Complementar nº 501/2020.\n"
            "Art. 2º Observa-se o art. 2º-A da Lei Complementar nº 501/2020.\n"
            "Art. 3º Incide o § 1º do art. 99 da Lei nº 502/2020.\n"
        )
        achados, _ = _run_fixture(
            [
                (m_tgt, clean_target),
                (m_chunk_tgt, chunked_target),
                (m_src, src_text),
            ]
        )
        hits = [a for a in achados if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(hits), 3)
        self.assertTrue(all(h.extracao == "verificada_no_kernel" for h in hits))
        self.assertTrue(all(h.extracao_motivo == "" for h in hits))

        chunk_hit = next(h for h in hits if h.norma_alvo == "LO 502/2020")
        ev_full = next(
            e for e in chunk_hit.evidencias if e.papel == "texto_completo_alvo"
        )
        self.assertEqual(ev_full.inicio, 0)
        self.assertEqual(ev_full.fim, len(chunked_target))
        self.assertEqual(ev_full.linha_inicio, 1)
        self.assertEqual(ev_full.trecho_exato, chunked_target)
        self.assertEqual(ev_full.sha256, parse_norma_text(chunked_target).source_sha256)

        rendered, count = _render_module("RemInexVerified", [asdict(h) for h in hits])
        self.assertEqual(count, 3)
        self.assertIn("BrLaw.Evidencia.RemissaoArtigoInexistenteConfere", rendered)
        self.assertIn("remissaoArtigoInexistenteConfere_of_partes", rendered)
        self.assertIn("BrLaw.Evidencia.escanearParteNormaAlvo_sem_quebra ", rendered)
        self.assertNotIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", rendered)
        for lineno, thm_name, proof_body in _extract_theorems(rendered):
            self.assertTrue(
                _is_valid_achados_proof(proof_body),
                f"Invalid proof shape for {thm_name} at line {lineno}: {proof_body!r}",
            )

        # 3. Decoder parity guardrails: dual qualifiers, § 0, and repeated ordinal `nºº`
        self.assertIsNone(
            decode_citation_strict(
                "§ 0 do art. 99, § 2º, da Lei Complementar nº 511/2020"
            )
        )
        self.assertIsNone(
            decode_citation_strict("art. 99 da Lei Complementar nºº 511/2020")
        )
        self.assertIsNone(
            decode_citation_strict("art. 99 da Lei Complementar nº 0001.234/2020")
        )
        m_mal_dot_tgt = _make_meta(
            8515, "LO", "1234", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_mal_dot_src = _make_meta(
            8516, "LO", "1235", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_mal_dot, _ = _run_fixture(
            [
                (m_mal_dot_tgt, clean_target),
                (
                    m_mal_dot_src,
                    "Art. 1º Aplica-se o art. 99 da Lei nº 0001.234/2020.\n",
                ),
            ]
        )
        for h in [
            a for a in ach_mal_dot if a.categoria == "remissao_artigo_inexistente"
        ]:
            self.assertEqual(h.extracao, "nao_verificada")

        m_add_src = _make_meta(
            8517, "LO", "1236", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_add, _ = _run_fixture(
            [
                (m_tgt, clean_target),
                (
                    m_add_src,
                    "Art. 1º Fica acrescentado o art. 2º-A da Lei Complementar nº 501/2020.\n",
                ),
            ]
        )
        add_hits = [a for a in ach_add if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(add_hits), 1)
        self.assertEqual(add_hits[0].extracao, "nao_verificada")
        self.assertEqual(add_hits[0].extracao_motivo, "clausula_alteracao_ou_acrescimo")

        m_acresce_src = _make_meta(
            8518, "LO", "1237", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_acresce, _ = _run_fixture(
            [
                (m_tgt, clean_target),
                (
                    m_acresce_src,
                    "Art. 1º Acresce-se o art. 2º-A da Lei Complementar nº 501/2020.\n",
                ),
            ]
        )
        acresce_hits = [
            a for a in ach_acresce if a.categoria == "remissao_artigo_inexistente"
        ]
        self.assertEqual(len(acresce_hits), 1)
        self.assertEqual(acresce_hits[0].extracao, "nao_verificada")
        self.assertEqual(
            acresce_hits[0].extracao_motivo, "clausula_alteracao_ou_acrescimo"
        )

        m_trunc_yr_src = _make_meta(
            8519, "LO", "1238", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_trunc_yr, _ = _run_fixture(
            [
                (m_tgt, clean_target),
                (
                    m_trunc_yr_src,
                    "Art. 1º Aplica-se o art. 99 da Lei Complementar nº 501/20201.\n",
                ),
            ]
        )
        trunc_yr_hits = [
            a for a in ach_trunc_yr if a.categoria == "remissao_artigo_inexistente"
        ]
        for h in trunc_yr_hits:
            self.assertEqual(h.extracao, "nao_verificada")
            self.assertEqual(h.extracao_motivo, "citacao_sem_fronteira_de_token")

        m_dl_src = _make_meta(
            8520, "DL", "1239", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_dl, _ = _run_fixture(
            [
                (m_tgt, clean_target),
                (
                    m_dl_src,
                    "Art. 1º Aplica-se o art. 99 da Lei Complementar nº 501/2020.\n",
                ),
            ]
        )
        dl_hits = [a for a in ach_dl if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(dl_hits), 1)
        self.assertEqual(dl_hits[0].extracao, "verificada_no_kernel")
        dl_code, dl_count = _render_module("RemInexDlOrigin", [asdict(dl_hits[0])])
        self.assertEqual(dl_count, 1)
        self.assertIn("BrLaw.Evidencia.RemissaoArtigoInexistenteConfere", dl_code)
        m_dual = _make_meta(
            8504, "LO", "504", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_dual, _ = _run_fixture(
            [
                (m_tgt, clean_target),
                (
                    m_dual,
                    "Art. 1º Aplica-se o § 1º do art. 99, § 2º, da Lei Complementar nº 501/2020.\n",
                ),
            ]
        )
        dual_hits = [
            a for a in ach_dual if a.categoria == "remissao_artigo_inexistente"
        ]
        for h in dual_hits:
            self.assertEqual(h.extracao, "nao_verificada")

        # 3b. Promotion guardrails: non-unique catalog key, art_revoked, OCR noise, and formatted catalog number "4.351"
        m_dup1 = _make_meta(
            8505, "LO", "601", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_dup2 = _make_meta(
            8506, "LO", "601", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_dup_src = _make_meta(
            8507, "LO", "602", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_dup, _ = _run_fixture(
            [
                (m_dup1, clean_target),
                (m_dup2, clean_target),
                (m_dup_src, "Art. 1º Aplica-se o art. 99 da Lei nº 601/2020.\n"),
            ]
        )
        dup_hits = [a for a in ach_dup if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(dup_hits), 1)
        self.assertEqual(dup_hits[0].extracao, "nao_verificada")
        self.assertEqual(dup_hits[0].extracao_motivo, "chave_catalogo_ambigua")

        m_rev_tgt = _make_meta(
            8508, "LO", "603", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_rev_by = _make_meta(
            8509, "LO", "604", "2021-05-10", data_publicacao="2021-05-11"
        )
        m_rev_src = _make_meta(
            8510, "LO", "605", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_rev, _ = _run_fixture(
            [
                (m_rev_tgt, clean_target),
                (
                    m_rev_by,
                    "Art. 1º Fica revogado o art. 99 da Lei nº 603/2020.\n"
                    "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n",
                ),
                (m_rev_src, "Art. 1º Aplica-se o art. 99 da Lei nº 603/2020.\n"),
            ]
        )
        rev_hits = [a for a in ach_rev if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(rev_hits), 1)
        self.assertEqual(rev_hits[0].extracao, "nao_verificada")
        self.assertEqual(
            rev_hits[0].extracao_motivo, "artigo_consta_revogado_por_outra_norma"
        )

        m_ocr_tgt = _make_meta(
            8511, "LO", "606", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_ocr_src = _make_meta(
            8512, "LO", "607", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_ocr, _ = _run_fixture(
            [
                (
                    m_ocr_tgt,
                    "Art. 1º Primeira regra.\n"
                    "Art. 2º Segunda regra.\n"
                    "Ar¢. 4º Regra corrompida.\n"
                    "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n",
                ),
                (m_ocr_src, "Art. 1º Aplica-se o art. 4º da Lei nº 606/2020.\n"),
            ]
        )
        ocr_hits = [a for a in ach_ocr if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(ocr_hits), 1)
        self.assertEqual(ocr_hits[0].extracao, "nao_verificada")
        self.assertEqual(ocr_hits[0].extracao_motivo, "ruido_ocr_no_texto_alvo")

        m_dot_tgt = _make_meta(
            8513, "LO", "4.351", "2020-05-10", data_publicacao="2020-05-11"
        )
        m_dot_src = _make_meta(
            8514, "LO", "4.352", "2024-06-15", data_publicacao="2024-06-16"
        )
        ach_dot, _ = _run_fixture(
            [
                (m_dot_tgt, clean_target),
                (
                    m_dot_src,
                    "Art. 1º Aplica-se o art. 99 da Lei nº 4.351, de 10 de maio de 2020.\n",
                ),
            ]
        )
        dot_hits = [a for a in ach_dot if a.categoria == "remissao_artigo_inexistente"]
        self.assertEqual(len(dot_hits), 1)
        self.assertEqual(dot_hits[0].extracao, "verificada_no_kernel")
        dot_code, dot_count = _render_module("RemInexDotNum", [asdict(dot_hits[0])])
        self.assertEqual(dot_count, 1)
        self.assertIn("BrLaw.Evidencia.RemissaoArtigoInexistenteConfere", dot_code)

        # 4. Python gen_lean validation rejects one-field mutations of verified claims
        base_dict = asdict(hits[0])

        forged_day = json.loads(json.dumps(asdict(dot_hits[0])))
        forged_day["evidencias"][0]["trecho_exato"] = (
            "art. 99 da Lei nº 4.351, de 11 de maio de 2020"
        )
        forged_day["evidencias"][0]["fim"] = forged_day["evidencias"][0][
            "inicio"
        ] + len(forged_day["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("RemInexBadWrittenDay", [forged_day])

        for label, field, bad_val in (
            ("bad_item_artigo", "artigo", 8800),
            (
                "bad_item_urn_origem",
                "urn_origem",
                "urn:lex:br;pr;mcr:municipal:lei:2024-06-15;9999",
            ),
            (
                "bad_item_urn_alvo",
                "urn_alvo",
                "urn:lex:br;pr;mcr:municipal:lei.complementar:2020-05-10;9999",
            ),
        ):
            mut = json.loads(json.dumps(base_dict))
            mut[field] = bad_val
            with self.subTest(handler_reject=label):
                with self.assertRaises(ValueError):
                    _render_module(f"RemInex_{label}", [mut])

        forged_ptr = json.loads(json.dumps(base_dict))
        ev_ptr = next(
            e for e in forged_ptr["evidencias"] if e["papel"] == "cat_origem_numero"
        )
        ev_ptr["ponteiro_json"] = "/ano"
        with self.assertRaises(ValueError):
            _render_module("RemInexBadCatPtr", [forged_ptr])

        forged_dup_key = json.loads(json.dumps(base_dict))
        ev_dup = next(
            e for e in forged_dup_key["evidencias"] if e["papel"] == "cat_alvo_numero"
        )
        ev_dup["trecho_exato"] = '"numero":"501","numero":"501"'
        with self.assertRaises(ValueError):
            _render_module("RemInexDupJsonKey", [forged_dup_key])

        forged_inc_float = json.loads(json.dumps(base_dict))
        forged_inc_float["payload"]["remissao"]["inciso"] = 0.5
        with self.assertRaises(ValueError):
            _render_module("RemInexFloatInciso", [forged_inc_float])

        forged_trunc = json.loads(json.dumps(base_dict))
        ev_t = next(
            e for e in forged_trunc["evidencias"] if e["papel"] == "texto_completo_alvo"
        )
        ev_t["inicio"] = 1
        with self.assertRaises(ValueError):
            _render_module("RemInexBadInicio", [forged_trunc])

        forged_fim = json.loads(json.dumps(base_dict))
        ev_f = next(
            e for e in forged_fim["evidencias"] if e["papel"] == "texto_completo_alvo"
        )
        ev_f["fim"] = ev_f["fim"] - 1
        with self.assertRaises(ValueError):
            _render_module("RemInexBadFim", [forged_fim])

        forged_lfn = json.loads(json.dumps(base_dict))
        ev_lf = next(
            e for e in forged_lfn["evidencias"] if e["papel"] == "texto_completo_alvo"
        )
        ev_lf["linha_fim"] = ev_lf["linha_fim"] + 1
        with self.assertRaises(ValueError):
            _render_module("RemInexBadLinhaFim", [forged_lfn])

        forged_existing = json.loads(json.dumps(base_dict))
        forged_existing["artigo"] = 200
        forged_existing["evidencias"][0]["trecho_exato"] = (
            "art. 2º da Lei Complementar nº 501/2020"
        )
        forged_existing["evidencias"][0]["fim"] = forged_existing["evidencias"][0][
            "inicio"
        ] + len(forged_existing["evidencias"][0]["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("RemInexExisting", [forged_existing])

        forged_sha = json.loads(json.dumps(base_dict))
        ev_s = next(
            e for e in forged_sha["evidencias"] if e["papel"] == "texto_completo_alvo"
        )
        ev_s["sha256"] = "0" * 64
        with self.assertRaises(ValueError):
            _render_module("RemInexBadSha", [forged_sha])

        # Fallback nao_verificada rendering still uses RegraSobreDadosExtraidos + avaliar
        fb_item = json.loads(json.dumps(base_dict))
        fb_item["extracao"] = "nao_verificada"
        fb_code, fb_count = _render_module("RemInexFallback", [fb_item])
        self.assertEqual(fb_count, 1)
        self.assertIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", fb_code)
        self.assertIn("BrLaw.avaliar", fb_code)
        self.assertIn(".artigoInexistente", fb_code)

    def test_wave2_repeal_clauses_strict_decoding_and_fail_closed_controls(
        self,
    ) -> None:
        # 1. Direct decoder positive controls (after operative heading stripping)
        ev_dated = decode_repeal_clause_norms_strict(
            "Esta Lei entra em vigor a partir de 1° de Outubro de 2011, "
            "revogadas as disposições em contrário, em especial a Lei n° 3.159/98, "
            "Lei n° 1.066/74 e alterações posteriores."
        )
        self.assertIsNotNone(ev_dated)
        assert ev_dated is not None
        self.assertEqual(
            [(e["numero"], e["ano"]) for e in ev_dated], [(3159, 1998), (1066, 1974)]
        )

        ev_pub = decode_repeal_clause_norms_strict(
            "Esta Lei entra em vigor na data de sua publicação, "
            "revogadas as disposições em contrário, em especial a Lei nº 3.183, "
            "de 18 de dezembro de 1998."
        )
        self.assertIsNotNone(ev_pub)
        assert ev_pub is not None
        self.assertEqual(len(ev_pub), 1)
        self.assertEqual(
            (ev_pub[0]["numero"], ev_pub[0]["ano"], ev_pub[0]["data_escrita"]),
            (3183, 1998, 19981218),
        )

        ev_pair_tail = decode_repeal_clause_norms_strict(
            "Esta Lei entrará em vigor na data de sua publicação, "
            "revogando-se a Lei Municipal nº 1.443, de 24 de maio de 1983, "
            "e a Lei Municipal nº 4.219, de 06 de maio de 2010, e demais disposições em contrário."
        )
        self.assertIsNotNone(ev_pair_tail)
        assert ev_pair_tail is not None
        self.assertEqual(
            [(e["numero"], e["data_escrita"]) for e in ev_pair_tail],
            [(1443, 19830524), (4219, 20100506)],
        )

        ev_ementa = decode_repeal_clause_norms_strict(
            "Fica revogada na íntegra a Lei Municipal nº 2.070, de 19 de setembro de 1989, "
            "que institui o Código de Posturas do Município, "
            "com as alterações introduzidas a partir da Lei Municipal nº 2.382/1991."
        )
        self.assertIsNotNone(ev_ementa)
        assert ev_ementa is not None
        self.assertEqual(len(ev_ementa), 1)
        self.assertEqual(ev_ementa[0]["numero"], 2070)
        self.assertEqual(ev_ementa[0]["ano"], 1989)
        self.assertEqual(ev_ementa[0]["data_escrita"], 19890919)
        self.assertEqual(
            ev_ementa[0]["ementa_citada"],
            [
                ("word", "institui"),
                ("word", "o"),
                ("word", "codigo"),
                ("word", "de"),
                ("word", "posturas"),
                ("word", "do"),
                ("word", "municipio"),
            ],
        )

        # Heading stripping produces candidate spans starting at 'Esta Lei...' without clipping 'Art. 36 - Esta'
        parsed_headings = parse_norma_text(
            "Art. 6° ? Esta Lei entra em vigor a partir de 1° de Outubro de 2011, "
            "revogadas as disposições em contrário, em especial a Lei n° 3.159/98.\n"
            "Art. 36 - Esta Lei entra em vigor na data de sua publicação, "
            "revogadas as disposições em contrário, em especial a Lei nº 3.183/1998.\n"
        )
        self.assertEqual(len(parsed_headings.revogacoes), 2)
        for rev in parsed_headings.revogacoes:
            self.assertTrue(rev.candidato_inicio_provado)
            self.assertIsNotNone(rev.candidato_span)
            assert rev.candidato_span is not None
            self.assertTrue(rev.candidato_span.trecho_exato.startswith("Esta Lei"))

        # 2. Direct decoder adversarial negative controls
        bad_clauses = [
            # art. 0 must not collide with whole-norm sentinel
            "Fica revogado o art. 0 da Lei nº 10/2010.",
            # Invalid calendar commencement date
            "Esta Lei entra em vigor a partir de 31 de fevereiro de 2011, revogada a Lei nº 10/2010.",
            # Conditional commencement
            "Esta Lei entra em vigor após regulamentação, revogada a Lei nº 10/2010.",
            # Dangling list separators
            "Ficam revogadas a Lei nº 10/2010, .",
            "Ficam revogadas a Lei nº 10/2010 e .",
            # Mixed article/whole-norm list
            "Ficam revogados o art. 2º da Lei nº 10/2010 e a Lei nº 20/2011.",
            # Unknown qualifier tail
            "Fica revogada a Lei nº 10/2010 no que couber.",
            # Unrecognized text after appositive ementa
            "Fica revogada a Lei nº 10, que institui algo, salvo exceções.",
        ]
        for clause in bad_clauses:
            with self.subTest(bad_clause=clause):
                self.assertIsNone(decode_repeal_clause_norms_strict(clause))

        # Duplicate target in same clause with conflicting dates fails repeal_events_match_meta
        ev_conflict = decode_repeal_clause_norms_strict(
            "Ficam revogadas a Lei nº 10, de 10 de maio de 2010, e a Lei nº 10, de 15 de maio de 2010."
        )
        self.assertIsNotNone(ev_conflict)
        assert ev_conflict is not None
        alvo_10 = _make_meta(8010, "LO", "10", "2010-05-10")
        self.assertFalse(repeal_events_match_meta(ev_conflict, alvo_10)[0])

        # 3. End-to-end positive fixtures (remissao_norma_revogada + revogacao_duplicada)
        t_dated = _make_meta(8101, "LO", "3159", "1998-06-16")
        t_ementa = _make_meta(
            8103,
            "LO",
            "2070",
            "1989-09-19",
            ementa="Institui o Código de Posturas do Município.",
        )
        t_attr = _make_meta(8104, "LO", "2382", "1991-02-01")
        caller = _make_meta(8110, "LO", "4000", "2008-03-01")
        rev_dated = _make_meta(8120, "LO", "4352", "2011-08-29")
        rev_ementa = _make_meta(8121, "LO", "5353", "2022-05-25")
        rev_dup_2 = _make_meta(8122, "LO", "4500", "2013-01-10")

        ach, _ = _run_fixture(
            [
                (t_dated, "Art. 1º Regra 3159.\n"),
                (t_ementa, "Art. 1º Código de Posturas.\n"),
                (t_attr, "Art. 1º Alteração.\n"),
                (
                    caller,
                    "Art. 1º Aplica-se a Lei nº 3.159/1998, "
                    "a Lei nº 2.070/1989 e a Lei nº 2.382/1991.\n",
                ),
                (
                    rev_dated,
                    "Art. 6° ? Esta Lei entra em vigor a partir de 1° de Outubro de 2011, "
                    "revogadas as disposições em contrário, em especial a Lei n° 3.159/98, "
                    "Lei n° 1.066/74 e alterações posteriores.\n",
                ),
                (
                    rev_ementa,
                    'Art. 1º São chamados "containers" e "stands" os equipamentos.\n'
                    "Art. 21. Fica revogada na íntegra a Lei Municipal nº 2.070, de 19 de setembro de 1989, "
                    "que institui o Código de Posturas do Município, "
                    "com as alterações introduzidas a partir da Lei Municipal nº 2.382/1991.\n",
                ),
                (
                    rev_dup_2,
                    "Art. 36 - Esta Lei entra em vigor na data de sua publicação, "
                    "revogadas as disposições em contrário, em especial a Lei nº 3.159/98.\n",
                ),
            ]
        )
        rem_by_target = {
            a.urn_alvo: a for a in ach if a.categoria == "remissao_norma_revogada"
        }
        self.assertIn(t_dated.urn, rem_by_target)
        self.assertIn(t_ementa.urn, rem_by_target)
        # Attribution target (LO 2382/1991) must NOT be treated as repealed
        self.assertNotIn(t_attr.urn, rem_by_target)

        self.assertEqual(rem_by_target[t_dated.urn].extracao, "verificada_no_kernel")
        self.assertEqual(rem_by_target[t_ementa.urn].extracao, "verificada_no_kernel")
        self.assertTrue(
            any(
                e.papel == "cat_alvo_ementa"
                for e in rem_by_target[t_ementa.urn].evidencias
            )
        )
        self.assertFalse(
            any(
                e.papel == "cat_alvo_ementa"
                for e in rem_by_target[t_dated.urn].evidencias
            )
        )

        dups = [a for a in ach if a.categoria == "revogacao_duplicada"]
        self.assertEqual(len(dups), 1)
        self.assertEqual(dups[0].extracao, "verificada_no_kernel")

        # 4. Ementa mismatch / partial ementa / inline ASCII quote counterexamples fail closed
        t_em_bad = _make_meta(
            8201,
            "LO",
            "2071",
            "1989-09-19",
            ementa="Institui o Código Tributário do Município.",
        )
        rev_em_bad = _make_meta(8202, "LO", "5354", "2022-05-25")
        caller_bad = _make_meta(8203, "LO", "4001", "2008-03-01")
        ach_em_bad, _ = _run_fixture(
            [
                (t_em_bad, "Art. 1º Código Tributário.\n"),
                (caller_bad, "Art. 1º Nos termos da Lei nº 2.071/1989.\n"),
                (
                    rev_em_bad,
                    "Art. 21. Fica revogada na íntegra a Lei Municipal nº 2.071, de 19 de setembro de 1989, "
                    "que institui o Código de Posturas do Município.\n",
                ),
            ]
        )
        rem_em_bad = [a for a in ach_em_bad if a.categoria == "remissao_norma_revogada"]
        self.assertEqual(len(rem_em_bad), 1)
        self.assertEqual(rem_em_bad[0].extracao, "nao_verificada")
        self.assertEqual(
            rem_em_bad[0].extracao_motivo, "clausula_revogacao_nao_decodificavel"
        )
        self.assertFalse(
            any(e.papel == "cat_alvo_ementa" for e in rem_em_bad[0].evidencias)
        )

        # Inline quote counterexamples (single-letter P", two-letter AB", inch mark 12", unclosed ")
        quote_counterexamples = [
            ('Art. 1º Texto "P" aberto "Art. 2º Revoga.\n', "short_1_letter"),
            ('Art. 1º Texto "AB" aberto "Art. 2º Revoga.\n', "short_2_letter"),
            ('Art. 1º Tubo de 12" instalado.\n', "inch_mark"),
            ('Art. 1º Transcrição: "Texto aberto sem fechar.\n', "unclosed_dquote"),
        ]
        for idx, (prefix, label) in enumerate(quote_counterexamples):
            with self.subTest(quote_counterexample=label):
                t_q = _make_meta(8300 + idx * 10, "LO", str(1500 + idx), "1995-01-01")
                c_q = _make_meta(8301 + idx * 10, "LO", str(2500 + idx), "2000-01-01")
                r_q = _make_meta(8302 + idx * 10, "LO", str(3500 + idx), "2010-01-01")
                ach_q, _ = _run_fixture(
                    [
                        (t_q, "Art. 1º Alvo.\n"),
                        (c_q, f"Art. 1º Conforme a Lei nº {1500 + idx}/1995.\n"),
                        (
                            r_q,
                            f"{prefix}Art. 5º Fica revogada a Lei nº {1500 + idx}/1995.\n",
                        ),
                    ]
                )
                rem_q = [a for a in ach_q if a.categoria == "remissao_norma_revogada"]
                self.assertTrue(
                    len(rem_q) == 0 or rem_q[0].extracao == "nao_verificada",
                    f"{label} unexpectedly verified",
                )

        # 5. Python gen_lean validation rejects missing, tampered, duplicate-key, or cross-record cat_alvo_ementa
        em_dict = asdict(rem_by_target[t_ementa.urn])
        missing_em = json.loads(json.dumps(em_dict))
        missing_em["evidencias"] = [
            e for e in missing_em["evidencias"] if e["papel"] != "cat_alvo_ementa"
        ]
        with self.assertRaises(ValueError):
            _render_module("Wave2MissingEmenta", [missing_em])

        tampered_em = json.loads(json.dumps(em_dict))
        for ev in tampered_em["evidencias"]:
            if ev["papel"] == "cat_alvo_ementa":
                ev["trecho_exato"] = '"ementa":"Outra ementa qualquer."'
                ev["fim"] = ev["inicio"] + len(ev["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("Wave2TamperedEmenta", [tampered_em])

        dup_key_em = json.loads(json.dumps(em_dict))
        for ev in dup_key_em["evidencias"]:
            if ev["papel"] == "cat_alvo_ementa":
                ev["trecho_exato"] = (
                    '"ementa":"Errada",'
                    '"ementa":"Institui o Código de Posturas do Município."'
                )
                ev["fim"] = ev["inicio"] + len(ev["trecho_exato"])
        with self.assertRaises(ValueError):
            _render_module("Wave2DupKeyEmenta", [dup_key_em])

        cross_rec_em = json.loads(json.dumps(em_dict))
        for ev in cross_rec_em["evidencias"]:
            if ev["papel"] == "cat_alvo_ementa":
                ev["source_id"] = int(ev["source_id"]) + 999
        with self.assertRaises(ValueError):
            _render_module("Wave2CrossRecEmenta", [cross_rec_em])

        # 6. Malformed punctuation (double/bare comma) and year 0000 fail closed
        for bad_malformed in (
            "Ficam revogadas a Lei nº 10/2010,, a Lei nº 20/2011.",
            "Ficam revogadas, a Lei nº 10/2010.",
            "Esta Lei entra em vigor em 1º de janeiro de 0000, revogada a Lei nº 10/2010.",
            "Fica revogada a Lei nº 10, de 1º de janeiro de 0000.",
        ):
            with self.subTest(malformed=bad_malformed):
                self.assertIsNone(decode_repeal_clause_norms_strict(bad_malformed))

        # 7. Post-signature historical transcription (without ANEXO header) cannot become a verified repeal
        t_sig = _make_meta(8401, "LO", "10", "2010-01-10")
        c_sig = _make_meta(8402, "LO", "15", "2011-01-10")
        r_sig = _make_meta(8403, "LO", "25", "2012-01-10")
        ach_sig, _ = _run_fixture(
            [
                (t_sig, "Art. 1º Norma alvo.\n"),
                (c_sig, "Art. 1º Nos termos da Lei nº 10/2010.\n"),
                (
                    r_sig,
                    "Art. 1º Disposição administrativa.\n"
                    "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
                    "Gabinete do Prefeito do Município, 10 de janeiro de 2012.\n"
                    "TRANSCRIÇÃO HISTÓRICA\n"
                    "Art. 5º Ficam revogadas a Lei nº 10/2010 e a Lei nº 20/2011.\n",
                ),
            ]
        )
        rem_sig = [a for a in ach_sig if a.categoria == "remissao_norma_revogada"]
        self.assertTrue(
            len(rem_sig) == 0 or all(a.extracao == "nao_verificada" for a in rem_sig)
        )

        # 8. art. 0 repeal must never enter revogada_norma in CorpusContext
        from scripts.analyzers.context import build_corpus_context

        t_zero = _make_meta(8501, "LO", "10", "2010-01-10")
        r_zero = _make_meta(8502, "LO", "30", "2012-01-10")
        txt_t_zero = "Art. 1º Norma alvo.\n"
        txt_r_zero = "Art. 1º Fica revogado o art. 0 da Lei nº 10/2010.\n"
        ctx_zero = build_corpus_context(
            [t_zero, r_zero],
            {
                t_zero.urn: parse_norma_text(txt_t_zero),
                r_zero.urn: parse_norma_text(txt_r_zero),
            },
            as_of_date=20250101,
        )
        self.assertNotIn(t_zero.urn, ctx_zero.revogada_norma)
        self.assertNotIn(t_zero.urn, ctx_zero.revogada_norma_eventos)


if __name__ == "__main__":
    unittest.main()
