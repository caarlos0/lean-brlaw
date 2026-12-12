"""Opt-in heuristic AI-drafting triage for extracted enacted municipal norm texts.

Uses the TypeSafe System One API (pinned to ``jev-1.14.0``) to score the exact
enacted norm text (``data/<city>/txt/<source_id>.txt``) published on the site
across all catalog norm types (LO, LC, Decreto, etc.).

This module is strictly opt-in and isolated from the Lean 4 formal
verification pipeline (``scripts/analyze.py``, ``scripts/gen_lean.py``,
``resultados/<city>/achados.json``, and ``BrLaw/``). All emitted records carry
``evidencia: "heuristic_unverified"`` and are triage hints, not proof of
AI authorship.
"""

from __future__ import annotations

import argparse
import concurrent.futures
import datetime as dt
import hashlib
import json
import math
import os
import sys
import tempfile
import time
import urllib.error
import urllib.request
from collections import Counter
from collections.abc import Callable, Iterable
from pathlib import Path
from typing import Any

from scripts.city_config import CityConfig, add_city_argument, select_city
from scripts.extract_text import (
    published_norma_text_sha256,
    read_published_norma_text,
)
from scripts.sources.sapl import USER_AGENT, NormaMeta, load_catalog

TYPESAFE_API_URL = "https://api.typesafe.ai/v1/systemone"
DEFAULT_MODEL = "jev-1.14.0"
SCHEMA_VERSION = "v3"
PROMPT_VERSION = "v3"
SCORING_TARGET = "norma_text"
EVIDENCIA_HEURISTIC = "heuristic_unverified"

DEFAULT_YEARS = "2023-2026"
DEFAULT_WORKERS = 8
DEFAULT_THRESHOLD = 0.5
MAX_STATE_CHARS = 24_000

# Published TypeSafe Jev 1.14 pricing: $0.042 per 1M input tokens, output free.
INPUT_COST_PER_MILLION_USD = 0.042
CHARS_PER_TOKEN_ESTIMATE = 4.0
PROMPT_OVERHEAD_TOKENS = 420

CALIBRATION_PRE_MAX_YEAR = 2021
CALIBRATION_RECENT_MIN_YEAR = 2023
CALIBRATION_PER_COHORT = 10

QUESTIONS_SCHEMA: dict[str, dict[str, Any]] = {
    "ai_drafted": {
        "type": "noul",
        "instructions": (
            "Estimate the probability that this enacted Brazilian municipal legal "
            "norm (Lei Ordinária, Lei Complementar, Decreto, Resolução, or similar "
            "act) was substantially drafted or rewritten by an LLM/AI assistant "
            "rather than written directly by a human municipal drafter. Account for "
            "mandatory statutory structure and standard legal boilerplate (epígrafe, "
            "ementa, preâmbulo, numbered Art./§/incisos, promulgation, vigência, "
            "and revogação clauses), as well as possible OCR or PDF extraction "
            "noise. Judge by prose style, phrasing, and drafting structure; do not "
            "infer authorship from dates, years, or legislative identifiers."
        ),
    },
    "ai_likelihood": {
        "type": "score",
        "instructions": (
            "Rate the overall likelihood that this enacted Brazilian municipal "
            "norm was drafted or heavily rewritten with an LLM, based on prose "
            "style and drafting structure while discounting mandatory statutory "
            "boilerplate and OCR artifacts."
        ),
        "criteria": [
            "0: Strongly human-written; conventional Brazilian legislative drafting, local administrative phrasing, or uneven legacy drafting",
            "1: Likely human-written; routine statutory structure and municipal legal boilerplate without clear LLM stylistic markers",
            "2: Ambiguous or mixed; some polished or generic phrasing, insufficient signal beyond statutory boilerplate or OCR noise",
            "3: Likely AI-assisted; multiple LLM markers in substantive clauses, definitions, principles, or recitals (e.g., generic policy framing, overly symmetrical enumerations, or synthetic phrasing)",
            "4: Strongly AI-drafted; pervasive LLM phrasing, synthetic policy language, and characteristic AI cadence across substantive articles beyond routine legal boilerplate",
        ],
    },
    "llm_prose_style": {
        "type": "noul",
        "instructions": (
            "Does the substantive text of the norm exhibit characteristic LLM prose "
            "style in Portuguese (generic policy platitudes, overly symmetrical "
            "enumerations, or smooth explanatory phrasing in articles or recitals), "
            "beyond standard Brazilian statutory boilerplate?"
        ),
    },
    "federal_or_model_template": {
        "type": "noul",
        "instructions": (
            "Does the norm appear to be copied or lightly adapted from a standard "
            "federal, state, or institutional model statute or template rather than "
            "freshly drafted?"
        ),
    },
    "ocr_artifacts": {
        "type": "noul",
        "instructions": (
            "Does the extracted text contain noticeable OCR or PDF extraction "
            "artifacts (broken words, garbled characters, merged columns, missing "
            "diacritics) that could distort stylistic judgment?"
        ),
    },
}


def parse_years_spec(spec: str) -> list[int]:
    """Parse a year specification such as ``2023-2026`` or ``2020,2021,2023-2026``."""
    years: set[int] = set()
    for part in spec.split(","):
        token = part.strip()
        if not token:
            continue
        if "-" in token:
            pieces = token.split("-", 1)
            start = int(pieces[0].strip())
            end = int(pieces[1].strip())
            if start > end:
                raise ValueError(f"Invalid year range: {token!r}")
            years.update(range(start, end + 1))
        else:
            years.add(int(token))
    if not years:
        raise ValueError(f"Empty year specification: {spec!r}")
    return sorted(years)


def compute_cache_key(
    text_sha256: str,
    model: str,
    prompt_version: str = PROMPT_VERSION,
    *,
    target: str = SCORING_TARGET,
) -> str:
    """Hash target, exact text SHA-256, model, and prompt version with NUL separators."""
    h = hashlib.sha256()
    h.update(target.encode("utf-8"))
    h.update(b"\x00")
    h.update(text_sha256.encode("utf-8"))
    h.update(b"\x00")
    h.update(model.encode("utf-8"))
    h.update(b"\x00")
    h.update(prompt_version.encode("utf-8"))
    return h.hexdigest()


def _atomic_write_json(path: Path, payload: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd, tmp_name = tempfile.mkstemp(
        prefix=f".{path.name}.", suffix=".tmp", dir=str(path.parent)
    )
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as fh:
            json.dump(payload, fh, ensure_ascii=False, indent=2)
        os.replace(tmp_name, path)
    except Exception:
        try:
            os.unlink(tmp_name)
        except OSError:
            pass
        raise


def load_cached_response(cache_dir: Path, cache_key: str) -> dict[str, Any] | None:
    path = cache_dir / "responses" / f"{cache_key}.json"
    if not path.exists():
        return None
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
        return data if isinstance(data, dict) else None
    except (OSError, ValueError):
        return None


def save_cached_response(
    cache_dir: Path, cache_key: str, response: dict[str, Any]
) -> Path:
    path = cache_dir / "responses" / f"{cache_key}.json"
    _atomic_write_json(path, response)
    return path


def estimate_tokens(char_count: int) -> int:
    if char_count <= 0:
        return 0
    return math.ceil(char_count / CHARS_PER_TOKEN_ESTIMATE) + PROMPT_OVERHEAD_TOKENS


def estimate_cost_usd(input_tokens: int) -> float:
    return round((input_tokens / 1_000_000.0) * INPUT_COST_PER_MILLION_USD, 6)


def build_systemone_payload(
    norma_text: str, model: str = DEFAULT_MODEL
) -> dict[str, Any]:
    return {
        "model": model,
        "state": norma_text,
        "questions": QUESTIONS_SCHEMA,
    }


def parse_systemone_response(
    raw: dict[str, Any],
) -> tuple[dict[str, float | None], dict[str, int]]:
    """Extract normalized 5-question scores and token usage from a TypeSafe response."""
    answers = raw.get("answers")
    if not isinstance(answers, dict):
        raise ValueError("TypeSafe response missing 'answers' object")

    def _noul(name: str) -> float | None:
        entry = answers.get(name)
        if not isinstance(entry, dict):
            return None
        val = entry.get("noul")
        if isinstance(val, (int, float)) and not isinstance(val, bool):
            return round(float(val), 6)
        return None

    def _score(name: str) -> float | None:
        entry = answers.get(name)
        if not isinstance(entry, dict):
            return None
        val = entry.get("score")
        if isinstance(val, (int, float)) and not isinstance(val, bool):
            return round(float(val), 6)
        return None

    scores: dict[str, float | None] = {
        "ai_drafted": _noul("ai_drafted"),
        "ai_likelihood": _score("ai_likelihood"),
        "llm_prose_style": _noul("llm_prose_style"),
        "federal_or_model_template": _noul("federal_or_model_template"),
        "ocr_artifacts": _noul("ocr_artifacts"),
    }

    raw_usage = raw.get("usage") if isinstance(raw.get("usage"), dict) else {}
    usage = {
        "input_tokens": int(raw_usage.get("input_tokens") or 0),
        "output_tokens": int(raw_usage.get("output_tokens") or 0),
    }
    return scores, usage


def call_typesafe_api(
    norma_text: str,
    *,
    api_key: str,
    model: str = DEFAULT_MODEL,
    api_url: str = TYPESAFE_API_URL,
    timeout: int = 60,
    max_retries: int = 2,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> dict[str, Any]:
    """Call TypeSafe ``POST /v1/systemone`` using stdlib ``urllib.request``.

    Never logs or returns ``api_key``.
    """
    payload = build_systemone_payload(norma_text, model=model)
    body = json.dumps(payload, ensure_ascii=False).encode("utf-8")
    req = urllib.request.Request(
        api_url,
        data=body,
        method="POST",
        headers={
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json",
            "Accept": "application/json",
            "User-Agent": USER_AGENT,
        },
    )

    last_err: Exception | None = None
    for attempt in range(max_retries + 1):
        try:
            with urlopen(req, timeout=timeout) as resp:
                raw_bytes = resp.read()
            parsed = json.loads(raw_bytes.decode("utf-8"))
            if not isinstance(parsed, dict):
                raise ValueError("TypeSafe API returned non-object JSON")
            return parsed
        except urllib.error.HTTPError as exc:
            code = exc.code
            exc.close()
            last_err = RuntimeError(f"TypeSafe API HTTP {code}")
            if code in {429, 500, 502, 503, 504} and attempt < max_retries:
                time.sleep(0.5 * (2**attempt))
                continue
            raise last_err from None
        except (urllib.error.URLError, TimeoutError, OSError) as exc:
            last_err = RuntimeError(
                f"TypeSafe API network error: {exc.reason if hasattr(exc, 'reason') else exc}"
            )
            if attempt < max_retries:
                time.sleep(0.5 * (2**attempt))
                continue
            raise last_err from None
    raise RuntimeError(str(last_err or "TypeSafe API request failed"))


def collect_normas_for_years(
    years: Iterable[int],
    *,
    catalog_path: Path,
    limit: int | None = None,
) -> list[NormaMeta]:
    """Collect enacted catalog norms for ``years`` across all norm types.

    Reads ``catalog.json`` directly without requiring ``materia_id`` or making
    any SAPL network requests. Deduplicates by ``source_id`` in deterministic
    ``(ano, source_id)`` order.
    """
    if limit is not None and limit <= 0:
        return []
    if not catalog_path.is_file():
        raise FileNotFoundError(f"Catalog not found: {catalog_path}")
    year_set = set(years)
    catalog = load_catalog(catalog_path)
    matching = [n for n in catalog if n.ano in year_set]
    matching.sort(key=lambda n: (n.ano, n.source_id))

    items: list[NormaMeta] = []
    seen_sids: set[int] = set()
    for norma in matching:
        if norma.source_id in seen_sids:
            continue
        seen_sids.add(norma.source_id)
        items.append(norma)
        if limit is not None and len(items) >= limit:
            break
    return items


def select_calibration_normas(
    years: Iterable[int],
    *,
    catalog_path: Path,
    txt_dir: Path,
    max_chars: int = MAX_STATE_CHARS,
    limit: int = CALIBRATION_PER_COHORT,
) -> list[NormaMeta]:
    """Select up to ``limit`` scoreable norms in ``years`` for calibration.

    Walks sorted catalog norms until ``limit`` usable, within-``max_chars``
    texts are found or the cohort is exhausted.
    """
    if limit <= 0:
        return []
    candidates = collect_normas_for_years(years, catalog_path=catalog_path)
    selected: list[NormaMeta] = []
    for norma in candidates:
        try:
            text, skip_reason = read_published_norma_text(
                txt_dir / f"{norma.source_id}.txt"
            )
        except OSError:
            continue
        if skip_reason is not None or text is None:
            continue
        if len(text) > max_chars:
            continue
        selected.append(norma)
        if len(selected) >= limit:
            break
    return selected


def compute_calibration_metrics(
    pre_2022_results: list[dict[str, Any]],
    recent_results: list[dict[str, Any]],
    *,
    threshold: float = DEFAULT_THRESHOLD,
) -> dict[str, Any]:
    """Compute confusion matrix and false-positive rate for pre-2022 vs recent cohorts."""

    def _valid_scores(rows: list[dict[str, Any]]) -> list[dict[str, Any]]:
        return [
            r
            for r in rows
            if r.get("status") == "ok"
            and isinstance((r.get("scores") or {}).get("ai_drafted"), (int, float))
        ]

    pre_ok = _valid_scores(pre_2022_results)
    rec_ok = _valid_scores(recent_results)

    fp = sum(1 for r in pre_ok if float(r["scores"]["ai_drafted"]) >= threshold)
    tn = len(pre_ok) - fp
    tp_cohort = sum(1 for r in rec_ok if float(r["scores"]["ai_drafted"]) >= threshold)
    fn_cohort = len(rec_ok) - tp_cohort

    fpr = round(fp / len(pre_ok), 4) if pre_ok else None
    recent_flag_rate = round(tp_cohort / len(rec_ok), 4) if rec_ok else None

    def _mean(rows: list[dict[str, Any]], key: str) -> float | None:
        vals = [
            float(r["scores"][key])
            for r in rows
            if isinstance((r.get("scores") or {}).get(key), (int, float))
        ]
        return round(sum(vals) / len(vals), 4) if vals else None

    return {
        "threshold": threshold,
        "pre_2022_total": len(pre_ok),
        "recent_total": len(rec_ok),
        "pre_2022_skipped": sum(
            1 for r in pre_2022_results if r.get("status") == "skipped"
        ),
        "recent_skipped": sum(
            1 for r in recent_results if r.get("status") == "skipped"
        ),
        "pre_2022_errors": sum(
            1 for r in pre_2022_results if r.get("status") == "error"
        ),
        "recent_errors": sum(1 for r in recent_results if r.get("status") == "error"),
        "confusion_matrix": {
            "pre_2022_flagged_fp": fp,
            "pre_2022_unflagged_tn": tn,
            "recent_flagged": tp_cohort,
            "recent_unflagged": fn_cohort,
        },
        "false_positive_rate": fpr,
        "recent_flag_rate": recent_flag_rate,
        "mean_ai_drafted_pre_2022": _mean(pre_ok, "ai_drafted"),
        "mean_ai_drafted_recent": _mean(rec_ok, "ai_drafted"),
        "mean_ai_likelihood_pre_2022": _mean(pre_ok, "ai_likelihood"),
        "mean_ai_likelihood_recent": _mean(rec_ok, "ai_likelihood"),
    }


def score_item(
    item: NormaMeta,
    *,
    txt_dir: Path,
    cache_dir: Path,
    model: str,
    api_key: str | None,
    threshold: float = DEFAULT_THRESHOLD,
    max_chars: int = MAX_STATE_CHARS,
    dry_run: bool = False,
    api_url: str = TYPESAFE_API_URL,
    urlopen: Callable[..., Any] = urllib.request.urlopen,
) -> dict[str, Any]:
    """Read, validate, and score (or dry-run estimate) one enacted norm text."""
    base: dict[str, Any] = {
        "evidencia": EVIDENCIA_HEURISTIC,
        "target": SCORING_TARGET,
        "norma_source_id": item.source_id,
        "urn": item.urn,
        "tipo_sigla": item.tipo_sigla,
        "tipo": item.tipo_descricao or item.tipo_sigla,
        "numero": item.numero,
        "ano": item.ano,
        "ementa": item.ementa,
        "url_norma": item.url_norma,
        "url_pdf": item.url_pdf,
    }

    txt_path = txt_dir / f"{item.source_id}.txt"
    try:
        published_text, skip_reason = read_published_norma_text(txt_path)
    except OSError as exc:
        return {**base, "status": "error", "error": f"read_error:{exc}"}

    if skip_reason is not None or published_text is None:
        return {**base, "status": "skipped", "error": skip_reason or "missing_text"}

    text_chars = len(published_text)
    text_sha256 = published_norma_text_sha256(published_text)
    if text_chars > max_chars:
        return {
            **base,
            "text_chars": text_chars,
            "text_sha256": text_sha256,
            "max_chars": max_chars,
            "status": "skipped",
            "error": "oversized",
        }

    cache_key = compute_cache_key(
        text_sha256, model, PROMPT_VERSION, target=SCORING_TARGET
    )
    est_tokens = estimate_tokens(text_chars)

    cached_raw = load_cached_response(cache_dir, cache_key)
    meta_fields = {
        "text_chars": text_chars,
        "text_sha256": text_sha256,
        "cache_key": cache_key,
        "estimated_input_tokens": est_tokens,
    }

    if dry_run:
        return {
            **base,
            **meta_fields,
            "status": "dry_run",
            "cached": cached_raw is not None,
            "estimated_cost_usd": 0.0
            if cached_raw is not None
            else estimate_cost_usd(est_tokens),
        }

    cached = cached_raw is not None
    if cached_raw is not None:
        raw_resp = cached_raw
    else:
        if not api_key:
            return {
                **base,
                **meta_fields,
                "status": "error",
                "error": "missing_api_key",
            }
        try:
            raw_resp = call_typesafe_api(
                published_text,
                api_key=api_key,
                model=model,
                api_url=api_url,
                urlopen=urlopen,
            )
        except Exception as exc:
            return {**base, **meta_fields, "status": "error", "error": str(exc)}
        save_cached_response(cache_dir, cache_key, raw_resp)

    try:
        scores, usage = parse_systemone_response(raw_resp)
    except ValueError as exc:
        return {**base, **meta_fields, "status": "error", "error": str(exc)}

    ai_prob = scores.get("ai_drafted")
    flagged = bool(ai_prob is not None and ai_prob >= threshold)
    return {
        **base,
        **meta_fields,
        "status": "ok",
        "cached": cached,
        "scores": scores,
        "flagged": flagged,
        "usage": usage,
    }


def _score_batch(
    items: list[NormaMeta],
    *,
    workers: int,
    **kwargs: Any,
) -> list[dict[str, Any]]:
    if not items:
        return []
    if workers <= 1 or len(items) == 1:
        return [score_item(it, **kwargs) for it in items]
    results: list[dict[str, Any] | None] = [None] * len(items)
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
        future_to_idx = {
            pool.submit(score_item, it, **kwargs): idx for idx, it in enumerate(items)
        }
        for fut in concurrent.futures.as_completed(future_to_idx):
            results[future_to_idx[fut]] = fut.result()
    return [r for r in results if r is not None]


def summarize_results(
    results: list[dict[str, Any]], *, dry_run: bool = False
) -> dict[str, Any]:
    total = len(results)
    ok_rows = [r for r in results if r.get("status") == "ok"]
    dry_rows = [r for r in results if r.get("status") == "dry_run"]
    skipped_rows = [r for r in results if r.get("status") == "skipped"]
    cached_count = sum(1 for r in results if r.get("cached") is True)
    skipped_count = len(skipped_rows)
    skipped_by_reason = dict(
        sorted(Counter(str(r.get("error") or "unknown") for r in skipped_rows).items())
    )
    error_count = sum(1 for r in results if r.get("status") == "error")
    flagged_count = sum(1 for r in ok_rows if r.get("flagged") is True)

    submitted_rows = dry_rows if dry_run else ok_rows
    total_chars = sum(int(r.get("text_chars") or 0) for r in submitted_rows)
    if dry_run:
        uncached_tokens = sum(
            int(r.get("estimated_input_tokens") or 0)
            for r in dry_rows
            if not r.get("cached")
        )
        total_est_tokens = sum(
            int(r.get("estimated_input_tokens") or 0) for r in dry_rows
        )
        return {
            "total": total,
            "eligible": len(dry_rows),
            "cached": cached_count,
            "uncached": len(dry_rows) - cached_count,
            "skipped": skipped_count,
            "skipped_by_reason": skipped_by_reason,
            "errors": error_count,
            "total_state_chars": total_chars,
            "estimated_total_input_tokens": total_est_tokens,
            "estimated_uncached_input_tokens": uncached_tokens,
            "estimated_cost_usd": estimate_cost_usd(uncached_tokens),
        }

    total_in = sum(
        int((r.get("usage") or {}).get("input_tokens") or 0) for r in ok_rows
    )
    total_out = sum(
        int((r.get("usage") or {}).get("output_tokens") or 0) for r in ok_rows
    )
    uncached_in = sum(
        int((r.get("usage") or {}).get("input_tokens") or 0)
        for r in ok_rows
        if not r.get("cached")
    )
    return {
        "total": total,
        "scored": len(ok_rows),
        "cached": cached_count,
        "skipped": skipped_count,
        "skipped_by_reason": skipped_by_reason,
        "errors": error_count,
        "flagged": flagged_count,
        "total_state_chars": total_chars,
        "total_input_tokens": total_in,
        "total_output_tokens": total_out,
        "uncached_input_tokens": uncached_in,
        "estimated_cost_usd": estimate_cost_usd(uncached_in),
    }


def _build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        description=(
            "Opt-in heuristic AI-drafting triage for extracted enacted municipal "
            "norm texts using TypeSafe System One (jev-1.14.0). Isolated from "
            "Lean 4 Achados."
        )
    )
    add_city_argument(parser)
    parser.add_argument(
        "--model",
        default=DEFAULT_MODEL,
        help=f"TypeSafe model ID (default: {DEFAULT_MODEL})",
    )
    parser.add_argument(
        "--years",
        default=DEFAULT_YEARS,
        help=f"Years to screen, e.g. 2023-2026 (default: {DEFAULT_YEARS})",
    )
    parser.add_argument(
        "--limit", type=int, default=None, help="Maximum number of norms to process"
    )
    parser.add_argument(
        "--max-chars",
        type=int,
        default=MAX_STATE_CHARS,
        help=(
            "Maximum norm text length in characters; longer norms are skipped as "
            f"oversized without truncation (default: {MAX_STATE_CHARS})"
        ),
    )
    parser.add_argument(
        "--workers",
        type=int,
        default=DEFAULT_WORKERS,
        help=f"Concurrent worker threads (default: {DEFAULT_WORKERS})",
    )
    parser.add_argument(
        "--threshold",
        type=float,
        default=DEFAULT_THRESHOLD,
        help=f"Flag threshold on ai_drafted noul (default: {DEFAULT_THRESHOLD})",
    )
    parser.add_argument(
        "--calibrate",
        action="store_true",
        help="Calibrate on up to 10 pre-2022 and 10 recent scoreable enacted norms",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Estimate input characters, tokens, and USD cost without calling TypeSafe API",
    )
    parser.add_argument(
        "--out",
        type=Path,
        help="Output JSON path (default: resultados/<city>/ai_drafting.json)",
    )
    parser.add_argument(
        "--cache-dir",
        type=Path,
        help="Disk cache directory (default: data/<city>/ai_drafting)",
    )
    parser.add_argument(
        "--catalog",
        type=Path,
        help="SAPL catalog path (default: data/<city>/catalog.json)",
    )
    parser.add_argument(
        "--txt-dir",
        type=Path,
        help="Extracted norm text directory (default: data/<city>/txt)",
    )
    return parser


_REPO_ROOT = Path(__file__).resolve().parent.parent


def validate_output_path(out_path: Path, city: CityConfig, repo_root: Path) -> None:
    """Reject output paths that target protected Lean or main-pipeline artifacts."""
    resolved = out_path.resolve()
    allowed = city.resultados_dir(repo_root.resolve()) / "ai_drafting.json"
    lexical = Path(os.path.abspath(out_path))
    if any("resultados" in path.parts for path in (out_path.absolute(), resolved)):
        if resolved != allowed or lexical != allowed:
            raise ValueError(
                f"Refusing to overwrite protected pipeline artifact: {out_path}"
            )
    for root in {_REPO_ROOT.resolve(), repo_root.resolve(), Path.cwd().resolve()}:
        if resolved.is_relative_to(root / "BrLaw"):
            raise ValueError(
                f"Refusing to write heuristic output inside protected directory: {out_path}"
            )


def main(argv: list[str] | None = None, *, repo_root: Path = _REPO_ROOT) -> int:
    parser = _build_parser()
    args = parser.parse_args(argv)
    city = select_city(parser, args.city)
    repo_root = repo_root.resolve()
    data_dir = city.data_dir(repo_root)
    args.out = args.out or city.resultados_dir(repo_root) / "ai_drafting.json"
    args.cache_dir = args.cache_dir or data_dir / "ai_drafting"
    args.catalog = args.catalog or data_dir / "catalog.json"
    args.txt_dir = args.txt_dir or data_dir / "txt"
    if args.max_chars <= 0:
        print("Error: --max-chars must be positive.", file=sys.stderr)
        return 2
    try:
        validate_output_path(args.out, city, repo_root)
    except ValueError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 2
    years = parse_years_spec(args.years)

    api_key = os.environ.get("TYPESAFE_AI_API_KEY")
    if not args.dry_run and not api_key:
        print(
            "Error: TYPESAFE_AI_API_KEY environment variable is required unless --dry-run is set.",
            file=sys.stderr,
        )
        return 2

    common_kwargs: dict[str, Any] = {
        "txt_dir": args.txt_dir,
        "cache_dir": args.cache_dir,
        "model": args.model,
        "api_key": api_key,
        "threshold": args.threshold,
        "max_chars": args.max_chars,
        "dry_run": args.dry_run,
    }

    calibration_meta: dict[str, Any] | None = None
    if args.calibrate:
        pre_years = list(range(2018, CALIBRATION_PRE_MAX_YEAR + 1))
        recent_years = [y for y in years if y >= CALIBRATION_RECENT_MIN_YEAR] or [
            2023,
            2024,
            2025,
            2026,
        ]
        try:
            pre_items = select_calibration_normas(
                pre_years,
                catalog_path=args.catalog,
                txt_dir=args.txt_dir,
                max_chars=args.max_chars,
                limit=CALIBRATION_PER_COHORT,
            )
            recent_items = select_calibration_normas(
                recent_years,
                catalog_path=args.catalog,
                txt_dir=args.txt_dir,
                max_chars=args.max_chars,
                limit=CALIBRATION_PER_COHORT,
            )
        except FileNotFoundError as exc:
            print(f"Error: {exc}", file=sys.stderr)
            return 2
        pre_results = _score_batch(pre_items, workers=args.workers, **common_kwargs)
        recent_results = _score_batch(
            recent_items, workers=args.workers, **common_kwargs
        )
        if args.dry_run:
            cal_summary = summarize_results(pre_results + recent_results, dry_run=True)
            print(
                json.dumps(
                    {"mode": "calibrate_dry_run", "summary": cal_summary}, indent=2
                )
            )
            return 0
        calibration_meta = compute_calibration_metrics(
            pre_results, recent_results, threshold=args.threshold
        )
        cm = calibration_meta["confusion_matrix"]
        print(
            f"Calibration ({calibration_meta['pre_2022_total']} pre-2022 vs "
            f"{calibration_meta['recent_total']} recent, threshold={args.threshold}):"
        )
        print(
            f"  Pre-2022 (human baseline): FP={cm['pre_2022_flagged_fp']} "
            f"TN={cm['pre_2022_unflagged_tn']} FPR={calibration_meta['false_positive_rate']}"
        )
        print(
            f"  Recent cohort:             flagged={cm['recent_flagged']} "
            f"unflagged={cm['recent_unflagged']} rate={calibration_meta['recent_flag_rate']}"
        )
        if (
            calibration_meta["false_positive_rate"] is not None
            and calibration_meta["false_positive_rate"] > 0.10
        ):
            print(
                "  Warning: pre-2022 false-positive rate exceeds 10%.", file=sys.stderr
            )

    try:
        items = collect_normas_for_years(
            years,
            catalog_path=args.catalog,
            limit=args.limit,
        )
    except FileNotFoundError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 2
    results = _score_batch(items, workers=args.workers, **common_kwargs)
    summary = summarize_results(results, dry_run=args.dry_run)

    if args.dry_run:
        print(
            f"Dry-run ({args.model}, years={args.years}): "
            f"{summary['eligible']} eligible ({summary['cached']} cached, {summary['uncached']} uncached), "
            f"{summary['skipped']} skipped, "
            f"{summary['total_state_chars']} input chars, "
            f"~{summary['estimated_uncached_input_tokens']} uncached input tokens, "
            f"~${summary['estimated_cost_usd']:.6f} USD"
        )
        return 0

    output_payload = {
        "evidencia": EVIDENCIA_HEURISTIC,
        "schema_version": SCHEMA_VERSION,
        "target": SCORING_TARGET,
        "aviso": (
            "Heuristic unverified triage scores from TypeSafe System One on "
            "extracted enacted norm text. Isolated from Lean 4 formal proofs; "
            "scores do not prove AI authorship."
        ),
        "model": args.model,
        "prompt_version": PROMPT_VERSION,
        "max_chars": args.max_chars,
        "generated_at": dt.datetime.now(dt.UTC)
        .replace(microsecond=0)
        .isoformat()
        .replace("+00:00", "Z"),
        "years": years,
        "threshold": args.threshold,
        "calibration": calibration_meta,
        "summary": summary,
        "items": results,
    }
    _atomic_write_json(args.out, output_payload)
    print(
        f"Wrote {args.out}: {summary['scored']}/{summary['total']} scored "
        f"({summary['cached']} cached, {summary['skipped']} skipped, "
        f"{summary['flagged']} flagged >= {args.threshold}, "
        f"~${summary['estimated_cost_usd']:.6f} USD)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
