---
name: onboard-city
description: Onboard a Brazilian municipality in lean-brlaw. Use when adding a city, choosing or building its legislation adapter, fetching and auditing texts, or provisioning and publishing its dashboard.
---

# Onboard a City in lean-brlaw

Schema, Lean/CI wiring, flag provenance (`SOURCES.md`), social card dimensions, and UI link rules are enforced by `scripts/city_config.py`, `scripts/legislaturas.py`, and `tests/test_invariants.py`. Run `task check CITY=<slug>` after changes.

## Source & historical integrity

- Verify municipality identity (name, UF, 7-digit IBGE, official portal, act classes, date range) against official public records before activating.
- Reuse an existing adapter (`sapl`, `prefeitura_html` like `nsr`, or `prefeitura_sapl` like `mer` only when the Prefeitura portal supplies LO/LC plus ementário/date evidence merged with SAPL). For a new portal shape, implement and test a dedicated adapter in `scripts/sources/` before activating.
- Partial corpora are allowed for active cities (precedents: `mis`, `foz`) only if missing years, act classes, or PDFs are disclosed in Portuguese `historical_notes` and public copy. Never model uncollected acts as absent or publish placeholder evidence.
- Record real interim mayor terms, gaps, and uncertainty in `prefeitos` and `date_overrides`; never invent dates.

## Fetch, OCR & verification footguns

- Smoke tests (`task fetch CITY=<slug> -- --limit 10`) write a partial `data/<slug>/catalog.json` and partial outputs; run an unrestricted `task fetch CITY=<slug>` before auditing or publishing. Do not treat `--dry-run` on a fresh fetch as a no-write guarantee.
- Inspect `data/<slug>/txt/*.meta.json`, downloaded PDFs, and spot-checked dates/values/articles for HTML error pages saved as PDFs, scans, truncated pages, and corrupted embedded OCR. Valid SAPL `TextoArticulado` can supply text when PDFs are unusable.
- Avoid `--allow-eng-fallback` for Portuguese statutes. Pass `--verified-field` only after confirming the original legal value.
- Only `task analyze CITY=<slug>` promotes findings to `kernel_verified` (standalone `lake build` and `task reocr` do not). Lean kernel proofs verify encoded propositions, not OCR or source fidelity.

## Authorization & Cloudflare Pages

- `task screen:ai CITY=<slug>` sends text to a third party and is not part of onboarding; run it only with separate authorization.
- Deploy only with explicit authorization and authenticated Wrangler (`npx wrangler`). CI does not provision or deploy Pages:
  - Create or verify Cloudflare Pages project `<slug>-law-lean` and attach custom domain `<slug>.lean.caarlos0.dev`.
  - Confirm `build/sites/<slug>/laws.json` is populated before publishing (`task build:<slug>` can succeed without a catalog).
  - Deploy with `task deploy:<slug>` and `task deploy:hub`; avoid legacy `task deploy` (targets `mcr-law-lean` from `docs/`). Use `task deploy:all` only for an intentional full rollout when every active city has analyzed data.
