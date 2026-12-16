"""Repository-wide invariants for Lean proof trustworthiness, stdlib-only rules, umbrellas, and UI/docs."""

from __future__ import annotations

import ast
import json
import re
import struct
import subprocess
import tempfile
import tomllib
import unittest
from html.parser import HTMLParser
from pathlib import Path

from scripts.city_config import (
    is_city_faixas_module,
    is_city_lean_module,
    load_active_cities,
    load_registry,
)
from scripts.gen_hub import generate_hub
from scripts.gen_lean import _EVIDENCE_FAMILY, _RULE_ONLY_FAMILY, VERIFIED_CATEGORIES
from scripts.gen_site import (
    CATEGORY_GROUPS,
    CATEGORY_META,
    CITY_FLAG_EXTENSIONS,
    CITY_FLAGS_DIR,
    SITE_SOCIAL_IMAGE_HEIGHT,
    SITE_SOCIAL_IMAGE_WIDTH,
    SOCIAL_CARDS_DIR,
    generate_site,
    resolve_flag_asset,
    write_site_static_assets,
)
from scripts.lean_handlers import CATEGORY_HANDLERS

REPO_ROOT = Path(__file__).resolve().parent.parent
BRLAW_DIR = REPO_ROOT / "BrLaw"
SITE_DIR = REPO_ROOT / "scripts" / "site"
_SITE_GENERATOR_FILES: tuple[Path, ...] = (
    REPO_ROOT / "scripts" / "gen_site.py",
    REPO_ROOT / "scripts" / "gen_hub.py",
    REPO_ROOT / "scripts" / "site_shell.py",
    REPO_ROOT / "scripts" / "site_footer.py",
)

_FORBIDDEN_LEAN_PATTERNS: tuple[tuple[str, re.Pattern[str]], ...] = (
    ("sorry", re.compile(r"\bsorry\b")),
    ("axiom", re.compile(r"\baxiom\b")),
    ("admit", re.compile(r"\badmit\b")),
    ("native_decide", re.compile(r"\bnative_decide\b")),
    ("@[implemented_by]", re.compile(r"@\[[^\]]*\bimplemented_by\b")),
    ("@[extern]", re.compile(r"@\[[^\]]*\bextern\b")),
)

_BANNED_ARROW_GLYPHS = "↗→←↖↘↙⇒⇐➜➔➝➞➡⟶⟵»"
_BANNED_ARROW_RE = re.compile(f"[{re.escape(_BANNED_ARROW_GLYPHS)}]")
_BANNED_ARROW_HEX = "|".join(f"{ord(ch):04x}" for ch in _BANNED_ARROW_GLYPHS)
_BANNED_ARROW_HEX_SHORT = "|".join(f"{ord(ch):x}" for ch in _BANNED_ARROW_GLYPHS)
_BANNED_ARROW_DEC = "|".join(str(ord(ch)) for ch in _BANNED_ARROW_GLYPHS)
_BANNED_HTML_ARROW_ENTITY_RE = re.compile(
    r"&(?:rArr|lArr|rarr|larr|nearr|searr|swarr|nwarr|xrarr|xlarr|"
    r"rightarrow|leftarrow|Rightarrow|Leftarrow|longrightarrow|longleftarrow|"
    r"nearrow|searrow|swarrow|nwarrow|raquo);|"
    rf"&#(?:{_BANNED_ARROW_DEC});|"
    rf"&#x0*(?:{_BANNED_ARROW_HEX_SHORT});",
    re.IGNORECASE,
)
_BANNED_UNICODE_ARROW_ESCAPE_RE = re.compile(
    rf"\\u(?:{_BANNED_ARROW_HEX})|"
    rf"\\u\{{0*(?:{_BANNED_ARROW_HEX_SHORT})\}}|"
    rf"\\U0000(?:{_BANNED_ARROW_HEX})",
    re.IGNORECASE,
)
_BANNED_CSS_ARROW_ESCAPE_RE = re.compile(
    rf"\\0*(?:{_BANNED_ARROW_HEX_SHORT})(?![0-9a-fA-F])",
    re.IGNORECASE,
)
_DECL_MODIFIERS = (
    r"(?:(?:private|protected|noncomputable|partial|unsafe|local|scoped)\s+)*"
)
_THEOREM_START_RE = re.compile(
    rf"^{_DECL_MODIFIERS}theorem\s+([A-Za-z_][A-Za-z0-9_']*)\b"
)
_PUBLIC_THEOREM_RE = re.compile(
    r"^theorem\s+([A-Za-z_][A-Za-z0-9_]*)(?=\s|:)", re.MULTILINE
)
_TOPLEVEL_DECL_RE = re.compile(
    rf"^{_DECL_MODIFIERS}"
    r"(?:theorem|lemma|def|abbrev|structure|inductive|class|instance|axiom|example|namespace|end|section|import|open|variable|set_option)\b"
)
_UMBRELLA_FORBIDDEN_DECL_RE = re.compile(
    rf"^{_DECL_MODIFIERS}(?:def|abbrev|theorem|lemma|structure|inductive|class|instance)\b",
    re.MULTILINE,
)
_NAMESPACE_RE = re.compile(r"^\s*namespace\s+([A-Za-z0-9_.]+)\b", re.MULTILINE)
_IMPORT_RE = re.compile(r"^\s*import\s+([A-Za-z0-9_.]+)\b", re.MULTILINE)
_FENCED_CODE_RE = re.compile(r"```.*?```", re.DOTALL)
_INLINE_BRLAW_CODE_RE = re.compile(r"`BrLaw[./][^`]*`")
_MD_LINK_RE = re.compile(r"\[([^\]]+)\]\(([^)]+)\)")


def _strip_lean_comments_and_strings(source: str) -> str:
    """Replace Lean comments, string literals, and char literals with spaces while keeping newlines.

    Code expressions inside interpolated strings (e.g. `s!"{...}"`) remain visible.
    """
    out: list[str] = []
    i = 0
    n = len(source)
    block_depth = 0
    in_line_comment = False
    in_string = False
    in_interp_string = False
    interp_brace_stack: list[int] = []

    while i < n:
        ch = source[i]
        nxt = source[i + 1] if i + 1 < n else ""

        if in_line_comment:
            if ch == "\n":
                in_line_comment = False
                out.append("\n")
            else:
                out.append(" ")
            i += 1
            continue

        if block_depth > 0:
            if ch == "/" and nxt == "-":
                block_depth += 1
                out.append("  ")
                i += 2
            elif ch == "-" and nxt == "/":
                block_depth -= 1
                out.append("  ")
                i += 2
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
            continue

        if in_string:
            if ch == "\\" and i + 1 < n:
                out.append("  " if nxt != "\n" else " \n")
                i += 2
            elif in_interp_string and ch == "{":
                in_string = False
                in_interp_string = False
                interp_brace_stack.append(1)
                out.append(" ")
                i += 1
            elif ch == '"':
                in_string = False
                in_interp_string = False
                out.append(" ")
                i += 1
            elif ch == "\n":
                out.append("\n")
                i += 1
            else:
                out.append(" ")
                i += 1
            continue

        if ch == "-" and nxt == "-":
            in_line_comment = True
            out.append("  ")
            i += 2
            continue

        if ch == "/" and nxt == "-":
            block_depth = 1
            out.append("  ")
            i += 2
            continue

        if ch == "!" and nxt == '"':
            in_string = True
            in_interp_string = True
            out.append("  ")
            i += 2
            continue

        if ch == '"':
            in_string = True
            in_interp_string = False
            out.append(" ")
            i += 1
            continue

        if interp_brace_stack:
            if ch == "{":
                interp_brace_stack[-1] += 1
                out.append(ch)
                i += 1
                continue
            if ch == "}":
                interp_brace_stack[-1] -= 1
                if interp_brace_stack[-1] == 0:
                    interp_brace_stack.pop()
                    in_string = True
                    in_interp_string = True
                    out.append(" ")
                else:
                    out.append(ch)
                i += 1
                continue

        if ch == "'":
            prev = source[i - 1] if i > 0 else ""
            if not (prev.isalnum() or prev in "_'"):
                if nxt == "\\" and i + 3 < n and source[i + 3] == "'":
                    out.append("    ")
                    i += 4
                    continue
                if nxt not in ("", "\n", "'") and i + 2 < n and source[i + 2] == "'":
                    out.append("   ")
                    i += 3
                    continue

        out.append(ch)
        i += 1

    return "".join(out)


def _find_forbidden_lean_tokens(source: str) -> list[tuple[int, str]]:
    stripped = _strip_lean_comments_and_strings(source)
    hits: list[tuple[int, str]] = []
    for label, pattern in _FORBIDDEN_LEAN_PATTERNS:
        for match in pattern.finditer(stripped):
            lineno = stripped.count("\n", 0, match.start()) + 1
            hits.append((lineno, label))
    hits.sort()
    return hits


def _split_theorem_proof(block: str) -> str:
    """Return the proof body after the first top-level `:=` (outside `()`, `{}`, `[]`)."""
    depth = 0
    i = 0
    n = len(block)
    while i < n:
        ch = block[i]
        if ch in "({[":
            depth += 1
        elif ch in ")}]" and depth > 0:
            depth -= 1
        elif depth == 0 and ch == ":" and i + 1 < n and block[i + 1] == "=":
            return block[i + 2 :].strip()
        i += 1
    return ""


def _extract_theorems(source: str) -> list[tuple[int, str, str]]:
    """Return (lineno, name, proof_body) for each top-level theorem in a Lean file."""
    stripped = _strip_lean_comments_and_strings(source)
    lines = stripped.splitlines()
    theorems: list[tuple[int, str, str]] = []
    i = 0
    while i < len(lines):
        m = _THEOREM_START_RE.match(lines[i])
        if not m:
            i += 1
            continue
        start_lineno = i + 1
        name = m.group(1)
        block_lines = [lines[i]]
        i += 1
        while i < len(lines) and not _TOPLEVEL_DECL_RE.match(lines[i]):
            block_lines.append(lines[i])
            i += 1
        block = "\n".join(block_lines)
        theorems.append((start_lineno, name, _split_theorem_proof(block)))
    return theorems


_CREDITO_STEPS_PROOF_RE = re.compile(
    r"^BrLaw\.Evidencia\.creditoAdicionalPositivo_of_steps "
    r"([A-Za-z0-9_]+)_hcat \1_hauth \1_hfonte$"
)


def _is_valid_achados_proof(
    proof_body: str,
    *,
    theorem_name: str | None = None,
    direct_kernel_theorems: set[str] | None = None,
) -> bool:
    """Check that a generated theorem in BrLaw/Achados proves by `decide +kernel`."""
    normalized = " ".join(proof_body.split())
    if normalized == "by decide +kernel":
        return True
    if (
        normalized.startswith(
            (
                "BrLaw.Evidencia.escanearParte_sem_quebra ",
                "BrLaw.Evidencia.escanearParteNormaAlvo_sem_quebra ",
            )
        )
        and "(by decide +kernel)" in normalized
    ):
        return True
    if (
        normalized.startswith("by have hScan := ")
        and "exact BrLaw.Evidencia." in normalized
        and normalized.endswith("(by decide +kernel)")
    ):
        return True
    m = _CREDITO_STEPS_PROOF_RE.fullmatch(normalized)
    if m and theorem_name is not None and direct_kernel_theorems is not None:
        base = m.group(1)
        if base == theorem_name and all(
            f"{base}_{suffix}" in direct_kernel_theorems
            for suffix in ("hcat", "hauth", "hfonte")
        ):
            return True
    return False


def _city_public_theorems(achados_dir: Path, module_prefix: str) -> set[str]:
    """Return column-zero public theorem names in a city's non-faixas Lean shards."""
    theorems: set[str] = set()
    for shard in sorted(achados_dir.glob("*.lean")):
        if not is_city_lean_module(shard.stem, module_prefix):
            continue
        if is_city_faixas_module(shard.stem, module_prefix):
            continue
        stripped = _strip_lean_comments_and_strings(shard.read_text(encoding="utf-8"))
        theorems.update(_PUBLIC_THEOREM_RE.findall(stripped))
    return theorems


def _readme_has_brlaw_branding(text: str) -> list[str]:
    without_fences = _FENCED_CODE_RE.sub("", text)
    without_code_refs = _INLINE_BRLAW_CODE_RE.sub("", without_fences)
    return re.findall(r"\bBrLaw\b", without_code_refs, flags=re.IGNORECASE)


def _markdown_link_arrow_hits(text: str) -> list[str]:
    hits: list[str] = []
    for label, target in _MD_LINK_RE.findall(text):
        if _BANNED_ARROW_RE.search(label) or _BANNED_HTML_ARROW_ENTITY_RE.search(label):
            hits.append(f"[{label}]({target})")
    return hits


class _AnchorLinkExtractor(HTMLParser):
    """Collect each <a> element's href and full descendant text (entities decoded)."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self._stack: list[tuple[str, list[str]]] = []
        self.anchors: list[tuple[str, str]] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if tag.lower() != "a":
            return
        href = next(
            (value for key, value in attrs if key.lower() == "href" and value), ""
        )
        self._stack.append((href, []))

    def handle_data(self, data: str) -> None:
        for _, chunks in self._stack:
            chunks.append(data)

    def handle_endtag(self, tag: str) -> None:
        if tag.lower() == "a" and self._stack:
            href, chunks = self._stack.pop()
            self.anchors.append((href, "".join(chunks)))

    def flush_unclosed(self) -> None:
        while self._stack:
            href, chunks = self._stack.pop()
            self.anchors.append((href, "".join(chunks)))


def _html_anchor_arrow_hits(html_text: str) -> tuple[int, list[str]]:
    """Return (anchor_count, violation_messages) for arrows inside <a> elements."""
    parser = _AnchorLinkExtractor()
    parser.feed(html_text)
    parser.close()
    parser.flush_unclosed()

    hits: list[str] = []
    for href, text in parser.anchors:
        match = _BANNED_ARROW_RE.search(text) or _BANNED_HTML_ARROW_ENTITY_RE.search(
            text
        )
        if match:
            hits.append(
                f"<a href={href!r}>{text.strip()!r}</a> matched {match.group(0)!r}"
            )
    return len(parser.anchors), hits


def _source_arrow_hits(text: str, *, is_css: bool = False) -> list[tuple[int, str]]:
    """Return (lineno, token) for banned arrow glyphs, entities, or escapes in source text."""
    patterns: list[re.Pattern[str]] = [
        _BANNED_ARROW_RE,
        _BANNED_HTML_ARROW_ENTITY_RE,
        _BANNED_UNICODE_ARROW_ESCAPE_RE,
    ]
    if is_css:
        patterns.append(_BANNED_CSS_ARROW_ESCAPE_RE)

    hits: list[tuple[int, str]] = []
    for lineno, line in enumerate(text.splitlines(), start=1):
        for pattern in patterns:
            for match in pattern.finditer(line):
                hits.append((lineno, match.group(0)))
    return hits


class TestLeanTrustworthinessInvariants(unittest.TestCase):
    def test_no_forbidden_tokens_across_brlaw(self) -> None:
        lean_files = [REPO_ROOT / "BrLaw.lean", *sorted(BRLAW_DIR.rglob("*.lean"))]
        self.assertGreater(len(lean_files), 1)
        violations: list[str] = []
        for lean_file in lean_files:
            content = lean_file.read_text(encoding="utf-8")
            for lineno, token in _find_forbidden_lean_tokens(content):
                rel = lean_file.relative_to(REPO_ROOT)
                violations.append(f"{rel}:{lineno}: forbidden token {token}")
        self.assertEqual(violations, [], "\n".join(violations))

    def test_stripper_ignores_comments_and_strings_and_catches_code(self) -> None:
        safe_lean = """
        -- sorry axiom admit native_decide @[implemented_by foo] @[extern "bar"]
        /-!
        Nested /- sorry axiom -/ block comment with admit and native_decide
        @[extern "baz"] @[implemented_by qux]
        -/
        def docStr : String := "sorry axiom admit native_decide @[extern] @[implemented_by]"
        def escapedInterp : String := s!"literal \\{admit} and sorry"
        def nestedStrInterp : String := s!"val={let s := "sorry"; s}"
        def primeId' : Nat := 1
        def quoteChar : Char := '\\''
        """
        self.assertEqual(_find_forbidden_lean_tokens(safe_lean), [])

        for token, snippet in (
            ("sorry", "theorem t : True := by sorry"),
            ("axiom", "axiom fake : False"),
            ("admit", "theorem t : True := by admit"),
            ("admit", 'def msg : String := s!"{(show Nat from by admit)}"'),
            (
                "admit",
                'def msg2 : String := s!"prefix {(let _ := { a := "sorry" }; by admit)} suffix"',
            ),
            ("native_decide", "theorem t : 1 = 1 := by native_decide"),
            ("@[implemented_by]", "@[implemented_by fastImpl] def f : Nat := 0"),
            ("@[extern]", '@[extern "c_fn"] opaque g : Nat -> Nat'),
            ("@[extern]", '@[\n  extern "c_fn"\n] opaque h : Nat -> Nat'),
        ):
            hits = _find_forbidden_lean_tokens(snippet)
            self.assertEqual(
                [label for _, label in hits],
                [token],
                f"Expected to catch {token} in {snippet!r}",
            )

    def test_all_achados_theorems_prove_by_decide_kernel(self) -> None:
        shard_files = sorted((BRLAW_DIR / "Achados").glob("*.lean"))
        self.assertGreater(len(shard_files), 0)
        theorem_count = 0
        violations: list[str] = []
        for shard in shard_files:
            content = shard.read_text(encoding="utf-8")
            extracted = _extract_theorems(content)
            direct_kernel = {
                name
                for _, name, proof in extracted
                if " ".join(proof.split()) == "by decide +kernel"
            }
            for lineno, name, proof in extracted:
                theorem_count += 1
                if not _is_valid_achados_proof(
                    proof,
                    theorem_name=name,
                    direct_kernel_theorems=direct_kernel,
                ):
                    rel = shard.relative_to(REPO_ROOT)
                    violations.append(f"{rel}:{lineno}: theorem {name} proof={proof!r}")
        self.assertGreater(theorem_count, 0)
        self.assertEqual(violations, [], "\n".join(violations[:20]))

    def test_achados_proof_checker_rejects_non_kernel_proofs(self) -> None:
        valid_src = """
theorem ok_direct : 1 = 1 := by decide +kernel
theorem ok_struct : P { a := 1, b := false } := by decide +kernel
private theorem ok_part : True :=
  BrLaw.Evidencia.escanearParte_sem_quebra (by decide +kernel) rfl (by decide)
theorem ok_chunked : True := by
  have hScan := chain
  exact BrLaw.Evidencia.duplicadoExtraidoConfere_of_partes hScan (by decide +kernel)
private theorem ok_cred_steps_hcat : True := by decide +kernel
private theorem ok_cred_steps_hauth : True := by decide +kernel
private theorem ok_cred_steps_hfonte : True := by decide +kernel
theorem ok_cred_steps : True :=
  BrLaw.Evidencia.creditoAdicionalPositivo_of_steps ok_cred_steps_hcat ok_cred_steps_hauth ok_cred_steps_hfonte
"""
        extracted = _extract_theorems(valid_src)
        self.assertEqual(len(extracted), 8)
        direct_kernel = {
            name
            for _, name, proof in extracted
            if " ".join(proof.split()) == "by decide +kernel"
        }
        for _, name, proof in extracted:
            self.assertTrue(
                _is_valid_achados_proof(
                    proof,
                    theorem_name=name,
                    direct_kernel_theorems=direct_kernel,
                ),
                f"{name} should pass",
            )

        for bad_proof in (
            "by decide",
            "by omega",
            "by simp",
            "by native_decide",
            "by sorry",
            "BrLaw.Evidencia.creditoAdicionalPositivo_of_steps (by sorry) (by sorry) (by sorry)",
            "BrLaw.Evidencia.creditoAdicionalPositivo_of_steps other_hcat other_hauth other_hfonte",
            "rfl",
            "",
        ):
            self.assertFalse(
                _is_valid_achados_proof(
                    bad_proof,
                    theorem_name="ok_cred_steps",
                    direct_kernel_theorems=direct_kernel,
                ),
                f"{bad_proof!r} must be rejected",
            )

        protected_shard = """
namespace BrLaw.Achados.Mcr
theorem conforming : 1 = 1 := by decide +kernel
protected theorem unchecked : True := by trivial
end BrLaw.Achados.Mcr
"""
        protected_extracted = _extract_theorems(protected_shard)
        self.assertEqual(
            [name for _, name, _ in protected_extracted], ["conforming", "unchecked"]
        )
        self.assertTrue(_is_valid_achados_proof(protected_extracted[0][2]))
        self.assertFalse(_is_valid_achados_proof(protected_extracted[1][2]))

    def _assert_city_results_match_lean_theorems(
        self,
        city_slug: str,
        module_prefix: str,
        resultados_dir: Path,
        achados_dir: Path,
    ) -> None:
        resumo = json.loads(
            (resultados_dir / "resumo.json").read_text(encoding="utf-8")
        )
        achados = json.loads(
            (resultados_dir / "achados.json").read_text(encoding="utf-8")
        )
        self.assertIsInstance(
            resumo, dict, f"{city_slug}: resumo.json must be a JSON object"
        )
        self.assertIsInstance(
            achados, list, f"{city_slug}: achados.json must be a JSON list"
        )
        total_achados = resumo.get("total_achados")
        self.assertTrue(
            isinstance(total_achados, int) and not isinstance(total_achados, bool),
            f"{city_slug}: resumo.json total_achados must be an int, got {total_achados!r}",
        )
        self.assertEqual(
            len(achados),
            total_achados,
            f"{city_slug}: len(achados.json)={len(achados)} != resumo.json total_achados={total_achados}",
        )

        city_theorems = _city_public_theorems(achados_dir, module_prefix)
        violations: list[str] = []
        for idx, row in enumerate(achados):
            if not isinstance(row, dict):
                violations.append(
                    f"{city_slug}[{idx}]: finding must be a JSON object, got {type(row).__name__}"
                )
                continue
            finding_id = row.get("id")
            label = (
                f"{city_slug}[{idx}] (id={finding_id!r})"
                if finding_id is not None
                else f"{city_slug}[{idx}]"
            )
            teorema = row.get("teorema")
            evidencia = row.get("evidencia")
            if not isinstance(teorema, str) or not teorema.strip():
                violations.append(
                    f"{label}: invalid teorema={teorema!r} (evidencia={evidencia!r})"
                )
            elif teorema not in city_theorems:
                violations.append(
                    f"{label}: teorema={teorema!r} not declared as a public theorem in "
                    f"{module_prefix} Lean shards (evidencia={evidencia!r})"
                )
            if evidencia != "kernel_verified":
                violations.append(
                    f"{label}: evidencia={evidencia!r} != 'kernel_verified' "
                    f"(teorema={teorema!r})"
                )
        if violations:
            preview = "\n".join(violations[:20])
            if len(violations) > 20:
                preview += f"\n... and {len(violations) - 20} more"
            self.fail(preview)

    def test_active_city_results_match_lean_theorems(self) -> None:
        active_cities = load_active_cities()
        self.assertGreater(len(active_cities), 0)
        achados_dir = BRLAW_DIR / "Achados"
        for city in active_cities:
            with self.subTest(city=city.slug):
                self._assert_city_results_match_lean_theorems(
                    city.slug,
                    city.lean_module_prefix,
                    city.resultados_dir(REPO_ROOT),
                    achados_dir,
                )

    def test_city_results_lean_parity_helper_rejects_drift(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            resultados_dir = root / "resultados" / "mcr"
            achados_dir = root / "BrLaw" / "Achados"
            resultados_dir.mkdir(parents=True)
            achados_dir.mkdir(parents=True)

            (achados_dir / "Mcr_sample.lean").write_text(
                "\n".join(
                    [
                        "namespace BrLaw.Achados.Mcr",
                        "-- theorem comment_thm : True := by decide +kernel",
                        "/-",
                        "theorem block_comment_thm : True := by decide +kernel",
                        "-/",
                        'def s : String := "\ntheorem string_thm : True := by decide +kernel\n"',
                        "private theorem priv_thm : True := by decide +kernel",
                        "protected theorem prot_thm : True := by decide +kernel",
                        "  theorem indent_thm : True := by decide +kernel",
                        "theorem thm_prefix_extra : True := by decide +kernel",
                        "theorem thm_ok : True := by decide +kernel",
                        "end BrLaw.Achados.Mcr",
                    ]
                )
                + "\n",
                encoding="utf-8",
            )
            (achados_dir / "McrFaixas.lean").write_text(
                "theorem faixa_only : True := by decide +kernel\n",
                encoding="utf-8",
            )
            (achados_dir / "Gua_sample.lean").write_text(
                "theorem other_city_thm : True := by decide +kernel\n",
                encoding="utf-8",
            )

            def write_results(resumo_obj: object, achados_obj: object) -> None:
                (resultados_dir / "resumo.json").write_text(
                    json.dumps(resumo_obj), encoding="utf-8"
                )
                (resultados_dir / "achados.json").write_text(
                    json.dumps(achados_obj), encoding="utf-8"
                )

            valid_row = {
                "id": "f-001",
                "teorema": "thm_ok",
                "evidencia": "kernel_verified",
            }
            write_results({"total_achados": 1}, [valid_row])
            self._assert_city_results_match_lean_theorems(
                "mcr", "Mcr", resultados_dir, achados_dir
            )

            with self.subTest("wrong_count"):
                write_results({"total_achados": 2}, [valid_row])
                with self.assertRaises(AssertionError) as ctx:
                    self._assert_city_results_match_lean_theorems(
                        "mcr", "Mcr", resultados_dir, achados_dir
                    )
                msg = str(ctx.exception)
                self.assertIn("mcr", msg)
                self.assertIn("len(achados.json)=1", msg)
                self.assertIn("total_achados=2", msg)

            with self.subTest("bool_total_achados"):
                write_results({"total_achados": True}, [valid_row])
                with self.assertRaises(AssertionError) as ctx:
                    self._assert_city_results_match_lean_theorems(
                        "mcr", "Mcr", resultados_dir, achados_dir
                    )
                self.assertIn("total_achados must be an int", str(ctx.exception))

            for bad_case, bad_teorema in (
                ("missing_theorem", "thm_missing"),
                ("other_city_theorem", "other_city_thm"),
                ("faixas_theorem", "faixa_only"),
                ("private_theorem", "priv_thm"),
                ("protected_theorem", "prot_thm"),
                ("indented_theorem", "indent_thm"),
                ("line_comment_theorem", "comment_thm"),
                ("block_comment_theorem", "block_comment_thm"),
                ("string_theorem", "string_thm"),
                ("prefix_only_theorem", "thm_prefix"),
                ("empty_theorem", ""),
                ("none_theorem", None),
            ):
                with self.subTest(bad_case=bad_case):
                    row = {
                        "id": f"id-{bad_case}",
                        "teorema": bad_teorema,
                        "evidencia": "kernel_verified",
                    }
                    write_results({"total_achados": 1}, [row])
                    with self.assertRaises(AssertionError) as ctx:
                        self._assert_city_results_match_lean_theorems(
                            "mcr", "Mcr", resultados_dir, achados_dir
                        )
                    msg = str(ctx.exception)
                    self.assertIn("mcr[0]", msg)
                    self.assertIn(f"id-{bad_case}", msg)
                    self.assertIn(repr(bad_teorema), msg)
                    self.assertIn("kernel_verified", msg)

            for bad_case, bad_evidencia in (
                ("structurally_checked", "structurally_checked"),
                ("missing_evidencia", None),
            ):
                with self.subTest(bad_case=bad_case):
                    row = {
                        "id": f"id-{bad_case}",
                        "teorema": "thm_ok",
                    }
                    if bad_evidencia is not None:
                        row["evidencia"] = bad_evidencia
                    write_results({"total_achados": 1}, [row])
                    with self.assertRaises(AssertionError) as ctx:
                        self._assert_city_results_match_lean_theorems(
                            "mcr", "Mcr", resultados_dir, achados_dir
                        )
                    msg = str(ctx.exception)
                    self.assertIn("mcr[0]", msg)
                    self.assertIn(f"id-{bad_case}", msg)
                    self.assertIn("thm_ok", msg)
                    self.assertIn(repr(bad_evidencia), msg)


def _extract_analyzer_categories(
    paths: list[Path], *, root: Path = REPO_ROOT
) -> tuple[set[str], list[str]]:
    categories: set[str] = set()
    violations: list[tuple[str, int, str]] = []
    for path in paths:
        rel = path.relative_to(root).as_posix()
        tree = ast.parse(path.read_text(encoding="utf-8"), filename=rel)
        for node in ast.walk(tree):
            if not isinstance(node, ast.Call):
                continue
            func = node.func
            is_achado = (isinstance(func, ast.Name) and func.id == "Achado") or (
                isinstance(func, ast.Attribute) and func.attr == "Achado"
            )
            cat_kw = next(
                (kw for kw in node.keywords if kw.arg == "categoria"),
                None,
            )
            if cat_kw is None:
                if is_achado:
                    violations.append(
                        (
                            rel,
                            node.lineno,
                            "Achado call missing explicit categoria keyword",
                        )
                    )
                continue
            if isinstance(cat_kw.value, ast.Constant) and isinstance(
                cat_kw.value.value, str
            ):
                categories.add(cat_kw.value.value)
            else:
                violations.append(
                    (
                        rel,
                        cat_kw.lineno,
                        f"categoria must be a string literal, got {ast.unparse(cat_kw.value)}",
                    )
                )
    violations.sort()
    return categories, [f"{rel}:{lineno}: {msg}" for rel, lineno, msg in violations]


class TestLeanStdlibAndUmbrellaInvariants(unittest.TestCase):
    def test_lake_manifest_has_no_external_packages(self) -> None:
        manifest = json.loads(
            (REPO_ROOT / "lake-manifest.json").read_text(encoding="utf-8")
        )
        self.assertEqual(manifest.get("packages"), [])

    def test_lakefile_has_no_external_requires(self) -> None:
        lakefile = tomllib.loads(
            (REPO_ROOT / "lakefile.toml").read_text(encoding="utf-8")
        )
        self.assertNotIn("require", lakefile)

    def _assert_umbrella_imports_all_children(
        self, umbrella_rel: str, subdir_rel: str, prefix: str
    ) -> None:
        umbrella_text = _strip_lean_comments_and_strings(
            (REPO_ROOT / umbrella_rel).read_text(encoding="utf-8")
        )
        imported = set(_IMPORT_RE.findall(umbrella_text))
        expected = {
            f"{prefix}.{child.stem}"
            for child in sorted((REPO_ROOT / subdir_rel).glob("*.lean"))
        }
        self.assertGreater(len(expected), 0)
        missing = sorted(expected - imported)
        self.assertEqual(
            missing,
            [],
            f"{umbrella_rel} is missing imports: {', '.join(missing)}",
        )

    def test_regras_umbrella_imports_all_families(self) -> None:
        self._assert_umbrella_imports_all_children(
            "BrLaw/Regras.lean", "BrLaw/Regras", "BrLaw.Regras"
        )

    def test_evidencia_umbrella_imports_all_families(self) -> None:
        self._assert_umbrella_imports_all_children(
            "BrLaw/Evidencia.lean", "BrLaw/Evidencia", "BrLaw.Evidencia"
        )

    def test_achados_umbrella_imports_all_shards(self) -> None:
        self._assert_umbrella_imports_all_children(
            "BrLaw/Achados.lean", "BrLaw/Achados", "BrLaw.Achados"
        )
        umbrella_text = _strip_lean_comments_and_strings(
            (REPO_ROOT / "BrLaw" / "Achados.lean").read_text(encoding="utf-8")
        )
        achados_imports = [
            mod.removeprefix("BrLaw.Achados.")
            for mod in _IMPORT_RE.findall(umbrella_text)
            if mod.startswith("BrLaw.Achados.")
        ]
        expected = sorted(p.stem for p in (BRLAW_DIR / "Achados").glob("*.lean"))
        self.assertEqual(achados_imports, expected)

    def test_city_scoped_lake_targets_roots_and_ci(self) -> None:
        active_cities = load_active_cities()
        self.assertGreater(len(active_cities), 0)

        lakefile = tomllib.loads(
            (REPO_ROOT / "lakefile.toml").read_text(encoding="utf-8")
        )
        self.assertEqual(lakefile.get("moreLeanArgs"), ["-M", "2048"])

        libs = {lib["name"]: lib for lib in lakefile.get("lean_lib", [])}
        self.assertIn("BrLawAchados", libs)
        self.assertEqual(libs["BrLawAchados"].get("roots"), ["BrLaw.Achados"])
        self.assertEqual(libs["BrLawAchados"].get("weakLeanArgs"), ["-j1"])

        all_flat = sorted(p.stem for p in (BRLAW_DIR / "Achados").glob("*.lean"))
        claimed: set[str] = set()
        ci_text = (REPO_ROOT / ".github" / "workflows" / "ci.yml").read_text(
            encoding="utf-8"
        )
        ci_build_targets: set[str] = set()
        for match in re.finditer(
            r"^\s*run:\s*lake\b[^\n]*\bbuild\s+([^\n#]+)", ci_text, re.M
        ):
            ci_build_targets.update(match.group(1).split())
        self.assertIn(
            "BrLawAchados",
            ci_build_targets,
            ".github/workflows/ci.yml must build BrLawAchados explicitly",
        )

        for city in active_cities:
            prefix = city.lean_module_prefix
            target = f"BrLawAchados{prefix}"
            root_stem = f"{prefix}Root"
            self.assertIn(target, libs, f"Missing lakefile.toml target {target}")
            self.assertEqual(libs[target].get("roots"), [f"BrLaw.Achados.{root_stem}"])
            self.assertEqual(libs[target].get("weakLeanArgs"), ["-j1"])
            self.assertIn(
                target,
                ci_build_targets,
                f".github/workflows/ci.yml must build {target} explicitly",
            )

            city_root = BRLAW_DIR / "Achados" / f"{root_stem}.lean"
            self.assertTrue(city_root.is_file(), f"Missing city root {city_root}")
            root_imports = _IMPORT_RE.findall(
                _strip_lean_comments_and_strings(city_root.read_text(encoding="utf-8"))
            )
            owned = [stem for stem in all_flat if is_city_lean_module(stem, prefix)]
            claimed.update(owned)
            expected_shards = sorted(
                f"BrLaw.Achados.{stem}" for stem in owned if stem != root_stem
            )
            self.assertGreater(len(expected_shards), 0)
            self.assertEqual(root_imports, expected_shards)

        orphans = sorted(set(all_flat) - claimed)
        self.assertEqual(
            orphans, [], f"Unowned BrLaw/Achados modules: {', '.join(orphans)}"
        )

    def test_achados_shards_respect_finding_bound(self) -> None:
        violations: list[str] = []
        for shard in sorted((BRLAW_DIR / "Achados").glob("*.lean")):
            if shard.stem.endswith("Root"):
                continue
            stripped = _strip_lean_comments_and_strings(
                shard.read_text(encoding="utf-8")
            )
            public_theorems = sum(
                1 for line in stripped.splitlines() if line.startswith("theorem ")
            )
            if public_theorems > 80:
                violations.append(
                    f"{shard.relative_to(REPO_ROOT)}: {public_theorems} theorems (> 80)"
                )
        self.assertEqual(violations, [], "\n".join(violations))

    def test_regras_and_evidencia_umbrellas_have_no_declarations(self) -> None:
        violations: list[str] = []
        for rel in ("BrLaw/Regras.lean", "BrLaw/Evidencia.lean"):
            stripped = _strip_lean_comments_and_strings(
                (REPO_ROOT / rel).read_text(encoding="utf-8")
            )
            for match in _UMBRELLA_FORBIDDEN_DECL_RE.finditer(stripped):
                lineno = stripped.count("\n", 0, match.start()) + 1
                violations.append(
                    f"{rel}:{lineno}: add definitions to a family file, not the umbrella ({match.group(0).strip()})"
                )
        self.assertEqual(violations, [], "\n".join(violations))

    def test_achados_shards_layout_namespaces_and_narrow_imports(self) -> None:
        achados_dir = BRLAW_DIR / "Achados"
        subdirs = sorted(
            str(p.relative_to(REPO_ROOT)) for p in achados_dir.iterdir() if p.is_dir()
        )
        self.assertEqual(
            subdirs, [], f"BrLaw/Achados must stay flat; found dirs: {subdirs}"
        )

        prefixes = [city.lean_module_prefix for city in load_active_cities()]
        umbrella_imports = {"BrLaw.Regras", "BrLaw.Evidencia", "BrLaw.Achados"}
        violations: list[str] = []
        for shard in sorted(achados_dir.glob("*.lean")):
            if shard.stem.endswith("Root"):
                continue
            rel = shard.relative_to(REPO_ROOT)
            stripped = _strip_lean_comments_and_strings(
                shard.read_text(encoding="utf-8")
            )
            owners = [p for p in prefixes if is_city_lean_module(shard.stem, p)]
            self.assertEqual(len(owners), 1, f"{rel}: expected 1 owner, got {owners}")
            prefix = owners[0]
            expected_ns = (
                f"BrLaw.Achados.{prefix}Faixas"
                if is_city_faixas_module(shard.stem, prefix)
                else f"BrLaw.Achados.{prefix}"
            )
            namespaces = _NAMESPACE_RE.findall(stripped)
            if namespaces != [expected_ns]:
                violations.append(
                    f"{rel}: expected namespace [{expected_ns}], got {namespaces}"
                )
            for dep in _IMPORT_RE.findall(stripped):
                if dep in umbrella_imports:
                    violations.append(f"{rel}: forbidden umbrella import {dep}")
        self.assertEqual(violations, [], "\n".join(violations[:20]))

    def test_no_direct_achados_shard_imports_outside_umbrellas(self) -> None:
        allowed = {
            BRLAW_DIR / "Achados.lean",
            *(BRLAW_DIR / "Achados").glob("*Root.lean"),
        }
        lean_files = [REPO_ROOT / "BrLaw.lean", *sorted(BRLAW_DIR.rglob("*.lean"))]
        violations: list[str] = []
        for path in lean_files:
            if path in allowed:
                continue
            stripped = _strip_lean_comments_and_strings(
                path.read_text(encoding="utf-8")
            )
            for dep in _IMPORT_RE.findall(stripped):
                if dep.startswith("BrLaw.Achados."):
                    violations.append(
                        f"{path.relative_to(REPO_ROOT)}: import BrLaw.Achados instead of {dep}"
                    )
        self.assertEqual(violations, [], "\n".join(violations))

    def test_gen_lean_family_mappings_exist(self) -> None:
        evidencia_families = {p.stem for p in (BRLAW_DIR / "Evidencia").glob("*.lean")}
        regras_families = {p.stem for p in (BRLAW_DIR / "Regras").glob("*.lean")}
        self.assertEqual(
            set(CATEGORY_HANDLERS),
            set(VERIFIED_CATEGORIES) | set(_RULE_ONLY_FAMILY),
            "Every CATEGORY_HANDLERS key must be mapped in _EVIDENCE_FAMILY or _RULE_ONLY_FAMILY",
        )
        for cat, family in _EVIDENCE_FAMILY.items():
            self.assertIn(
                family,
                evidencia_families,
                f"_EVIDENCE_FAMILY[{cat!r}] references missing BrLaw/Evidencia/{family}.lean",
            )
        for cat, family in _RULE_ONLY_FAMILY.items():
            self.assertIn(
                family,
                regras_families,
                f"_RULE_ONLY_FAMILY[{cat!r}] references missing BrLaw/Regras/{family}.lean",
            )

    def _assert_category_parity(
        self, registry_name: str, emitted: set[str], registry: set[str]
    ) -> None:
        missing = sorted(emitted - registry)
        extra = sorted(registry - emitted)
        self.assertEqual(
            emitted,
            registry,
            f"{registry_name} out of sync with scripts/analyzers/: "
            f"missing={missing}, extra={extra}",
        )

    def test_analyzer_category_parity(self) -> None:
        analyzer_files = sorted((REPO_ROOT / "scripts" / "analyzers").rglob("*.py"))
        self.assertTrue(
            analyzer_files, "Expected Python files under scripts/analyzers/"
        )
        emitted, violations = _extract_analyzer_categories(analyzer_files)
        self.assertEqual(violations, [], "\n".join(violations))
        self.assertTrue(emitted, "Expected emitted categoria literals in analyzers")

        grouped_ids: list[str] = []
        seen_labels: set[str] = set()
        for label, group_ids in CATEGORY_GROUPS:
            self.assertIsInstance(label, str)
            self.assertTrue(label.strip(), "CATEGORY_GROUPS label must be non-empty")
            self.assertNotIn(
                label, seen_labels, f"Duplicate CATEGORY_GROUPS label: {label!r}"
            )
            seen_labels.add(label)
            self.assertTrue(
                group_ids, f"CATEGORY_GROUPS[{label!r}] must contain at least one key"
            )
            grouped_ids.extend(group_ids)

        duplicates = sorted({cat for cat in grouped_ids if grouped_ids.count(cat) > 1})
        self.assertEqual(
            duplicates,
            [],
            f"CATEGORY_GROUPS assigns categories more than once: {duplicates}",
        )

        registries = (
            ("CATEGORY_HANDLERS", set(CATEGORY_HANDLERS)),
            (
                "_EVIDENCE_FAMILY | _RULE_ONLY_FAMILY | {'quorum_insuficiente'}",
                set(_EVIDENCE_FAMILY)
                | set(_RULE_ONLY_FAMILY)
                | {"quorum_insuficiente"},
            ),
            ("CATEGORY_META", set(CATEGORY_META)),
            ("CATEGORY_GROUPS", set(grouped_ids)),
        )
        for name, registry in registries:
            with self.subTest(registry=name):
                self._assert_category_parity(name, emitted, registry)

    def test_analyzer_category_parity_helpers_catch_drift_and_dynamic_calls(
        self,
    ) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            analyzers_dir = root / "scripts" / "analyzers"
            analyzers_dir.mkdir(parents=True)
            sample_b = analyzers_dir / "b.py"
            sample_a = analyzers_dir / "a.py"
            sample_b.write_text("Achado(categoria=dyn_b)\n", encoding="utf-8")
            sample_a.write_text(
                "\n".join(
                    [
                        'Achado(categoria="cat_a")',
                        'emit_finding(categoria="cat_b")',
                        "Achado(categoria=dynamic_cat)",
                        'Achado(categoria=f"dyn_{x}")',
                        "Achado(categoria=123)",
                        'Achado("positional_only")',
                        "mod.Achado(**kwargs)",
                        "emit_finding(categoria=other_dyn)",
                        "pass",
                        "Achado(categoria=line_ten_dyn)",
                    ]
                )
                + "\n",
                encoding="utf-8",
            )
            emitted, violations = _extract_analyzer_categories(
                [sample_b, sample_a], root=root
            )
            self.assertEqual(emitted, {"cat_a", "cat_b"})
            self.assertEqual(
                violations,
                [
                    "scripts/analyzers/a.py:3: categoria must be a string literal, got dynamic_cat",
                    "scripts/analyzers/a.py:4: categoria must be a string literal, got f'dyn_{x}'",
                    "scripts/analyzers/a.py:5: categoria must be a string literal, got 123",
                    "scripts/analyzers/a.py:6: Achado call missing explicit categoria keyword",
                    "scripts/analyzers/a.py:7: Achado call missing explicit categoria keyword",
                    "scripts/analyzers/a.py:8: categoria must be a string literal, got other_dyn",
                    "scripts/analyzers/a.py:10: categoria must be a string literal, got line_ten_dyn",
                    "scripts/analyzers/b.py:1: categoria must be a string literal, got dyn_b",
                ],
            )

        with self.assertRaises(AssertionError) as missing_ctx:
            self._assert_category_parity(
                "CATEGORY_HANDLERS",
                {"cat_a", "analyzer_only"},
                {"cat_a"},
            )
        self.assertIn("missing=['analyzer_only']", str(missing_ctx.exception))
        self.assertIn("extra=[]", str(missing_ctx.exception))

        with self.assertRaises(AssertionError) as extra_ctx:
            self._assert_category_parity(
                "CATEGORY_META",
                {"cat_a"},
                {"cat_a", "registry_only"},
            )
        self.assertIn("missing=[]", str(extra_ctx.exception))
        self.assertIn("extra=['registry_only']", str(extra_ctx.exception))

    def test_gen_lean_preserves_legacy_decoder_reexports(self) -> None:
        import scripts.analyze as analyze_mod
        import scripts.gen_lean as gen_lean_mod

        for name in (
            "decode_citation_strict",
            "decode_catalog_date_field_strict",
            "decode_repeal_clause_strict",
            "decode_device_citation_strict",
            "decode_delegation_clause_strict",
            "decode_sm_multiplier_bps_strict",
            "verify_duplicado_recorte_strict",
            "verify_salto_recorte_strict",
            "violates_lrf_art21",
        ):
            self.assertTrue(
                hasattr(gen_lean_mod, name),
                f"scripts.gen_lean missing re-export {name}",
            )
            self.assertIs(getattr(gen_lean_mod, name), getattr(analyze_mod, name))


_BINARY_SITE_SUFFIXES = frozenset({".png", ".jpg", ".jpeg", ".webp", ".ico"})


class TestDocsAndUiInvariants(unittest.TestCase):
    def test_readme_has_no_brlaw_product_branding(self) -> None:
        readme = (REPO_ROOT / "README.md").read_text(encoding="utf-8")
        title, _, body = readme.partition("\n")
        self.assertEqual(title, "# lean-brlaw")
        self.assertEqual(_readme_has_brlaw_branding(body), [])

    def test_site_templates_have_no_brlaw_branding(self) -> None:
        site_files = sorted(
            p
            for p in SITE_DIR.rglob("*")
            if p.is_file() and p.suffix.lower() not in _BINARY_SITE_SUFFIXES
        )
        self.assertGreater(len(site_files), 0)
        violations: list[str] = []
        for path in site_files:
            text = path.read_text(encoding="utf-8")
            if re.search(r"brlaw", text, flags=re.IGNORECASE):
                violations.append(str(path.relative_to(REPO_ROOT)))
        self.assertEqual(violations, [], f"Found BrLaw branding in: {violations}")

    def test_site_templates_and_readme_links_have_no_arrow_glyphs(self) -> None:
        site_files = sorted(
            p
            for p in SITE_DIR.rglob("*")
            if p.is_file() and p.suffix.lower() not in _BINARY_SITE_SUFFIXES
        )
        self.assertGreater(len(site_files), 0)
        violations: list[str] = []
        for path in [*site_files, *_SITE_GENERATOR_FILES]:
            text = path.read_text(encoding="utf-8")
            is_css = path.suffix.lower() == ".css"
            for lineno, token in _source_arrow_hits(text, is_css=is_css):
                rel = path.relative_to(REPO_ROOT)
                violations.append(f"{rel}:{lineno}: banned arrow token {token!r}")
        res = subprocess.run(
            ["git", "-C", str(REPO_ROOT), "ls-files", "-z", "--", "*.md"],
            check=True,
            capture_output=True,
            text=True,
        )
        tracked_md = sorted(entry for entry in res.stdout.split("\0") if entry)
        self.assertIn("README.md", tracked_md)
        for rel_md in tracked_md:
            md_path = REPO_ROOT / rel_md
            if not md_path.is_file():
                continue
            for link in _markdown_link_arrow_hits(md_path.read_text(encoding="utf-8")):
                violations.append(f"{rel_md}: banned arrow glyph in link {link}")
        self.assertEqual(violations, [], "\n".join(violations))

    def test_rendered_hub_and_city_site_links_have_no_arrows(self) -> None:
        active_cities = load_active_cities()
        self.assertGreater(len(active_cities), 0)
        sample_cities = [active_cities[0]]
        non_sapl = next((c for c in active_cities if not c.is_sapl_only), None)
        if non_sapl is not None and non_sapl.slug != sample_cities[0].slug:
            sample_cities.append(non_sapl)

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            hub_dir = root / "hub"
            empty_data = root / "empty-data"
            empty_data.mkdir()

            generate_hub(hub_dir, repo_root=REPO_ROOT)
            rendered_dirs: list[tuple[str, Path]] = [("hub", hub_dir)]
            for city in sample_cities:
                city_dir = root / city.slug
                generate_site(
                    city.resultados_dir(REPO_ROOT),
                    city_dir / "index.html",
                    data_dir=empty_data,
                    use_cache=False,
                    city=city,
                    repo_root=REPO_ROOT,
                )
                rendered_dirs.append((city.slug, city_dir))

            violations: list[str] = []
            for label, out_dir in rendered_dirs:
                html_files = sorted(out_dir.rglob("*.html"))
                self.assertGreater(len(html_files), 0, f"{label}: no HTML emitted")
                total_anchors = 0
                for html_path in html_files:
                    anchor_count, hits = _html_anchor_arrow_hits(
                        html_path.read_text(encoding="utf-8")
                    )
                    total_anchors += anchor_count
                    rel = html_path.relative_to(out_dir).as_posix()
                    for hit in hits:
                        violations.append(f"{label}/{rel}: {hit}")
                self.assertGreater(
                    total_anchors, 0, f"{label}: expected rendered <a> elements"
                )

                for asset_path in sorted((out_dir / "assets").glob("*")):
                    # data.js embeds verbatim OCR excerpts from municipal laws, not UI code.
                    if (
                        asset_path.name == "data.js"
                        or asset_path.suffix.lower()
                        not in {
                            ".css",
                            ".js",
                        }
                    ):
                        continue
                    is_css = asset_path.suffix.lower() == ".css"
                    rel = asset_path.relative_to(out_dir).as_posix()
                    for lineno, token in _source_arrow_hits(
                        asset_path.read_text(encoding="utf-8"), is_css=is_css
                    ):
                        violations.append(
                            f"{label}/{rel}:{lineno}: banned arrow token {token!r}"
                        )

            self.assertEqual(violations, [], "\n".join(violations))

    def test_branding_and_arrow_helpers_catch_violations(self) -> None:
        self.assertEqual(
            _readme_has_brlaw_branding("See `BrLaw/Quorum.lean` and `BrLaw.Regras`."),
            [],
        )
        self.assertEqual(_readme_has_brlaw_branding("# BrLaw Dashboard"), ["BrLaw"])
        self.assertEqual(_markdown_link_arrow_hits("[SAPL](https://example.com)"), [])
        self.assertEqual(
            _markdown_link_arrow_hits("[SAPL ↗](https://example.com)"),
            ["[SAPL ↗](https://example.com)"],
        )
        self.assertEqual(
            _markdown_link_arrow_hits("[Ver &rarr;](https://example.com)"),
            ["[Ver &rarr;](https://example.com)"],
        )

        clean_html = (
            '<a href="/x"><span>Ver achados</span></a>'
            "<p>A → B</p>"
            '<svg><marker id="hp-desktop-arrow"><path d="M0 0 L8 4 L0 8 Z"/></marker></svg>'
        )
        self.assertEqual(_html_anchor_arrow_hits(clean_html), (1, []))

        for bad_html in (
            '<a href="/x">Ver achados →</a>',
            '<a href="/x"><span>Abrir ↗</span></a>',
            '<a href="/x">Voltar &larr;</a>',
            '<a href="/x">Abrir &nearr;</a>',
            '<a href="/x">Próximo &#8594;</a>',
            '<a href="/x">Próximo &#x2192;</a>',
            '<a href="/x">Mais &raquo;</a>',
            '<a href="/x">Literal &amp;rarr;</a>',
        ):
            count, hits = _html_anchor_arrow_hits(bad_html)
            self.assertEqual(count, 1, bad_html)
            self.assertEqual(len(hits), 1, f"Expected violation in {bad_html!r}")

        self.assertEqual(
            _source_arrow_hits(r're.compile(r"\bbar\b")', is_css=False), []
        )
        self.assertEqual(
            _source_arrow_hits('.city-card-link::after { content: ""; }', is_css=True),
            [],
        )
        for is_css, snippet in (
            (True, 'a::after { content: "\\2192"; }'),
            (True, 'a::after { content: "\\2197"; }'),
            (True, 'a::after { content: "\\00bb"; }'),
            (True, 'a::after { content: "→"; }'),
            (False, 'const label = "SAPL \\u2197";'),
            (False, 'const label = "Ver \\u2192";'),
            (False, 'const html = "<a href=\\"/\\">Ver &rarr;</a>";'),
            (False, 'const html = "<a href=\\"/\\">SAPL &nearr;</a>";'),
        ):
            self.assertGreater(
                len(_source_arrow_hits(snippet, is_css=is_css)),
                0,
                f"Expected violation in {snippet!r}",
            )

    def test_generated_site_static_assets_are_not_git_tracked_in_docs(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out_dir = Path(tmp)
            write_site_static_assets(out_dir, aria_label="Test", slug="mcr")
            emitted = sorted(
                f"docs/{path.relative_to(out_dir).as_posix()}"
                for path in out_dir.rglob("*")
                if path.is_file()
            )
        self.assertGreater(len(emitted), 0)

        res = subprocess.run(
            ["git", "-C", str(REPO_ROOT), "ls-files", "-z", "--", "docs/"],
            check=True,
            capture_output=True,
            text=True,
        )
        tracked_docs = {entry for entry in res.stdout.split("\0") if entry}
        tracked_generated = sorted(path for path in emitted if path in tracked_docs)
        self.assertEqual(
            tracked_generated,
            [],
            f"Generated site static assets must not be tracked under docs/: {tracked_generated}",
        )

    def test_frontend_lint_is_shared_by_task_and_ci(self) -> None:
        helper_path = REPO_ROOT / "scripts" / "frontend-lint.sh"
        self.assertTrue(
            helper_path.is_file(),
            f"Missing shared frontend lint helper {helper_path.relative_to(REPO_ROOT)}",
        )

        taskfile_path = REPO_ROOT / "Taskfile.yaml"
        ci_path = REPO_ROOT / ".github" / "workflows" / "ci.yml"
        taskfile = taskfile_path.read_text(encoding="utf-8")
        ci_yml = ci_path.read_text(encoding="utf-8")

        lint_block = re.search(r"(?ms)^  lint:\n(.*?)(?=^  \S|\Z)", taskfile)
        self.assertIsNotNone(
            lint_block,
            f"Missing 'lint' task block in {taskfile_path.relative_to(REPO_ROOT)}",
        )
        assert lint_block is not None

        ci_frontend = re.search(
            r"(?m)^      - name: Lint and format check \(Frontend\)\n"
            r"        run: ([^\n]+)$",
            ci_yml,
        )
        self.assertIsNotNone(
            ci_frontend,
            f"Missing scalar 'Lint and format check (Frontend)' run command in "
            f"{ci_path.relative_to(REPO_ROOT)}",
        )
        assert ci_frontend is not None

        expected_cmd = "sh scripts/frontend-lint.sh --check"
        task_frontend_cmds = [
            match.group(1).strip()
            for match in re.finditer(
                r"(?m)^      - (sh scripts/frontend-lint\.sh(?:\s+[^\n]+)?)$",
                lint_block.group(1),
            )
        ]
        self.assertEqual(
            task_frontend_cmds,
            [expected_cmd],
            f"{taskfile_path.relative_to(REPO_ROOT)} lint task must invoke "
            f"{expected_cmd!r} once, found: {task_frontend_cmds}",
        )
        ci_cmd = ci_frontend.group(1).strip()
        self.assertEqual(
            ci_cmd,
            task_frontend_cmds[0],
            f"{ci_path.relative_to(REPO_ROOT)} Frontend lint step must match "
            f"Taskfile.yaml lint command ({task_frontend_cmds[0]!r}), got {ci_cmd!r}",
        )

    def test_city_flags_and_sources_provenance(self) -> None:
        registry = load_registry()
        known_slugs = {*registry.active, *registry.planned}
        sources_path = CITY_FLAGS_DIR / "SOURCES.md"
        self.assertTrue(sources_path.is_file(), f"Missing {sources_path}")
        sources_text = sources_path.read_text(encoding="utf-8")

        for city in registry.active_cities():
            resolve_flag_asset(city.slug, CITY_FLAGS_DIR, required=True)

        violations: list[str] = []
        for entry in sorted(CITY_FLAGS_DIR.iterdir()):
            if not entry.is_file() or entry.name == "SOURCES.md":
                continue
            if entry.suffix.lower() not in CITY_FLAG_EXTENSIONS:
                violations.append(f"Unexpected file in flags dir: {entry.name}")
                continue
            if entry.stem not in known_slugs:
                violations.append(f"Unregistered city flag asset: {entry.name}")
            if not re.search(
                rf"^- `{re.escape(entry.name)}`(?:\s|$)", sources_text, re.M
            ):
                violations.append(f"Missing SOURCES.md entry for flag: {entry.name}")

        self.assertEqual(violations, [], "\n".join(violations))

    def test_social_cards_are_valid_1200x630_pngs_for_known_slugs(self) -> None:
        registry = load_registry()
        allowed_stems = {"hub", *registry.active, *registry.planned}
        expected_size = (SITE_SOCIAL_IMAGE_WIDTH, SITE_SOCIAL_IMAGE_HEIGHT)

        for required in ("hub", registry.default_city):
            self.assertTrue(
                (SOCIAL_CARDS_DIR / f"{required}.png").is_file(),
                f"Missing required social card {required}.png",
            )

        violations: list[str] = []
        for entry in sorted(SOCIAL_CARDS_DIR.iterdir()):
            if not entry.is_file():
                continue
            if entry.suffix.lower() != ".png":
                violations.append(f"Non-PNG asset in social-cards/: {entry.name}")
                continue
            if entry.stem not in allowed_stems:
                violations.append(f"Unregistered social card slug: {entry.name}")
            raw = entry.read_bytes()
            if (
                len(raw) < 24
                or raw[:8] != b"\x89PNG\r\n\x1a\n"
                or raw[12:16] != b"IHDR"
            ):
                violations.append(f"Invalid PNG header: {entry.name}")
                continue
            size = struct.unpack(">II", raw[16:24])
            if size != expected_size:
                violations.append(
                    f"{entry.name}: dimensions {size[0]}x{size[1]} != "
                    f"{expected_size[0]}x{expected_size[1]}"
                )

        self.assertEqual(violations, [], "\n".join(violations))


if __name__ == "__main__":
    unittest.main()
