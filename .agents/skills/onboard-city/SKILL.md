---
name: onboard-city
description: Onboard a Brazilian municipality in lean-brlaw. Use when adding a city, selecting or building its official legislation adapter, configuring config/cities.toml and assets, running fetch/OCR/analyze, wiring Lean and CI targets, or previewing and publishing dashboards.
---

# Onboard a City in lean-brlaw

Follow `AGENTS.md`: edit `scripts/` and run `task analyze CITY=<slug>` instead of hand-editing `BrLaw/Achados/*.lean`, `BrLaw/Achados.lean`, `resultados/<slug>/*`, or generated `docs/` outputs. Never put arrow glyphs on links in HTML, JS, CSS, or Markdown (`tests/test_invariants.py`).

## Source & coverage

1. Verify official identity before activating: municipality name, 2-letter UF, 7-digit IBGE code, canonical public portal, available act classes, and actual date range.
2. Pick a free lowercase slug matching `[a-z][a-z0-9]*(?:-[a-z0-9]+)*` in `scripts/city_config.py`. Avoid the reserved `hub` slug and any collision on `lean_module_prefix_for_slug(slug)` (plus `<Prefix>Faixas` and `<Prefix>Root`). Do not change `registry.default_city`.
3. A `planned` entry cannot run the audit pipeline and does not appear on the public hub. An `active` city may have a partial corpus (precedents: `mis`, `foz`) if you state missing years, act classes, or PDFs explicitly in Portuguese `historical_notes` and public copy. Never model uncollected acts as absent or publish placeholder evidence.
4. Select an existing adapter from `scripts/sources/` and `scripts/run_mcr.py`:
   - `sapl` (default): inspect `/api/norma/tiponormajuridica/?format=json&page_size=100` and `/api/norma/normajuridica/?format=json&tipo=<id>&page_size=100`. Follow pagination, compare totals, and sample metadata plus detail/PDF URLs across act types and years. Map instance-local `act_type_ids` (enacted classes including LO/LC and Lei Orgânica/amendments when present) and keep `default_act_type_id` inside `act_type_ids`. Use `tipo_sigla_aliases` for raw sigla remaps or `tipo_id_sigla_aliases` for single-ID canonicalization (precedents: `sth`, `foz`). Preserve stable source IDs, normalized LexML URNs, and official source URLs.
   - `prefeitura_html`: use for compatible official municipal HTML/PDF listings (precedent: `nsr`), configuring sections and selectors per `scripts/sources/prefeitura_html.py` with stable canonical-URL IDs.
   - `prefeitura_sapl`: use only for portals matching the Mercedes merge contract (`scripts/sources/mercedes_prefeitura.py`), where the Prefeitura portal supplies LO/LC plus ementário/date evidence and SAPL fills remaining classes.
   - New portal shape: implement and test a dedicated adapter in `scripts/sources/`, validation in `scripts/city_config.py`, and dispatch in `scripts/run_mcr.py` before activating the city. Emit `NormaMeta` with stable IDs, canonical URNs, and official text/PDF URLs.

## Registry & assets

1. Add `[cities.<slug>]` to `config/cities.toml` modeled on the closest existing entry (`mcr`/`foz`/`mis`/`sth` for `sapl`, `mer` for `prefeitura_sapl`, `nsr` for `prefeitura_html`).
2. Populate required fields validated by `scripts/city_config.py`: `status = "active"`, `name`, `uf`, `ibge`, `source_label`, `source_url`, `adapter`, `act_type_ids`, `default_act_type_id`, `hostname = "<slug>.lean.caarlos0.dev"`, Portuguese `site_title`, `site_description`, `unidentified_period_label`, `quality_exempt_mixed_case`, `quality_place_anchors` (lowercase ASCII words), `date_overrides`, `historical_notes`, `legislaturas`, `prefeitos`, `prefeito_sources`, `[cities.<slug>.legislature_source]`, and `[cities.<slug>.mayor_source]` (each source table needs `name`, `url`, `captured_at`).
3. Verify `organic_law_source_id` and `organic_law_amendment_ids` (use `[]` when unavailable) against catalog IDs and official texts. Do not repeat IDs or put `organic_law_source_id` inside `organic_law_amendment_ids`.
4. Validate historical periods (`scripts/legislaturas.py`):
   - `legislaturas`: positive unique `numero`, non-overlapping inclusive `YYYY-MM-DD` intervals.
   - `prefeitos`: sourced names, `data_inicio`, `data_fim`, `tipo`, and `fontes` keys present in `prefeito_sources`. Record actual interim terms, gaps, and uncertainty instead of inventing dates.
   - `date_overrides`: use only for documented discrepancies, with `source_id`, `norma`, `data_catalogo`, `data_efetiva`, `motivo`, and `url_norma`.
5. Optional quorum (`scripts/quorum.py`): set `quorum_config` to a JSON basename next to `config/cities.toml` (or pass `--quorum-config`), with authoritative total `membros` and `membros_por_norma` overrides verified from the Lei Orgânica, Câmara, or election records. `--fetch-votacoes` requires a SAPL adapter and quorum config; keep unknown data unknown. `--fetch-relacionadas` is a separate SAPL opt-in.
6. Add exactly one static flag at `scripts/site/hub/flags/<slug>.svg` or `scripts/site/hub/flags/<slug>.png` and record its provenance and license in `scripts/site/hub/flags/SOURCES.md`. `scripts/gen_hub.py` requires one unambiguous flag per active city.
7. Optionally add a 1200x630 social card at `scripts/assets/social-cards/<slug>.png` (`scripts/gen_site.py` falls back when omitted).

## Fetch & OCR

1. Local prerequisites (see `Taskfile.yaml`, `lean-toolchain`, `.node-version`): Go Task, `uv`/Python, `elan`/Lake, Node matching `.node-version`, `pdftotext` (Poppler) or `pypdf`, and Tesseract with Portuguese (`por`) for OCR (`--ocr-engine auto` can use Vision on macOS).
2. Optional smoke fetch: `task fetch CITY=<slug> -- --limit 10`. Because `--limit` writes a partial `data/<slug>/catalog.json` and partial outputs, always run an unrestricted `task fetch CITY=<slug>` before auditing, verifying, or publishing. Do not treat `--dry-run` on a fresh fetch as a no-write guarantee. Note that `Taskfile.yaml` defaults `TIPOS=all`, while direct `python -m scripts.run_mcr` defaults to `default_act_type_id` unless `--tipos all` is passed.
3. Audit extraction quality after the full fetch:
   - Compare `data/<slug>/catalog.json`, downloaded files in `data/<slug>/pdfs/`, and `resultados/<slug>/resumo.json` against portal listings.
   - Check `data/<slug>/txt/<source_id>.meta.json` (written by `scripts/extract_text.py`) for source/text SHA-256, page coverage, engine, and warnings.
   - Catch HTML error pages saved as PDFs, scans, partial page counts, placeholder texts, and corrupted embedded OCR. Valid SAPL `TextoArticulado` can supply text when PDFs are missing or unusable.
   - Spot-check dates, monetary values, citations, and article segmentation against official texts.
4. First-fetch OCR failures can be nonfatal; surface gaps instead of hiding them. Review candidate re-OCR fixes before writing:
   - Preview: `task reocr CITY=<slug> -- --dry-run --source-id <id>`
   - Apply: `task reocr CITY=<slug>` or `task reocr CITY=<slug> -- --source-id <id>`
   - Defaults: Tesseract PSM 4 (`--ocr-psm 4`) and 30 pages (`--ocr-max-pages 30`); raise `--ocr-max-pages` for long scans. Avoid `--allow-eng-fallback` for Portuguese statutes. Pass `--verified-field` only after confirming the original legal value. Re-OCR uses cached PDFs and does not promote Lean verification statuses.

## Lean & CI

1. Derive `<Prefix>` with `lean_module_prefix_for_slug("<slug>")` in `scripts/city_config.py` (for hyphenated slugs, each segment is capitalized and joined).
2. Add the city library target to `lakefile.toml` while preserving `moreLeanArgs = ["-M", "2048"]` and aggregate `BrLawAchados`:
   ```toml
   [[lean_lib]]
   name = "BrLawAchados<Prefix>"
   roots = ["BrLaw.Achados.<Prefix>Root"]
   weakLeanArgs = ["-j1"]
   ```
3. Add `BrLawAchados<Prefix>` to the explicit `lake --fail-fast build ... BrLawAchados` command in `.github/workflows/ci.yml` (there is no CI matrix).
4. Update active-city expectations in `tests/test_city_config.py`, `tests/test_deploy_sites.py`, `tests/test_multi_city_site_and_hub.py`, and adapter or social-card tests when applicable.
5. Run `task analyze CITY=<slug>` after the full fetch and any re-OCR. It reuses cached texts (`--skip-fetch --skip-download --no-ocr --verify-lean`), regenerates shards, `BrLaw/Achados/<Prefix>Root.lean`, `BrLaw/Achados.lean`, and `resultados/<slug>/*`, hashes generated file paths and bytes before and after `lake build BrLawAchados<Prefix>` under a publish lock, and promotes findings to `kernel_verified` only on a clean build with matching digests. A standalone `lake build` does not promote statuses, and kernel proofs do not certify OCR or source accuracy.
6. Run verification gates:
   - `task lint`
   - `task test` (or `uv run --locked python -m unittest discover -s tests -v`)
   - `uv run python -m unittest discover -s tests -p test_invariants.py -q`
   - `task test:lean:fixtures`
   - `lake --fail-fast build BrLawAchados<Prefix> BrLawAchados`
   - Full local check: `task check CITY=<slug>`
7. `tests/test_invariants.py` enforces parity between `resumo.json` and `achados.json`, `kernel_verified` status on every row, kernel proof forms and banned tokens, sorted city and umbrella imports, shard ownership and max 80 findings per shard, matching `lakefile.toml` and `.github/workflows/ci.yml` targets, no link arrows, and no git-tracked generated `docs/` site assets.
8. Inspect `git status` and `git diff`. Commit only intended registry, asset, test, CI, and generated outputs: `BrLaw/Achados.lean`, `BrLaw/Achados/<Prefix>*.lean`, and `resultados/<slug>/{achados.json,achados.csv,resumo.json,faixas_multa.json,relationships.json}` (plus `quorum.json` only when configured). Never stage gitignored `data/`, `build/sites/`, or generated `docs/` site files (`docs/` tracks only pipeline infographics).
9. `task screen:ai CITY=<slug>` is opt-in, isolated from Lean, sends text to a third party, and is not part of onboarding; run it only with separate authorization.

## Preview & authorized publish

1. Build local previews:
   - `task build:<slug>`
   - `task build:hub`
2. Inspect `build/sites/<slug>/index.html`, `build/sites/<slug>/laws.json`, and `build/sites/hub/index.html`. Verify the flag, coverage stats, city switcher, official source links, and verified findings. `task build:<slug>` can succeed without a catalog, so confirm a populated `laws.json` exists before deploying.
3. Deploy only with explicit authorization and authenticated Wrangler:
   - Confirm or create the Cloudflare Pages project `<slug>-law-lean` (`npx wrangler pages project create`, matching the account's production branch convention).
   - Attach custom domain `<slug>.lean.caarlos0.dev` in Pages Custom domains and confirm DNS.
   - Deploy the city: `task deploy:<slug>` (or `task deploy:city CITY=<slug>`, setting `CITY_CF_PROJECT` only if needed) and verify `https://<slug>.lean.caarlos0.dev/`.
   - Deploy the hub: `task deploy:hub` (default project `lean-caarlos0-dev`) and verify the hub card and link.
   - Use `task deploy:all` only for an intentional full rollout when every active city has fetched and analyzed data (`scripts/deploy_sites.py` preflights every `<slug>/laws.json` and `hub/index.html` before uploading).
   - Avoid legacy `task deploy` (targets `mcr-law-lean` from `docs/`). CI does not provision or deploy Pages projects.
