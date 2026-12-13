# AGENTS.md

Edit `scripts/` and run `task analyze CITY=<slug>` (default: `mcr`) instead of editing `BrLaw/Achados/*.lean`, `BrLaw/Achados.lean`, `resultados/<slug>/*`, or generated `docs/` site outputs (`docs/favicon.svg`, `docs/social-card.png`) by hand. For site assets, edit `scripts/site/favicon.svg`, `scripts/assets/social-cards/`, or `scripts/gen_site.py` and run `task site CITY=<slug>`.

Never put arrows (`→`, `↗`, `←`, etc.) on links in HTML, JS, or CSS (enforced by `tests/test_invariants.py`).
