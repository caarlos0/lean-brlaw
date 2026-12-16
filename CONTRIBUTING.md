# Contributing

Setup instructions, required tools, common tasks, and repository rules for `lean-brlaw`.

## Core development requirements

Install these tools to lint, test, and build the repository:

- **Git** and standard POSIX tools (`/bin/sh`, `find`): required by repository tests and `scripts/frontend-lint.sh`.
- **uv and Python `>=3.11`** (CI uses Python 3.12): `uv` manages the Python runtime and locked dependencies from `pyproject.toml` and `uv.lock` (`pypdf` and `ruff`). Tests use the standard library `unittest` module.
- **Go Task v3 (`task`)**: runs project tasks from `Taskfile.yaml`. Install [Go Task](https://taskfile.dev/), not Taskwarrior. No Go compiler is required.
- **elan, Lean 4, and Lake**: `elan` installs the Lean 4 and Lake toolchain pinned in `lean-toolchain`. The Lean code uses only the Lean standard library, with no Mathlib or external packages.
- **Node.js and npm/npx**: match the major version in `.node-version` (26). `task lint` and `task fmt` verify the Node major version and run `scripts/frontend-lint.sh`, which uses `npx` to invoke its pinned Prettier version. You do not need `npm install` or a global Prettier install, though the first run needs network access to fetch Prettier unless cached.

## Corpus ingestion and OCR requirements

Install these tools when fetching laws, extracting text from PDFs, or running OCR:

- **Network access**: `task fetch` queries municipal SAPL and Prefeitura endpoints using the Python standard library with no API key.
- **Poppler (`pdfinfo`, `pdftotext`, `pdftoppm`)**:
  - `pdfinfo` and `pdftotext` handle page counts and embedded-text extraction (falling back to `pypdf` when absent).
  - `pdftoppm` renders PDF pages to PNG images for Tesseract OCR.
- **Tesseract and Portuguese language data (`por`)**: handles scanned PDFs on Linux and serves as the macOS fallback.
  - Install Portuguese (`por`) traineddata.
  - Install English (`eng`) traineddata when using `--allow-eng-fallback`.
  - Use `--ocr-engine` (`auto`, `vision`, or `tesseract`) to choose the OCR backend.
- **Apple Vision on macOS (optional)**: in `auto` mode on macOS, OCR tries Apple Vision (`scripts/vision_ocr.swift`) before falling back to Tesseract. This requires `swiftc` and the Apple SDK from Xcode Command Line Tools or full Xcode.

## Optional integrations

- **Cloudflare Pages (`npx wrangler`)**: needed for `task deploy`, `task deploy:<slug>`, `task deploy:city`, `task deploy:hub`, and `task deploy:all`. Authenticate with `npx wrangler login` and build active city catalogs and bundles first (`build/sites/<slug>/laws.json` and `build/sites/hub/index.html`). Override project names with `CITY_CF_PROJECT`, `HUB_CF_PROJECT` (default `lean-caarlos0-dev`), or legacy `CF_PROJECT`.
- **TypeSafe System One (`TYPESAFE_AI_API_KEY`)**: needed for live runs of `task screen:ai` (`scripts/screen_ai_drafting.py`), which runs opt-in heuristic AI-drafting triage on cached enacted texts (`data/<slug>/txt/`) and writes `heuristic_unverified` scores outside Lean. Run with `--dry-run` to estimate cost without credentials or network calls.

Never commit Cloudflare or TypeSafe credentials or local tokens.

## Installation

### macOS (Homebrew)

```sh
brew install git uv go-task elan-init node@26
elan-init -y
```

Open a new shell or add `$HOME/.elan/bin` to `PATH`. Ensure the Node major version from `.node-version` is first on `PATH` (for example via Homebrew's `node@26` keg path, the official Node.js installer, or your version manager).

For PDF extraction and OCR:

```sh
brew install poppler tesseract tesseract-lang
```

For the optional Apple Vision OCR backend:

```sh
xcode-select --install
```

### Debian and Ubuntu

Install base packages:

```sh
sudo apt update && sudo apt install -y git curl ca-certificates
```

Install Go Task v3 from its official apt repository (do not install an unrelated `task` package):

```sh
curl -1sLf https://dl.cloudsmith.io/public/task/task/setup.deb.sh | sudo -E bash
sudo apt install -y task
```

Install `uv` and `elan`:

```sh
curl -LsSf https://astral.sh/uv/install.sh | sh
curl -fsSL https://elan.lean-lang.org/elan-init.sh | sh
```

Add `$HOME/.elan/bin` to `PATH` (or source `$HOME/.elan/env`).

Install Node matching `.node-version` (26.x) from the [official Node.js downloads](https://nodejs.org/en/download) or a Node version manager. Stock distro `nodejs` packages often ship a different major version.

For PDF extraction and OCR:

```sh
sudo apt install -y poppler-utils tesseract-ocr tesseract-ocr-por
```

Install English traineddata when using `--allow-eng-fallback`:

```sh
sudo apt install -y tesseract-ocr-eng
```

### Repository environment setup

From the repository root, install Python 3.12 and sync the locked environment:

```sh
uv python install 3.12
uv sync --locked --python 3.12
```

## Verify your installation

Run these checks from the repository root:

```sh
git --version
uv --version
uv run python --version
uv run --locked ruff --version
task --version
node --version        # major must match .node-version
npm --version
npx --version
elan --version
lean --version        # matches lean-toolchain
lake --version
```

If you installed PDF/OCR tools:

```sh
pdfinfo -v
pdftotext -v
pdftoppm -v
tesseract --version
tesseract --list-langs  # must list "por" (and "eng" if using --allow-eng-fallback)
```

On macOS with Xcode Command Line Tools:

```sh
swiftc --version
```

If you deploy to Cloudflare Pages:

```sh
npx wrangler --version
npx wrangler whoami
```

## Common tasks

### Checkout-only tasks (no corpus cache needed)

- `task lint`: run Ruff lint and format checks, verify the Node major version against `.node-version`, check JS syntax, and verify Prettier formatting under `scripts/site/`.
- `task fmt`: auto-fix and format Python and `scripts/site/` frontend files.
- `task test`: run Python unit tests (`RUN_LEAN_FIXTURES=0`).
- `task test:lean:fixtures`: build `BrLaw` and run opted-in Lean kernel fixture tests (`RUN_LEAN_FIXTURES=1`, defaults to `LEAN_NUM_THREADS=2`).
- `task build`: build Lean 4 core libraries and verify all generated theorems (`LEAN_NUM_THREADS` defaults to half the logical CPUs, minimum 1).

### Cache-dependent tasks

`CITY` defaults to `mcr`. Pass `CITY=<slug>` for any active municipality in `config/cities.toml`.

- `task fetch CITY=<slug>`: fetch catalog metadata, download PDFs, extract or OCR text into `data/<slug>/`, run analysis, and generate outputs. Without `--verify-lean`, this emits `structurally_checked` status.
- `task analyze CITY=<slug>`: re-analyze cached texts without fetching or running OCR, verify generated Lean propositions with `lake build`, promote verified rows to `kernel_verified`, and regenerate the dashboard.
- `task reocr CITY=<slug>`: re-OCR cached text files that fail quality checks and regenerate outputs.
- `task site CITY=<slug>`: regenerate the static dashboard bundle under `docs/` from `resultados/<slug>/achados.json` while preserving persisted `evidencia` statuses.
- `task serve CITY=<slug>`: build `docs/` and serve it locally on `127.0.0.1:8000` (override with `PORT=<port>`).
- `task check`: run `task lint`, `task test`, `task test:lean:fixtures`, and `task analyze` (requires the local corpus cache for `CITY`).

Standalone `lake build` checks Lean modules without updating `resultados/<slug>/` or `docs/`. Standalone `task site` never upgrades persisted `evidencia` statuses.

## Contribution rules

- **Edit generators, not generated outputs**: change code under `scripts/` and run `task analyze CITY=<slug>` instead of hand-editing `BrLaw/Achados/*.lean`, `BrLaw/Achados.lean`, `resultados/<slug>/*`, or generated `docs/` outputs (`docs/favicon.svg`, `docs/social-card.png`).
- **Site assets**: edit `scripts/site/favicon.svg`, `scripts/assets/social-cards/`, or `scripts/gen_site.py`, then run `task site CITY=<slug>`.
- **Keep generated static assets untracked**: respect `.gitignore` and never commit cached `data/`, `build/sites/`, or generated `docs/` static assets (`tests/test_invariants.py` enforces this).
- **No arrows on links**: never put Unicode arrow glyphs or HTML/CSS arrow entities on links in HTML, JS, CSS, or Markdown (`tests/test_invariants.py` enforces this).
- **Branding and README title**: keep `# lean-brlaw` as the `README.md` title and do not use `BrLaw` as product branding outside code or file identifiers.
- **Preserve proof trust and parity**: keep `resultados/<slug>/` findings aligned with their generated Lean theorems and respect the documented evidence states (`tests/test_invariants.py` enforces this).
- **Sign off commits**: use `git commit -s`.
