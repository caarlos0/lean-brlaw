"""Detectors for LRF arts. 14, 14-A, 21, and 44."""

from __future__ import annotations

import re
from dataclasses import dataclass

from scripts.analyze import (
    LC173_EFFECTIVE_DATE,
    LC224_EFFECTIVE_DATE,
    LRF_EFFECTIVE_DATE,
    STRICT_MONTHS_PT,
    Achado,
    LrfArt21Verdict,
    catalog_field_evidence,
    decode_brl_value_strict,
    decode_catalog_date_field_strict,
    decode_sanction_date_strict,
    decode_written_date_dia_strict,
    evaluate_lrf_art21,
    is_sanction_formula_strict,
    municipal_executive_mandate,
    text_span_evidence,
    violates_lrf_art21,
)
from scripts.parse_norma import ParsedNorma, TextSpan
from scripts.sources.sapl import NormaMeta
from scripts.text_utils import fold_latin1_lower, is_valid_ymd, normalize_ascii

_SANCTION_FORMULA_RE = re.compile(
    r"\b(?:sanciono\s+e\s+promulgo\s+a|sanciona\s+e\s+promulga\s+a|sanciono(?:\s+a)?|promulgo(?:\s+a)?)\s+seguinte\s+lei\b",
    re.IGNORECASE,
)
_ENACTING_FORMULA_ACTOR_RE = re.compile(
    r"(?:"
    r"(?:eu,\s*)?(?:prefeit[oa]|governador(?:a)?|presidente\s+da\s+c[âa]mara(?:\s+municipal)?|mesa(?:\s+diretora)?\s+da\s+c[âa]mara(?:\s+municipal)?)"
    r"[^.\n;:]{0,80}?\b(?:sanciono\s+e\s+promulgo\s+a|sanciona\s+e\s+promulga\s+a|sanciono(?:\s+a)?|promulgo(?:\s+a)?|promulga\s+a)\s+seguinte\s+lei"
    r"|\b(?:sanciono\s+e\s+promulgo\s+a|sanciona\s+e\s+promulga\s+a|sanciono(?:\s+a)?)\s+seguinte\s+lei"
    r")\b",
    re.IGNORECASE,
)
_CAREER_SEP_CHARS = ',;:.()"|-–—'
_FORMULA_PUNCT_CHARS = ",;:.()"
_CAREER_NEG_COST_TOKENS = frozenset(
    {
        "reducao",
        "reduz",
        "reduzida",
        "reduzido",
        "reduzidas",
        "reduzidos",
        "diminuicao",
        "diminui",
        "economia",
        "economiza",
        "contencao",
    }
)
_CAREER_NEG_COST_SEQS: tuple[tuple[str, ...], ...] = (
    ("sem", "aumento", "de", "despesa"),
    ("sem", "aumento", "da", "despesa"),
    ("sem", "acrescimo", "de", "despesa"),
    ("sem", "acrescimo", "da", "despesa"),
    ("sem", "impacto", "financeiro"),
    ("sem", "impacto", "orcamentario"),
    ("sem", "onus"),
)
_CAREER_COST_CUE_SEQS: tuple[tuple[str, ...], ...] = (
    ("aumento", "de", "despesa"),
    ("aumento", "da", "despesa"),
    ("aumento", "mensal"),
    ("aumento", "anual"),
    ("acrescimo", "de", "despesa"),
    ("acrescimo", "da", "despesa"),
    ("acrescimo", "mensal"),
    ("acrescimo", "anual"),
    ("elevacao", "de", "despesa"),
    ("elevacao", "da", "despesa"),
    ("impacto", "financeiro"),
    ("impacto", "orcamentario"),
    ("impacto", "orcamentario-financeiro"),
    ("impacto", "na", "folha"),
    ("impacto", "de", "pessoal"),
)
_CAREER_ARTICLE_HEADER_RE = re.compile(r"([0-9]{1,4})(?:[º°o]\.?|\.)?")
_DRAFT_OR_REJECTED_HEADER_RE = re.compile(
    r"\b(?:projeto\s+de\s+lei|substitutivo|vetado|rejeitado|arquivado)\b",
    re.IGNORECASE,
)
_CAREER_PLAN_SEQS: tuple[tuple[str, ...], ...] = (
    ("plano", "de", "carreira"),
    ("plano", "de", "carreiras"),
    ("reestruturacao", "de", "carreira"),
    ("reestruturacao", "de", "carreiras"),
    ("reestruturacao", "da", "carreira"),
    ("reestruturacao", "do", "plano"),
    ("tabela", "de", "vencimentos"),
    ("tabelas", "de", "vencimentos"),
    ("escala", "de", "vencimentos"),
    ("reajuste", "de", "vencimentos"),
    ("reajuste", "dos", "vencimentos"),
    ("alteracao", "de", "vencimentos"),
    ("alteracao", "dos", "vencimentos"),
)
_CAREER_GRADE_MARKERS = frozenset(
    {"nivel", "classe", "referencia", "padrao", "grau", "faixa", "simbolo"}
)
_CAREER_GRADE_STOPWORDS = frozenset(
    {
        "de",
        "da",
        "do",
        "e",
        "com",
        "para",
        "carga",
        "horaria",
        "horas",
        "hora",
        "semanais",
    }
)
_CAREER_WORKLOAD_UNITS = frozenset({"h", "hs", "h/s", "h/sem", "hora", "horas"})
_CAREER_META_CONNECTORS = frozenset(
    {
        "carga",
        "horaria",
        "jornada",
        "de",
        "da",
        "do",
        "com",
        "semanais",
        "semanal",
        "por",
        "semana",
        "passa",
        "a",
        "ser",
        "no",
        "valor",
        "vencimento",
        "basico",
        "base",
        "mensal",
        "fixado",
        "reajustado",
        "em",
        "para",
    }
)
_CAREER_CARGO_PREFIX_STOPWORDS = frozenset(
    {
        "o",
        "a",
        "os",
        "as",
        "vencimento",
        "salario",
        "remuneracao",
        "basico",
        "base",
        "mensal",
        "do",
        "da",
        "dos",
        "das",
        "de",
        "cargo",
        "carreira",
        "funcao",
        "emprego",
        "publico",
        "publica",
        "efetivo",
        "efetiva",
        "para",
        "ao",
        "fica",
        "fixado",
        "alterado",
        "reajustado",
    }
)
_CAREER_FORBIDDEN_ROW_TOKENS = frozenset(
    {
        "subsidio",
        "subsidios",
        "prefeito",
        "vice-prefeito",
        "vereador",
        "vereadores",
        "vaga",
        "vagas",
        "sem",
    }
)
_CAREER_POLITICAL_ROLES: frozenset[tuple[str, ...]] = frozenset(
    {
        ("secretario", "municipal"),
        ("secretarios", "municipais"),
        ("procurador", "geral"),
        ("vice", "prefeito"),
    }
)


@dataclass(frozen=True)
class CareerPayIdentity:
    cargo: str
    nivel: str
    carga_horaria_semanal: int


def _career_tokens(text: str) -> list[str]:
    out: list[str] = []
    for raw in text.split():
        tok = normalize_ascii(raw).strip(_CAREER_SEP_CHARS)
        if tok:
            out.append(tok)
    return out


def decode_lrf_enacting_formula_actor(text: str) -> tuple[str, str] | None:
    """Mirror BrLaw.Evidencia.decodificarFormulaAgenteLrf."""
    toks = [
        tok
        for raw in text.split()
        if (tok := normalize_ascii(raw).strip(_FORMULA_PUNCT_CHARS))
    ]
    if not toks or len(toks) > 24:
        return None
    sanction_suffixes = (
        ["sanciono", "a", "seguinte", "lei"],
        ["sanciono", "seguinte", "lei"],
        ["sanciono", "e", "promulgo", "a", "seguinte", "lei"],
        ["sanciona", "e", "promulga", "a", "seguinte", "lei"],
    )
    if toks in sanction_suffixes:
        return "chefe_executivo", "sancao"
    if any(
        len(toks) >= len(suf) and toks[-len(suf) :] == suf for suf in sanction_suffixes
    ):
        if any(
            t in ("prefeito", "prefeita", "governador", "governadora") for t in toks
        ):
            return "chefe_executivo", "sancao"
        return None
    promulg_suffixes = (
        ["promulgo", "a", "seguinte", "lei"],
        ["promulgo", "seguinte", "lei"],
        ["promulga", "a", "seguinte", "lei"],
    )
    if any(
        len(toks) >= len(suf) and toks[-len(suf) :] == suf for suf in promulg_suffixes
    ):
        tem_exec = any(
            t in ("prefeito", "prefeita", "governador", "governadora") for t in toks
        )
        tem_mesa = ("presidente" in toks and "camara" in toks) or (
            "mesa" in toks
            and any(t in toks for t in ("camara", "diretora", "legislativa"))
        )
        if tem_exec and not tem_mesa:
            return "chefe_executivo", "promulgacao"
        if tem_mesa and not tem_exec:
            return "mesa_legislativo", "promulgacao"
        return None
    return None


def _has_career_neg_cost(toks: list[str]) -> bool:
    return any(t in _CAREER_NEG_COST_TOKENS for t in toks) or _has_any_seq(
        _CAREER_NEG_COST_SEQS, toks
    )


def _is_career_article_header(token: str) -> bool:
    m = _CAREER_ARTICLE_HEADER_RE.fullmatch(token)
    return m is not None and int(m[1]) > 0


def is_lrf_career_plan_clause(text: str) -> bool:
    """Mirror BrLaw.Evidencia.decodificarClausulaPlanoCarreiraLrf."""
    if not text or len(text) > 384:
        return False
    toks = _career_tokens(text)
    if any(
        t
        in (
            "subsidio",
            "subsidios",
            "prefeito",
            "vice-prefeito",
            "vereador",
            "vereadores",
            "legislatura",
        )
        for t in toks
    ):
        return False
    if _has_career_neg_cost(toks):
        return False
    tem_vaga = "vaga" in toks or "vagas" in toks
    tem_criacao_vaga = tem_vaga and any(
        t
        in (
            "cria",
            "criam",
            "criacao",
            "amplia",
            "ampliacao",
            "acresce",
            "acrescenta",
            "aumenta",
        )
        for t in toks
    )
    tem_sinal_remun = any(
        t
        in (
            "reajuste",
            "reajusta",
            "reajustados",
            "reajustadas",
            "majora",
            "majoracao",
            "eleva",
        )
        for t in toks
    ) or _has_any_seq(
        (
            ("alteracao", "de", "vencimentos"),
            ("alteracao", "dos", "vencimentos"),
            ("aumento", "de", "vencimentos"),
            ("aumento", "dos", "vencimentos"),
            ("altera", "a", "tabela"),
            ("alteracao", "da", "tabela"),
            ("nova", "tabela"),
        ),
        toks,
    )
    if tem_criacao_vaga and not tem_sinal_remun:
        return False
    return _has_any_seq(_CAREER_PLAN_SEQS, toks) or (
        _has_seq(("plano", "de", "cargos"), toks)
        and any(
            t in ("carreira", "carreiras", "vencimentos", "remuneracao", "salarios")
            for t in toks
        )
    )


def _strip_trailing_value_punct(tok: str) -> str:
    if tok and tok[-1] in ".;,":
        return tok[:-1]
    return tok


def _extract_unique_brl_value_raw(text: str) -> int | None:
    raw_toks = text.split()
    found: list[int] = []
    i = 0
    while i < len(raw_toks):
        tok = raw_toks[i]
        if tok == "R$" and i + 1 < len(raw_toks):
            val = decode_brl_value_strict(
                f"R$ {_strip_trailing_value_punct(raw_toks[i + 1])}"
            )
            if val is None:
                return None
            found.append(val)
            i += 2
            continue
        if tok.startswith("R$"):
            val = decode_brl_value_strict(_strip_trailing_value_punct(tok))
            if val is None:
                return None
            found.append(val)
        i += 1
    return found[0] if len(found) == 1 else None


def _has_zero_stated_cost_clause(text: str) -> bool:
    """Detect explicit R$ 0,00 or cost reduction in a clause (defeats fallback comparison)."""
    if not text or len(text) > 384:
        return False
    toks = _career_tokens(text)
    if _has_career_neg_cost(toks):
        return True
    if _has_any_seq(_CAREER_COST_CUE_SEQS, toks):
        val = _extract_unique_brl_value_raw(text)
        if val == 0:
            return True
    return False


def decode_lrf_stated_cost_increase(text: str) -> int | None:
    """Mirror BrLaw.Evidencia.decodificarCustoDeclaradoLrf."""
    if not text or len(text) > 384:
        return None
    toks = _career_tokens(text)
    if _has_career_neg_cost(toks):
        return None
    if not _has_any_seq(_CAREER_COST_CUE_SEQS, toks):
        return None
    val = _extract_unique_brl_value_raw(text)
    return val if val is not None and val > 0 else None


def _split_prefix_and_final_brl(raw_toks: list[str]) -> tuple[list[str], int] | None:
    if not raw_toks:
        return None
    if len(raw_toks) >= 2 and raw_toks[-2] == "R$":
        prefix = raw_toks[:-2]
        val = decode_brl_value_strict(f"R$ {_strip_trailing_value_punct(raw_toks[-1])}")
    elif raw_toks[-1].startswith("R$"):
        prefix = raw_toks[:-1]
        val = decode_brl_value_strict(_strip_trailing_value_punct(raw_toks[-1]))
    else:
        return None
    if val is None:
        return None
    if any(t == "R$" or t.startswith("R$") for t in prefix):
        return None
    return prefix, val


def _consume_career_workload(toks: list[str], idx: int) -> tuple[int, int] | None:
    tok = toks[idx]
    digits = ""
    pos = 0
    while pos < len(tok) and tok[pos].isascii() and tok[pos].isdigit():
        digits += tok[pos]
        pos += 1
    suffix = tok[pos:]
    if digits and len(digits) <= 2 and suffix in _CAREER_WORKLOAD_UNITS:
        n = int(digits)
        if 1 <= n <= 60:
            nxt = idx + 1
            if nxt < len(toks) and toks[nxt] in ("semanais", "semanal"):
                nxt += 1
            return n, nxt
        return None
    if (
        tok.isascii()
        and tok.isdigit()
        and 1 <= len(tok) <= 2
        and idx + 1 < len(toks)
        and toks[idx + 1] in _CAREER_WORKLOAD_UNITS
    ):
        n = int(tok)
        if 1 <= n <= 60:
            nxt = idx + 2
            if nxt < len(toks) and toks[nxt] in ("semanais", "semanal"):
                nxt += 1
            return n, nxt
    return None


def decode_lrf_career_pay_entry(text: str) -> tuple[CareerPayIdentity, int] | None:
    """Mirror BrLaw.Evidencia.decodificarItemRemuneratorioLrf."""
    if not text or len(text) > 256 or "\n" in text:
        return None
    split = _split_prefix_and_final_brl(text.split())
    if split is None:
        return None
    prefix_raw, valor = split
    if valor <= 0:
        return None
    toks = [
        tok
        for raw in prefix_raw
        if (tok := normalize_ascii(raw).strip(_CAREER_SEP_CHARS))
    ]
    if any(t in _CAREER_FORBIDDEN_ROW_TOKENS for t in toks):
        return None

    em_meta = False
    cargo_toks: list[str] = []
    nivel: str | None = None
    carga: int | None = None
    i = 0
    while i < len(toks):
        t = toks[i]
        if t in _CAREER_GRADE_MARKERS:
            if nivel is not None or i + 1 >= len(toks):
                return None
            code = toks[i + 1]
            if (
                not code
                or len(code) > 12
                or code in _CAREER_GRADE_STOPWORDS
                or not all(
                    (c.isascii() and (c.isdigit() or ("a" <= c <= "z"))) or c == "-"
                    for c in code
                )
            ):
                return None
            nivel = f"{t}:{code}"
            em_meta = True
            i += 2
            continue
        wk = _consume_career_workload(toks, i)
        if wk is not None:
            if carga is not None:
                return None
            carga, i = wk
            em_meta = True
            continue
        if i + 1 < len(toks) and (
            (t == "carga" and toks[i + 1] == "horaria")
            or (t == "jornada" and toks[i + 1] == "de")
        ):
            em_meta = True
            i += 1
            continue
        if em_meta:
            if t in _CAREER_META_CONNECTORS:
                i += 1
                continue
            return None
        cargo_toks.append(t)
        i += 1

    if nivel is None or carga is None:
        return None
    if (
        len(cargo_toks) >= 2
        and cargo_toks[0] in ("art", "artigo")
        and _is_career_article_header(cargo_toks[1])
    ):
        cargo_toks = cargo_toks[2:]
    while cargo_toks and cargo_toks[0] in _CAREER_CARGO_PREFIX_STOPWORDS:
        cargo_toks = cargo_toks[1:]
    if not cargo_toks or tuple(cargo_toks) in _CAREER_POLITICAL_ROLES:
        return None
    return (
        CareerPayIdentity(
            cargo=" ".join(cargo_toks),
            nivel=nivel,
            carga_horaria_semanal=carga,
        ),
        valor,
    )


def decode_lrf_installment_date_clause(text: str) -> int | None:
    """Mirror BrLaw.Evidencia.decodificarDataParcelaLrf."""
    if not text or len(text) > 256:
        return None
    toks = _career_tokens(text)
    if any(t in ("publicacao", "publicada", "publicado") for t in toks):
        return None
    tem_gatilho = any(
        t
        in (
            "parcela",
            "parcelas",
            "etapa",
            "etapas",
            "efeito",
            "efeitos",
            "vigor",
            "reajuste",
            "vencimento",
            "vencimentos",
            "remuneracao",
            "implementada",
            "implementado",
            "implementadas",
            "implementados",
            "implementacao",
            "implantacao",
        )
        for t in toks
    )
    if not tem_gatilho:
        return None
    return _extract_unique_lrf_date(_lrf_raw_tokens(text), reject_ate=True)


_BRL_VALUE_RE = re.compile(r"R\$\s*\d{1,3}(?:\.\d{3})*,\d{2}")
_WRITTEN_DATE_RE = re.compile(
    r"\b\d{1,2}\s*[º°]?\s+de\s+(?:janeiro|fevereiro|mar[çc]o|abril|maio|junho|julho|agosto|setembro|outubro|novembro|dezembro)\s+de\s+\d{4}\b",
    re.IGNORECASE,
)
_SIGNATURE_DATE_RE = re.compile(
    r"(?:,\s*|(?:Paran[áa]|Rondon|Gabinete|Prefeito|Prefeitura|Pa[çc]o|C[âa]mara)\s+)em\s+(\d{1,2})\s*[º°]?\s+de\s+([A-Za-zÀ-ÿ]+)\s+de\s+([0-9A-Za-z]{4})\b",
    re.IGNORECASE,
)
_SUBSIDY_LAW_RE = re.compile(r"\bsubs[íi]dios?\b", re.IGNORECASE)
_SUBSIDY_FIX_RE = re.compile(
    r"\b(?:fixa(?:do)?|define|estabelece|disp[õo]e\s+sobre\s+(?:a\s+fixa[çc][ãa]o\s+d)?os?\s+subs[íi]dios?)\b",
    re.IGNORECASE,
)
_EFFECT_CUE_RE = re.compile(
    r"(?:efeitos?(?:\s+financeiros)?|vigor(?:\s+a\s+partir)?|a\s+partir\s+de|a\s+contar\s+de|quadri[êe]nio|legislatura)",
    re.IGNORECASE,
)
_ROLE_PRIORITY: tuple[str, ...] = (
    "prefeito",
    "vereador",
    "secretario",
    "vice_prefeito",
)
_ROLE_LABELS: dict[str, str] = {
    "prefeito": "Prefeito",
    "vice_prefeito": "Vice-Prefeito",
    "secretario": "Secretários Municipais / PGM",
    "vereador": "Vereadores",
}
_ROLE_PATTERNS: tuple[tuple[str, re.Pattern[str]], ...] = (
    (
        "vice_prefeito",
        re.compile(r"\bvice[- ]prefeito(?:\s+municipal)?\b", re.IGNORECASE),
    ),
    (
        "prefeito",
        re.compile(r"(?<!vice-)(?<!vice )\bprefeito(?:\s+municipal)?\b", re.IGNORECASE),
    ),
    (
        "secretario",
        re.compile(
            r"\b(?:secret[áa]rios?\s+municipa(?:l|is)|procurador[- ]geral(?:\s+do\s+munic[íi]pio)?)\b",
            re.IGNORECASE,
        ),
    ),
    ("vereador", re.compile(r"\bvereador(?:es)?\b", re.IGNORECASE)),
)
_PRESIDENTE_CAMARA_RE = re.compile(
    r"\bpresidente\s+da\s+c[âa]mara\b|\bvereador\s+presidente\b|\bexerc[íi]cio\s+da\s+presid[êe]ncia\b",
    re.IGNORECASE,
)


@dataclass(frozen=True)
class _SubsidyRoleEntry:
    role: str
    valor: int
    span: TextSpan


@dataclass(frozen=True)
class _SubsidyLawFacts:
    meta: NormaMeta
    parsed: ParsedNorma
    data_sancao: int
    sanction_span: TextSpan
    data_eficacia: int
    eficacia_span: TextSpan | None
    roles: dict[str, _SubsidyRoleEntry]


def _signature_date_matches_catalog(text: str, data_sancao: int) -> bool:
    """Reject norms whose internal signature date cleanly contradicts SAPL `/data`."""
    s_ano, s_mes, s_dia = (
        data_sancao // 10000,
        (data_sancao // 100) % 100,
        data_sancao % 100,
    )
    tail_start = max(0, len(text) - 1200)
    matches = list(_SIGNATURE_DATE_RE.finditer(text, tail_start))
    if not matches:
        return True
    m = matches[-1]
    dia = int(m.group(1))
    mes = STRICT_MONTHS_PT.get(normalize_ascii(m.group(2)))
    raw_year = m.group(3)
    if mes is None:
        return True
    if raw_year.isascii() and raw_year.isdigit():
        ano = int(raw_year)
        if is_valid_ymd(ano, mes, dia):
            return (ano * 10000 + mes * 100 + dia) == data_sancao
        return True
    # OCR-glitched 4-character year (e.g. `Q020` for `2020`): require exact day/month and >=3/4 year chars.
    target_year = f"{s_ano:04d}"
    matched_chars = sum(
        1 for a, b in zip(raw_year, target_year, strict=False) if a == b
    )
    return dia == s_dia and mes == s_mes and matched_chars >= 3


def _infer_subsidy_role(context_before: str) -> str | None:
    """Identify the closest political-agent role immediately preceding a BRL value."""
    best_role: str | None = None
    best_pos = -1
    for role, pat in _ROLE_PATTERNS:
        for m in pat.finditer(context_before):
            if m.end() > best_pos:
                best_pos = m.end()
                best_role = role
    if best_role == "vereador":
        for pm in _PRESIDENTE_CAMARA_RE.finditer(context_before):
            if pm.end() >= best_pos:
                return None
    return best_role


def _extract_subsidy_law_facts(
    meta: NormaMeta,
    parsed: ParsedNorma,
) -> _SubsidyLawFacts | None:
    """Extract strictly verified subsidy facts from a sanctioned LO/LC norm."""
    if meta.tipo_sigla not in ("LO", "LC"):
        return None
    text = parsed._source_text
    if not text or not parsed.source_sha256:
        return None
    if not meta.data:
        return None
    data_ev = catalog_field_evidence(meta, "data", "data_norma")
    data_sancao = decode_sanction_date_strict(data_ev.trecho_exato)
    if data_sancao is None:
        return None

    sanction_match = _SANCTION_FORMULA_RE.search(text)
    if sanction_match is None:
        return None
    sanction_span = parsed.slice_span(sanction_match.start(), sanction_match.end())
    if sanction_span is None or not is_sanction_formula_strict(
        sanction_span.trecho_exato
    ):
        return None

    if not _signature_date_matches_catalog(text, data_sancao):
        return None

    head = f"{meta.ementa}\n{text[:1500]}"
    if not (_SUBSIDY_LAW_RE.search(head) and _SUBSIDY_FIX_RE.search(head)):
        return None

    body_start = sanction_match.end()
    roles: dict[str, _SubsidyRoleEntry] = {}
    for m in _BRL_VALUE_RE.finditer(text, body_start):
        val_span = parsed.slice_span(m.start(), m.end())
        if val_span is None:
            continue
        val = decode_brl_value_strict(val_span.trecho_exato)
        if val is None or val <= 0:
            continue
        ctx_start = max(body_start, m.start() - 260)
        ctx = text[ctx_start : m.start()]
        role = _infer_subsidy_role(ctx)
        if role is None:
            # Fallback to ementa when Art. 1º fixes a single role's subsidy without repeating the noun.
            role = _infer_subsidy_role(meta.ementa or "")
        if role is not None and role not in roles:
            roles[role] = _SubsidyRoleEntry(role=role, valor=val, span=val_span)

    if not roles:
        return None

    data_eficacia = 0
    eficacia_span: TextSpan | None = None
    best_eff_priority = -1
    for dm in _WRITTEN_DATE_RE.finditer(text, body_start):
        d_span = parsed.slice_span(dm.start(), dm.end())
        if d_span is None:
            continue
        d_int = decode_written_date_dia_strict(d_span.trecho_exato)
        if d_int is None or d_int < data_sancao:
            continue
        window = text[max(body_start, dm.start() - 160) : min(len(text), dm.end() + 80)]
        if not _EFFECT_CUE_RE.search(window):
            continue
        priority = (
            2
            if re.search(
                r"efeitos?|a\s+partir\s+de|a\s+contar\s+de", window, re.IGNORECASE
            )
            else 1
        )
        if priority > best_eff_priority or (
            priority == best_eff_priority and d_int > data_eficacia
        ):
            best_eff_priority = priority
            data_eficacia = d_int
            eficacia_span = d_span

    return _SubsidyLawFacts(
        meta=meta,
        parsed=parsed,
        data_sancao=data_sancao,
        sanction_span=sanction_span,
        data_eficacia=data_eficacia,
        eficacia_span=eficacia_span,
        roles=roles,
    )


def _format_brl(centavos: int) -> str:
    reais, cents = divmod(centavos, 100)
    return f"R$ {reais:,}".replace(",", ".") + f",{cents:02d}"


def _format_dia(d: int) -> str:
    return f"{d % 100:02d}/{(d // 100) % 100:02d}/{d // 10000:04d}"


def analyze_despesa_pessoal_periodo_eleitoral_lrf(
    catalog: list[NormaMeta],
    parsed_by_urn: dict[str, ParsedNorma],
) -> list[Achado]:
    """Detect electoral-period / post-mandate personnel-expense increases violating LRF art. 21, II–IV."""
    extracted: list[_SubsidyLawFacts] = []
    for meta in catalog:
        parsed = parsed_by_urn.get(meta.urn)
        if parsed is None:
            continue
        facts = _extract_subsidy_law_facts(meta, parsed)
        if facts is not None:
            extracted.append(facts)

    extracted.sort(
        key=lambda f: (f.data_sancao, f.meta.ano, f.meta.numero, f.meta.source_id)
    )
    latest_by_role: dict[str, tuple[_SubsidyLawFacts, _SubsidyRoleEntry]] = {}
    findings: list[Achado] = []

    for cur in extracted:
        matched_violations: list[
            tuple[
                str, _SubsidyRoleEntry, _SubsidyLawFacts, _SubsidyRoleEntry, bool, bool
            ]
        ] = []
        if cur.data_sancao >= LRF_EFFECTIVE_DATE:
            for role in _ROLE_PRIORITY:
                cur_entry = cur.roles.get(role)
                prev_pair = latest_by_role.get(role)
                if cur_entry is None or prev_pair is None:
                    continue
                prev_law, prev_entry = prev_pair
                if (
                    prev_law.meta.urn == cur.meta.urn
                    or prev_law.data_sancao >= cur.data_sancao
                ):
                    continue
                viola_ii, viola_iii_iv = violates_lrf_art21(
                    cur.data_sancao,
                    cur.data_eficacia,
                    prev_entry.valor,
                    cur_entry.valor,
                )
                if viola_ii or viola_iii_iv:
                    matched_violations.append(
                        (role, cur_entry, prev_law, prev_entry, viola_ii, viola_iii_iv)
                    )

        if matched_violations:
            role, cur_entry, prev_law, prev_entry, viola_ii, viola_iii_iv = (
                matched_violations[0]
            )
            data_ev = catalog_field_evidence(cur.meta, "data", "data_norma")
            prev_data_ev = catalog_field_evidence(
                prev_law.meta, "data", "data_norma_anterior"
            )
            if data_ev is not None and prev_data_ev is not None:
                regime = (
                    "pos_lc173"
                    if cur.data_sancao >= LC173_EFFECTIVE_DATE
                    else "pre_lc173"
                )
                if viola_ii and viola_iii_iv:
                    fundamento = "LRF art. 21, II e III (redação LC 173/2020)"
                elif viola_iii_iv:
                    fundamento = "LRF art. 21, III (redação LC 173/2020)"
                elif regime == "pos_lc173":
                    fundamento = "LRF art. 21, II (redação LC 173/2020)"
                else:
                    fundamento = "LRF art. 21, II (redação original da LC 101/2000)"

                prev_label = f"{prev_law.meta.tipo_sigla} {prev_law.meta.numero}/{prev_law.meta.ano}"
                role_label = _ROLE_LABELS.get(role, role)
                eficacia_txt = (
                    f", com efeitos a partir de {_format_dia(cur.data_eficacia)}"
                    if cur.eficacia_span is not None
                    else ""
                )
                extra_roles = [
                    f"{_ROLE_LABELS.get(r, r)} ({_format_brl(pe.valor)} -> {_format_brl(ce.valor)})"
                    for r, ce, _, pe, _, _ in matched_violations[1:]
                ]
                extra_txt = (
                    f" Também eleva {', '.join(extra_roles)}." if extra_roles else ""
                )
                detalhe = (
                    f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano} "
                    f"(sancionada em {_format_dia(cur.data_sancao)}{eficacia_txt}) eleva o subsídio de "
                    f"{role_label} de {_format_brl(prev_entry.valor)} ({prev_label}, "
                    f"{_format_dia(prev_law.data_sancao)}) para {_format_brl(cur_entry.valor)}, "
                    f"em potencial afronta ao {fundamento}.{extra_txt}"
                )
                evidencias = [
                    text_span_evidence(
                        cur.meta, cur.parsed, cur.sanction_span, "formula_sancao"
                    ),
                    data_ev,
                    text_span_evidence(
                        cur.meta, cur.parsed, cur_entry.span, "valor_novo"
                    ),
                    text_span_evidence(
                        prev_law.meta,
                        prev_law.parsed,
                        prev_entry.span,
                        "valor_anterior",
                    ),
                    prev_data_ev,
                ]
                if cur.eficacia_span is not None:
                    evidencias.append(
                        text_span_evidence(
                            cur.meta, cur.parsed, cur.eficacia_span, "data_eficacia"
                        )
                    )
                findings.append(
                    Achado(
                        prefixo="lrf",
                        categoria="despesa_pessoal_periodo_eleitoral_lrf",
                        grau="certo",
                        urn_origem=cur.meta.urn,
                        norma_origem=f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano}",
                        url_origem=cur.meta.url_norma,
                        urn_alvo=prev_law.meta.urn,
                        norma_alvo=prev_label,
                        url_alvo=prev_law.meta.url_norma,
                        artigo=1,
                        paragrafo=0,
                        detalhe=detalhe,
                        trecho=cur_entry.span.trecho_exato,
                        payload={
                            "cargo": role,
                            "data_sancao": cur.data_sancao,
                            "data_eficacia": cur.data_eficacia,
                            "valor_anterior": prev_entry.valor,
                            "valor_novo": cur_entry.valor,
                            "norma_anterior_urn": prev_law.meta.urn,
                            "norma_anterior_label": prev_label,
                            "data_norma_anterior": prev_law.data_sancao,
                            "viola_inciso_ii": viola_ii,
                            "viola_incisos_iii_iv": viola_iii_iv,
                            "regime": regime,
                        },
                        evidencias=evidencias,
                        extracao="verificada_no_kernel",
                    )
                )

        for role, entry in cur.roles.items():
            latest_by_role[role] = (cur, entry)

    findings.extend(_analyze_career_plan_lrf_art21(catalog, parsed_by_urn))
    return findings


@dataclass(frozen=True)
class _CareerLawFacts:
    meta: NormaMeta
    parsed: ParsedNorma
    data_ato: int
    agente: str
    papel_data: str
    sanction_span: TextSpan
    career_clause_span: TextSpan | None
    stated_cost: tuple[int, TextSpan] | None
    zero_or_reduced_cost: bool
    parcelas: list[tuple[int, TextSpan]]
    pay_rows: dict[CareerPayIdentity, tuple[int, TextSpan]]


def _iter_line_and_clause_spans(parsed: ParsedNorma, start: int) -> list[TextSpan]:
    """Yield trimmed single-line and sentence spans starting at or after `start`."""
    text = parsed._source_text
    spans: list[TextSpan] = []
    seen: set[tuple[int, int]] = set()

    def _add(lo: int, hi: int) -> None:
        while lo < hi and text[lo].isspace():
            lo += 1
        while hi > lo and text[hi - 1].isspace():
            hi -= 1
        if hi <= lo or (lo, hi) in seen:
            return
        sp = parsed.slice_span(lo, hi)
        if sp is not None:
            seen.add((lo, hi))
            spans.append(sp)

    pos = start
    n = len(text)
    while pos < n:
        nl = text.find("\n", pos)
        line_end = n if nl == -1 else nl
        _add(pos, line_end)
        # Split multi-sentence lines on `; ` or `. ` (avoiding `Art.` / `R$` abbreviations).
        seg_start = pos
        for m in re.finditer(
            r"(?<!\bArt)(?<!\barts)(?<!\bNo)(?<!\bNr)[.;](?=\s|$)",
            text[pos:line_end],
            re.IGNORECASE,
        ):
            seg_end = pos + m.end()
            _add(seg_start, seg_end)
            seg_start = seg_end
        if seg_start > pos and seg_start < line_end:
            _add(seg_start, line_end)
        if nl == -1:
            break
        pos = nl + 1
    return spans


def _extract_career_law_facts(
    meta: NormaMeta,
    parsed: ParsedNorma,
) -> _CareerLawFacts | None:
    if meta.tipo_sigla not in ("LO", "LC"):
        return None
    text = parsed._source_text
    if not text or not parsed.source_sha256 or not meta.data:
        return None
    data_ev = catalog_field_evidence(meta, "data", "data_norma")
    if data_ev is None:
        return None
    data_ato = decode_sanction_date_strict(data_ev.trecho_exato)
    if data_ato is None:
        return None

    header = f"{meta.ementa}\n{text[:500]}"
    if _DRAFT_OR_REJECTED_HEADER_RE.search(header):
        return None

    m_art1 = re.search(r"(?im)^\s*art\.?\s*1[º°o]?\b", text)
    preamble_limit = min(len(text), 2500, m_art1.start() if m_art1 else len(text))
    m_formula = _ENACTING_FORMULA_ACTOR_RE.search(text[:preamble_limit])
    if m_formula is None:
        return None
    sanction_span = parsed.slice_span(m_formula.start(), m_formula.end())
    if sanction_span is None:
        return None
    actor_and_role = decode_lrf_enacting_formula_actor(sanction_span.trecho_exato)
    if actor_and_role is None:
        return None
    agente, papel_data = actor_and_role

    if not _signature_date_matches_catalog(text, data_ato):
        return None

    head = f"{meta.ementa}\n{text[:1500]}"
    if _SUBSIDY_LAW_RE.search(head) and _SUBSIDY_FIX_RE.search(head):
        return None

    body_spans = _iter_line_and_clause_spans(parsed, sanction_span.fim)
    career_clause_span: TextSpan | None = None
    stated_cost: tuple[int, TextSpan] | None = None
    zero_or_reduced_cost = False
    parcela_by_date: dict[int, TextSpan] = {}
    pay_rows: dict[CareerPayIdentity, tuple[int, TextSpan]] = {}

    for sp in body_spans:
        chunk = sp.trecho_exato
        if _has_zero_stated_cost_clause(chunk):
            zero_or_reduced_cost = True
        if career_clause_span is None and is_lrf_career_plan_clause(chunk):
            career_clause_span = sp
        if stated_cost is None:
            cost_val = decode_lrf_stated_cost_increase(chunk)
            if cost_val is not None:
                stated_cost = (cost_val, sp)
        d_parc = decode_lrf_installment_date_clause(chunk)
        if d_parc is not None and d_parc not in parcela_by_date:
            parcela_by_date[d_parc] = sp
        row = decode_lrf_career_pay_entry(chunk)
        if row is not None:
            ident, valor = row
            if ident not in pay_rows:
                pay_rows[ident] = (valor, sp)

    if career_clause_span is None and not pay_rows:
        return None

    parcelas = sorted(parcela_by_date.items(), key=lambda kv: kv[0])[:8]
    return _CareerLawFacts(
        meta=meta,
        parsed=parsed,
        data_ato=data_ato,
        agente=agente,
        papel_data=papel_data,
        sanction_span=sanction_span,
        career_clause_span=career_clause_span,
        stated_cost=stated_cost,
        zero_or_reduced_cost=zero_or_reduced_cost,
        parcelas=parcelas,
        pay_rows=pay_rows,
    )


def _format_lrf_art21_fundamento(verdict: LrfArt21Verdict, regime: str) -> str:
    parts: list[str] = []
    if verdict.viola_ii:
        parts.append("II")
    if verdict.viola_iii:
        parts.append("III")
    if verdict.viola_iv_a and verdict.viola_iv_b:
        parts.append("IV, a e b")
    elif verdict.viola_iv_a:
        parts.append("IV, a")
    elif verdict.viola_iv_b:
        parts.append("IV, b")
    if len(parts) == 1:
        inc_txt = parts[0]
    else:
        inc_txt = ", ".join(parts[:-1]) + " e " + parts[-1]
    suffix = (
        "(redação LC 173/2020)"
        if regime == "pos_lc173"
        else "(redação original da LC 101/2000)"
    )
    return f"LRF art. 21, {inc_txt} {suffix}"


def _analyze_career_plan_lrf_art21(
    catalog: list[NormaMeta],
    parsed_by_urn: dict[str, ParsedNorma],
) -> list[Achado]:
    extracted: list[_CareerLawFacts] = []
    for meta in catalog:
        parsed = parsed_by_urn.get(meta.urn)
        if parsed is None:
            continue
        facts = _extract_career_law_facts(meta, parsed)
        if facts is not None:
            extracted.append(facts)

    extracted.sort(
        key=lambda f: (f.data_ato, f.meta.ano, f.meta.numero, f.meta.source_id)
    )
    latest_by_identity: dict[
        CareerPayIdentity, tuple[_CareerLawFacts, int, TextSpan]
    ] = {}
    findings: list[Achado] = []

    for cur in extracted:
        m_exec = municipal_executive_mandate(cur.data_ato // 10000)
        m_titular = m_exec if cur.agente == "chefe_executivo" else None
        datas_parcelas = [d for d, _ in cur.parcelas]

        if (
            cur.data_ato >= LRF_EFFECTIVE_DATE
            and cur.career_clause_span is not None
            and not cur.zero_or_reduced_cost
        ):
            data_ev = catalog_field_evidence(cur.meta, "data", "data_norma")
            verdict = evaluate_lrf_art21(
                data_ato=cur.data_ato,
                papel_data=cur.papel_data,
                agente=cur.agente,
                escopo="plano_carreira",
                mandato_titular=m_titular,
                mandato_executivo=m_exec,
                datas_parcelas=datas_parcelas,
                comprova_aumento=True,
            )
            if data_ev is not None and verdict.any_violation:
                regime = (
                    "pos_lc173" if cur.data_ato >= LC173_EFFECTIVE_DATE else "pre_lc173"
                )
                fundamento = _format_lrf_art21_fundamento(verdict, regime)
                parcelas_txt = (
                    f", com parcelas em {', '.join(_format_dia(d) for d in datas_parcelas)}"
                    if datas_parcelas
                    else ""
                )
                base_evidencias = [
                    text_span_evidence(
                        cur.meta, cur.parsed, cur.sanction_span, "formula_sancao"
                    ),
                    data_ev,
                    text_span_evidence(
                        cur.meta,
                        cur.parsed,
                        cur.career_clause_span,
                        "clausula_plano_carreira",
                    ),
                    *(
                        text_span_evidence(cur.meta, cur.parsed, sp, "data_parcela")
                        for _, sp in cur.parcelas
                    ),
                ]
                common_payload = {
                    "escopo": "plano_carreira",
                    "agente": cur.agente,
                    "papel_data": cur.papel_data,
                    "data_ato": cur.data_ato,
                    "mandato_titular_inicio": m_titular[0] if m_titular else None,
                    "mandato_titular_fim": m_titular[1] if m_titular else None,
                    "mandato_executivo_inicio": m_exec[0],
                    "mandato_executivo_fim": m_exec[1],
                    "titular_reeleito": False,
                    "datas_parcelas": datas_parcelas,
                    "viola_inciso_ii": verdict.viola_ii,
                    "viola_inciso_iii": verdict.viola_iii,
                    "viola_inciso_iv_a": verdict.viola_iv_a,
                    "viola_inciso_iv_b": verdict.viola_iv_b,
                    "viola_inciso_iv": verdict.viola_iv,
                    "regime": regime,
                }

                papel_txt = "sancionada" if cur.papel_data == "sancao" else "promulgada"
                # Prefer stated aggregate cost increase over row-by-row comparison.
                if cur.stated_cost is not None:
                    valor_aumento, cost_span = cur.stated_cost
                    evidencias = [
                        *base_evidencias,
                        text_span_evidence(
                            cur.meta, cur.parsed, cost_span, "custo_declarado"
                        ),
                    ]
                    detalhe = (
                        f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano} "
                        f"({papel_txt} em {_format_dia(cur.data_ato)}{parcelas_txt}) "
                        f"altera plano de carreira com aumento/impacto declarado de "
                        f"{_format_brl(valor_aumento)}, em potencial afronta ao {fundamento}."
                    )
                    findings.append(
                        Achado(
                            prefixo="lrf",
                            categoria="despesa_pessoal_periodo_eleitoral_lrf",
                            grau="certo",
                            urn_origem=cur.meta.urn,
                            norma_origem=f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano}",
                            url_origem=cur.meta.url_norma,
                            urn_alvo=cur.meta.urn,
                            norma_alvo=f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano}",
                            url_alvo=cur.meta.url_norma,
                            artigo=1,
                            paragrafo=0,
                            detalhe=detalhe,
                            trecho=cost_span.trecho_exato,
                            payload={
                                **common_payload,
                                "base_aumento_tipo": "custo_declarado",
                                "valor_aumento": valor_aumento,
                            },
                            evidencias=evidencias,
                            extracao="verificada_no_kernel",
                        )
                    )
                else:
                    matched_pair: (
                        tuple[
                            CareerPayIdentity,
                            int,
                            TextSpan,
                            _CareerLawFacts,
                            int,
                            TextSpan,
                        ]
                        | None
                    ) = None
                    for ident in sorted(
                        cur.pay_rows,
                        key=lambda x: (x.cargo, x.nivel, x.carga_horaria_semanal),
                    ):
                        prev = latest_by_identity.get(ident)
                        if prev is None:
                            continue
                        prev_law, prev_val, prev_span = prev
                        cur_val, cur_span = cur.pay_rows[ident]
                        prev_effective_end = max(
                            [prev_law.data_ato, *(d for d, _ in prev_law.parcelas)]
                        )
                        if (
                            prev_law.meta.urn == cur.meta.urn
                            or prev_law.data_ato >= cur.data_ato
                            or prev_effective_end > cur.data_ato
                            or cur_val <= prev_val
                        ):
                            continue
                        matched_pair = (
                            ident,
                            cur_val,
                            cur_span,
                            prev_law,
                            prev_val,
                            prev_span,
                        )
                        break

                    if matched_pair is not None:
                        ident, cur_val, cur_span, prev_law, prev_val, prev_span = (
                            matched_pair
                        )
                        prev_data_ev = catalog_field_evidence(
                            prev_law.meta, "data", "data_norma_anterior"
                        )
                        if prev_data_ev is not None:
                            prev_label = f"{prev_law.meta.tipo_sigla} {prev_law.meta.numero}/{prev_law.meta.ano}"
                            evidencias = [
                                *base_evidencias,
                                text_span_evidence(
                                    cur.meta,
                                    cur.parsed,
                                    cur_span,
                                    "remuneracao_nova",
                                ),
                                text_span_evidence(
                                    prev_law.meta,
                                    prev_law.parsed,
                                    prev_span,
                                    "remuneracao_anterior",
                                ),
                                text_span_evidence(
                                    prev_law.meta,
                                    prev_law.parsed,
                                    prev_law.sanction_span,
                                    "formula_sancao_anterior",
                                ),
                                prev_data_ev,
                            ]
                            detalhe = (
                                f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano} "
                                f"({papel_txt} em {_format_dia(cur.data_ato)}{parcelas_txt}) "
                                f"eleva o vencimento de {ident.cargo} ({ident.nivel}, {ident.carga_horaria_semanal}h) "
                                f"de {_format_brl(prev_val)} ({prev_label}, {_format_dia(prev_law.data_ato)}) "
                                f"para {_format_brl(cur_val)}, em potencial afronta ao {fundamento}."
                            )
                            findings.append(
                                Achado(
                                    prefixo="lrf",
                                    categoria="despesa_pessoal_periodo_eleitoral_lrf",
                                    grau="certo",
                                    urn_origem=cur.meta.urn,
                                    norma_origem=f"{cur.meta.tipo_sigla} {cur.meta.numero}/{cur.meta.ano}",
                                    url_origem=cur.meta.url_norma,
                                    urn_alvo=prev_law.meta.urn,
                                    norma_alvo=prev_label,
                                    url_alvo=prev_law.meta.url_norma,
                                    artigo=1,
                                    paragrafo=0,
                                    detalhe=detalhe,
                                    trecho=cur_span.trecho_exato,
                                    payload={
                                        **common_payload,
                                        "base_aumento_tipo": "comparacao_predecessor",
                                        "cargo": ident.cargo,
                                        "nivel": ident.nivel,
                                        "carga_horaria_semanal": ident.carga_horaria_semanal,
                                        "valor_anterior": prev_val,
                                        "valor_novo": cur_val,
                                        "norma_anterior_urn": prev_law.meta.urn,
                                        "norma_anterior_label": prev_label,
                                        "data_norma_anterior": prev_law.data_ato,
                                    },
                                    evidencias=evidencias,
                                    extracao="verificada_no_kernel",
                                )
                            )

        for ident, (val, sp) in cur.pay_rows.items():
            latest_by_identity[ident] = (cur, val, sp)

    return findings


_ART44_TOKEN = re.compile(r"[^ \t\r\n\xa0]+")
_ART44_ARTICLE = re.compile(r"([0-9]{1,4})º?\.?")
_ART44_NONOPERATIVE_HEADING = re.compile(
    r"^[ \t]*(?:anexo|tabela|demonstrativo|planilha)\b", re.IGNORECASE | re.MULTILINE
)
_ART44_DESTINATIONS = {
    "ao pagamento de despesas correntes.",
    "ao pagamento de pessoal.",
    "ao pagamento da folha de pagamento.",
    "ao pagamento de material de consumo.",
    "ao pagamento de material de consumo (3.3.90.30).",
}


def decode_lrf_art44_clauses(
    receita: str, destino: str
) -> tuple[int, str, int | str | None] | None:
    """Decode complete adjacent provisions, matching the Lean evidence grammar."""
    origem = _ART44_TOKEN.findall(fold_latin1_lower(receita))
    if (
        len(origem) < 9
        or origem[0] != "art."
        or (article := _ART44_ARTICLE.fullmatch(origem[1])) is None
        or not int(article[1])
        or origem[2:7] != ["o", "produto", "da", "alienacao", "do"]
        or origem[7] not in {"imovel", "bem"}
        or origem[8] != "municipal"
    ):
        return None
    desig = int(article[1]) * 100
    dst = _ART44_TOKEN.findall(fold_latin1_lower(destino))
    match origem[9:], dst:
        case [], ["sera", "destinado", *despesa]:
            if " ".join(despesa) in _ART44_DESTINATIONS:
                return desig, "direto", None
        case ["gerara", "receita", "de", *valor_origem], [
            "dessa",
            "receita,",
            *aplicacao,
        ]:
            if not valor_origem or not valor_origem[-1].endswith(";"):
                return None
            antes, _, depois = " ".join(aplicacao).partition(" serao destinados ")
            if any(c.isspace() and c != " " for c in antes + " ".join(valor_origem)):
                return None
            valor = decode_brl_value_strict(antes.upper())
            origem_centavos = decode_brl_value_strict(
                " ".join(valor_origem).upper()[:-1]
            )
            if valor and valor == origem_centavos and depois in _ART44_DESTINATIONS:
                return desig, "valor", valor
        case ["constituira", "receita", "da", "fonte", codigo], [
            "os",
            "recursos",
            "da",
            "fonte",
            cod,
            "serao",
            "destinados",
            *despesa,
        ]:
            if (
                codigo == cod + ";"
                and re.fullmatch(r"[0-9]{1,8}", cod)
                and " ".join(despesa) in _ART44_DESTINATIONS
            ):
                return desig, "fonte", cod
    return None


def analyze_receita_alienacao_despesa_corrente_lrf(
    catalog: list[NormaMeta], parsed_by_urn: dict[str, ParsedNorma]
) -> list[Achado]:
    findings: list[Achado] = []
    for meta in catalog:
        parsed = parsed_by_urn.get(meta.urn)
        if (
            parsed is None
            or not parsed.source_sha256
            or meta.tipo_sigla not in ("LO", "LC")
            or not meta.data
            or parsed.has_duplicate_scan
            or parsed.has_consolidated_history
        ):
            continue
        data_ev = catalog_field_evidence(meta, "data", "data_norma")
        date = decode_sanction_date_strict(data_ev.trecho_exato)
        if date is None or date < LRF_EFFECTIVE_DATE:
            continue
        text = parsed._source_text
        sanction = _SANCTION_FORMULA_RE.search(text)
        if (
            sanction is None
            or not is_sanction_formula_strict(sanction[0])
            or not _signature_date_matches_catalog(text, date)
        ):
            continue
        sanction_span = parsed.slice_span(*sanction.span())
        heading = _ART44_NONOPERATIVE_HEADING.search(text, sanction.end())
        body_end = heading.start() if heading is not None else len(text)
        for article in parsed.artigo_ocorrencias:
            if (
                article.span is None
                or article.span.inicio < sanction.end()
                or article.span.inicio >= body_end
                or article.revogado
                or article.has_amendment_block
                or article.suspect_ocr
            ):
                continue
            start = article.span.inicio
            boundary = article.closing_boundary_span
            end = boundary.inicio if boundary is not None else len(text)
            while end > start and text[end - 1] in " \t\r\n\xa0":
                end -= 1
            if not 0 < end - start <= 512:
                continue
            tokens = list(_ART44_TOKEN.finditer(text, start, end))
            if len(tokens) < 10:
                continue
            split = tokens[8].end()
            for token in tokens[9:]:
                if token[0].endswith(";"):
                    split = token.end()
                    break
            decoded = decode_lrf_art44_clauses(text[start:split], text[split:end])
            if decoded is None or decoded[0] != article.desig:
                continue
            _, link, value = decoded
            findings.append(
                Achado(
                    prefixo="lrf44",
                    categoria="receita_alienacao_despesa_corrente_lrf",
                    grau="certo",
                    urn_origem=meta.urn,
                    norma_origem=f"{meta.tipo_sigla} {meta.numero}/{meta.ano}",
                    url_origem=meta.url_norma,
                    urn_alvo="",
                    norma_alvo="",
                    url_alvo="",
                    artigo=article.desig,
                    paragrafo=0,
                    detalhe=(
                        "A lei destina receita de alienação de bem público municipal ao pagamento "
                        "de despesa corrente, em afronta ao art. 44 da LRF (LC 101/2000). "
                        "O achado diz respeito à destinação normativa, sem afirmar execução financeira."
                    ),
                    trecho=text[start:end],
                    payload={
                        "data_sancao": date,
                        "vinculo": link,
                        "valor_vinculo": value,
                    },
                    evidencias=[
                        text_span_evidence(
                            meta, parsed, sanction_span, "formula_sancao"
                        ),
                        data_ev,
                        text_span_evidence(
                            meta,
                            parsed,
                            parsed.slice_span(start, split),
                            "receita_alienacao",
                        ),
                        text_span_evidence(
                            meta,
                            parsed,
                            parsed.slice_span(split, end),
                            "destino_despesa_corrente",
                        ),
                    ],
                    extracao="verificada_no_kernel",
                )
            )
    return findings


_LRF_EDGE_PUNCT = '.,;:()"'
_LRF_WS = " \t\r\n\xa0"
_LRF_ARTICLE_HEADER = re.compile(r"([0-9]{1,4})(?:[º°]\.?|\.)?")
_LRF_PARAGRAPH_SPLIT = re.compile(
    r"\n(?=[ \t]*(?:§|par[aá]grafo\s+[uú]nico\b))", re.IGNORECASE
)
_LRF_SENTENCE_SPLIT = re.compile(
    r"(?<!\bArt)(?<!\bart)(?<!\bLC)(?<!\bn)(?<!\bnº)(?<!\bn°)[.;](?=[ \t]+(?:[A-ZÁÉÍÓÚÀÂÊÔÃÕÇ§0-9]))"
)
_LRF_NORM_CALAMITY_RE = re.compile(
    r"\b(?:calamidade\s+p[úu]blica|estado\s+de\s+calamidade|emerg[êe]ncia\s+(?:p[úu]blica|em\s+sa[úu]de\s+p[úu]blica|de\s+sa[úu]de)|(?:estado|situa[çc][ãa]o)\s+de\s+emerg[êe]ncia)\b",
    re.IGNORECASE,
)
_LRF_ART14_COST_EXEMPTION_RE = re.compile(
    r"\b(?:custo(?:s)?\s+de\s+cobran[çc]a|inferior(?:es)?\s+aos?\s+custos?\s+de\s+cobran[çc]a|art\.?\s*14,\s*§\s*3[º°]?,\s*II)\b",
    re.IGNORECASE,
)
_LRF_ART14A_LONG_TERM_INV_RE = re.compile(
    r"\b(?:investimentos?\s+de\s+longo\s+prazo|art\.?\s*14-a,\s*§\s*1[º°]?)\b",
    re.IGNORECASE,
)

_LRF_ART14_REF_SEQS: tuple[tuple[str, ...], ...] = (
    ("lrf",),
    ("responsabilidade", "fiscal"),
    ("lc", "101/2000"),
    ("lc", "n", "101/2000"),
    ("lc", "nº", "101/2000"),
    ("lc", "n°", "101/2000"),
    ("lei", "complementar", "101/2000"),
    ("lei", "complementar", "n", "101/2000"),
    ("lei", "complementar", "nº", "101/2000"),
    ("lei", "complementar", "n°", "101/2000"),
    ("lei", "complementar", "no", "101/2000"),
    ("lei", "complementar", "101", "de", "2000"),
    ("lei", "complementar", "n", "101", "de", "2000"),
    ("lei", "complementar", "nº", "101", "de", "2000"),
    ("lei", "complementar", "n°", "101", "de", "2000"),
    ("lc", "101", "de", "2000"),
)
_LRF_VIA_I_SEQS: tuple[tuple[str, ...], ...] = (
    ("inciso", "i"),
    ("art", "14", "i"),
    ("artigo", "14", "i"),
    ("estimativa", "de", "receita", "da", "lei", "orcamentaria"),
    ("estimativa", "de", "receita", "da", "loa"),
    ("nao", "afetara", "as", "metas", "de", "resultados", "fiscais"),
)
_LRF_BENEFIT_EXCLUSION_SEQS: tuple[tuple[str, ...], ...] = (
    ("nao", "tributario"),
    ("nao", "tributarios"),
    ("nao", "tributaria"),
    ("nao", "tributarias"),
    ("tarifa",),
    ("tarifas",),
    ("preco", "publico"),
    ("precos", "publicos"),
    ("multa", "administrativa"),
    ("multas", "administrativas"),
    ("credito", "privado"),
    ("creditos", "privados"),
    ("compensacao", "de", "credito"),
    ("compensacao", "de", "creditos"),
    ("debitos", "civis"),
    ("custo", "de", "cobranca"),
    ("custos", "de", "cobranca"),
    ("inferior", "ao", "custo"),
    ("inferiores", "aos", "custos"),
    ("calamidade",),
    ("emergencia",),
    ("nao", "concede"),
    ("nao", "implica"),
    ("nao", "constitui"),
    ("sem", "renuncia"),
    ("vedada",),
    ("vedado",),
    ("proibida",),
    ("proibido",),
    ("revoga",),
    ("revogado",),
    ("revogada",),
    ("foi", "concedida"),
    ("foi", "concedido"),
    ("foram", "concedidas"),
    ("foram", "concedidos"),
)
_LRF_BENEFIT_VERB_SEQS: tuple[tuple[str, ...], ...] = (
    ("fica", "concedido"),
    ("fica", "concedida"),
    ("ficam", "concedidos"),
    ("ficam", "concedidas"),
    ("fica", "instituido"),
    ("fica", "instituida"),
    ("fica", "outorgado"),
    ("fica", "outorgada"),
    ("fica", "autorizado"),
    ("fica", "autorizada"),
    ("fica", "reduzido"),
    ("fica", "reduzida"),
    ("ficam", "reduzidos"),
    ("ficam", "reduzidas"),
    ("fica", "isento"),
    ("fica", "isenta"),
    ("ficam", "isentos"),
    ("ficam", "isentas"),
    ("fica", "remitido"),
    ("fica", "remitida"),
    ("ficam", "remitidos"),
    ("ficam", "remitidas"),
    ("fica", "anistiado"),
    ("fica", "anistiada"),
    ("ficam", "anistiados"),
    ("ficam", "anistiadas"),
    ("fica", "dispensado"),
    ("fica", "dispensada"),
    ("concede",),
    ("concedem",),
    ("institui",),
    ("outorga",),
    ("reduz",),
    ("isenta",),
    ("remite",),
    ("anistia",),
)
_LRF_TAX_NATURE_SEQS: tuple[tuple[str, ...], ...] = (
    ("tributario",),
    ("tributaria",),
    ("tributarios",),
    ("tributarias",),
    ("tributo",),
    ("tributos",),
    ("fiscal",),
    ("fiscais",),
    ("imposto",),
    ("impostos",),
    ("iptu",),
    ("iss",),
    ("issqn",),
    ("itbi",),
    ("taxa",),
    ("taxas",),
    ("aliquota",),
    ("aliquotas",),
    ("base", "de", "calculo"),
    ("contribuicao", "de", "melhoria"),
)
_LRF_DIRECT_WAIVER_SEQS: tuple[tuple[str, ...], ...] = (
    ("isencao",),
    ("isento",),
    ("isenta",),
    ("isentos",),
    ("isentas",),
    ("remissao",),
    ("remitido",),
    ("remitida",),
    ("remitidos",),
    ("remitidas",),
    ("anistia",),
    ("anistiado",),
    ("anistiada",),
    ("anistiados",),
    ("anistiadas",),
    ("credito", "presumido"),
    ("subsidio", "tributario"),
    ("subsidio", "fiscal"),
    ("beneficio", "fiscal"),
    ("beneficios", "fiscais"),
    ("beneficio", "tributario"),
    ("beneficios", "tributarios"),
    ("incentivo", "fiscal"),
    ("incentivos", "fiscais"),
    ("incentivo", "tributario"),
    ("incentivos", "tributarios"),
    ("renuncia", "de", "receita"),
    ("renuncia", "fiscal"),
    ("diferimento",),
)
_LRF_REDUCTION_VERB_SEQS: tuple[tuple[str, ...], ...] = (
    ("reducao",),
    ("reducoes",),
    ("desconto",),
    ("descontos",),
    ("dispensa",),
    ("reduz",),
    ("reduzido",),
    ("reduzida",),
    ("reduzidos",),
    ("reduzidas",),
)
_LRF_REDUCTION_OBJ_SEQS: tuple[tuple[str, ...], ...] = (
    ("aliquota",),
    ("aliquotas",),
    ("base", "de", "calculo"),
    ("tributo",),
    ("tributos",),
    ("imposto",),
    ("impostos",),
    ("iptu",),
    ("iss",),
    ("issqn",),
    ("itbi",),
    ("taxa",),
    ("taxas",),
    ("juros",),
    ("multa",),
    ("multas",),
)
_LRF_CARDINAL_UNITS: dict[str, int] = {
    "um": 1,
    "uma": 1,
    "dois": 2,
    "duas": 2,
    "tres": 3,
    "quatro": 4,
    "cinco": 5,
    "seis": 6,
    "sete": 7,
    "oito": 8,
    "nove": 9,
    "dez": 10,
    "onze": 11,
    "doze": 12,
    "treze": 13,
    "quatorze": 14,
    "catorze": 14,
    "quinze": 15,
    "dezesseis": 16,
    "dezessete": 17,
    "dezoito": 18,
    "dezenove": 19,
}
_LRF_CARDINAL_TENS: dict[str, int] = {
    "vinte": 20,
    "trinta": 30,
    "quarenta": 40,
    "cinquenta": 50,
    "sessenta": 60,
    "setenta": 70,
    "oitenta": 80,
    "noventa": 90,
}
_LRF_CARDINAL_HUNDREDS: dict[str, int] = {
    "cem": 100,
    "cento": 100,
    "duzentos": 200,
}
_LRF_BENEFIT_DIRECT_WAIVER_VERBS = frozenset(("reduz", "isenta", "remite", "anistia"))
_LRF_BENEFIT_FICA_DIRECT_WAIVER = frozenset(
    (
        "reduzido",
        "reduzida",
        "reduzidos",
        "reduzidas",
        "isento",
        "isenta",
        "isentos",
        "isentas",
        "remitido",
        "remitida",
        "remitidos",
        "remitidas",
        "anistiado",
        "anistiada",
        "anistiados",
        "anistiadas",
        "dispensado",
        "dispensada",
    )
)
_LRF_BENEFIT_NEG_CONNECTORS = frozenset(("ou", "nem", "e", "o", "a", "os", "as", "de"))
_LRF_ATE_FILLERS = frozenset(("o", "a", "dia", "data", "de", "em"))
_LRF_WAIVER_AUXILIARIES = frozenset(
    ("fica", "ficam", "e", "sao", "sera", "serao", "considera-se", "declara-se")
)
_LRF_WAIVER_PARTICIPLES = frozenset(
    (
        "dispensada",
        "dispensado",
        "dispensadas",
        "dispensados",
        "inaplicavel",
        "afastada",
        "afastado",
        "exonerado",
        "exonerada",
    )
)
_LRF_WAIVER_AUTONOMOUS = frozenset(
    ("dispensa-se", "prescinde", "prescindem", "independentemente")
)
_LRF_WAIVER_WORDS = (
    _LRF_WAIVER_PARTICIPLES | _LRF_WAIVER_AUTONOMOUS | frozenset(("dispensa",))
)
_LRF_PJ_RECIPIENT_INTRODUCERS = frozenset(
    (
        "a",
        "as",
        "ao",
        "aos",
        "para",
        "beneficiario",
        "beneficiarios",
        "beneficiaria",
        "beneficiarias",
        "favor",
        "destinado",
        "destinada",
        "destinados",
        "destinadas",
        "aplicavel",
        "aplicaveis",
        "aplica-se",
        "aplicam-se",
        "sujeito",
        "sujeitos",
    )
)
_LRF_PJ_RECIPIENT_FILLERS = frozenset(
    (
        "o",
        "a",
        "os",
        "as",
        "de",
        "da",
        "do",
        "das",
        "dos",
        "contribuinte",
        "contribuintes",
    )
)
_LRF_DURATION_INTRODUCERS = frozenset(
    ("de", "por", "durante", "em", "ate", "pelo", "prazo", "vigencia", "duracao")
)
_LRF_DURATION_CORES = frozenset(
    (
        "prazo",
        "periodo",
        "duracao",
        "vigencia",
        "validade",
        "vigorara",
        "vigorarao",
        "vigorar",
        "vigora",
        "diferimento",
        "diferido",
        "diferida",
        "parcelamento",
        "parcelado",
        "parcelada",
    )
)
_LRF_DURATION_CONNECTORS = frozenset(
    ("de", "por", "em", "ate", "maximo", "minimo", "pelo", "pela", "do", "da", "o", "a")
)
_LRF_DURATION_RELATIVE_MARKERS = frozenset(
    (
        "que",
        "quem",
        "cujo",
        "cuja",
        "cujos",
        "cujas",
        "desde",
        "ha",
        "comprovem",
        "comprovar",
        "possuam",
        "possuir",
        "tenham",
        "tenha",
        "estabelecida",
        "estabelecidas",
        "constituida",
        "constituidas",
        "inscrita",
        "inscritas",
    )
)


def _clean_lrf_token(token: str) -> str:
    return token.strip(_LRF_EDGE_PUNCT)


def _lrf_raw_tokens(text: str) -> list[str]:
    return _ART44_TOKEN.findall(fold_latin1_lower(text))


def _lrf_clean_tokens(raw_tokens: list[str]) -> list[str]:
    return [c for t in raw_tokens if (c := _clean_lrf_token(t))]


def _has_seq(seq: tuple[str, ...], tokens: list[str]) -> bool:
    n = len(seq)
    if n == 0 or n > len(tokens):
        return False
    seq_list = list(seq)
    for i in range(len(tokens) - n + 1):
        if tokens[i : i + n] == seq_list:
            return True
    return False


def _has_any_seq(seqs: tuple[tuple[str, ...], ...], tokens: list[str]) -> bool:
    return any(_has_seq(seq, tokens) for seq in seqs)


def _is_complete_lrf_clause(text: str) -> bool:
    if not (0 < len(text) <= 384):
        return False
    trimmed = text.rstrip(_LRF_WS)
    return trimmed.endswith((".", ";"))


def _decode_lrf_article_header(token: str) -> int | None:
    m = _LRF_ARTICLE_HEADER.fullmatch(token)
    if m is None:
        return None
    n = int(m[1])
    return 100 * n if n > 0 else None


def _decode_lrf_slash_date(token: str) -> int | None:
    clean = _clean_lrf_token(token)
    if len(clean) != 10 or clean[2] != "/" or clean[5] != "/":
        return None
    d_s, m_s, y_s = clean[0:2], clean[3:5], clean[6:10]
    if not (
        d_s.isascii()
        and d_s.isdigit()
        and m_s.isascii()
        and m_s.isdigit()
        and y_s.isascii()
        and y_s.isdigit()
    ):
        return None
    d, m, y = int(d_s), int(m_s), int(y_s)
    if not is_valid_ymd(y, m, d):
        return None
    return y * 10000 + m * 100 + d


def _has_any_seq_at(
    seqs: tuple[tuple[str, ...], ...], tokens: list[str], idx: int
) -> bool:
    n = len(tokens)
    for seq in seqs:
        m = len(seq)
        if idx + m <= n and all(tokens[idx + j] == seq[j] for j in range(m)):
            return True
    return False


def _advance_lrf_deadline_window(
    tok: str, ate_win: int, antes_win: int
) -> tuple[int, int]:
    if tok in ("ate", "limite"):
        ate_next = 4
    elif ate_win > 0 and tok in _LRF_ATE_FILLERS:
        ate_next = ate_win - 1
    else:
        ate_next = 0
    if tok == "antes":
        antes_next = 2
    elif antes_win > 0 and tok == "de":
        antes_next = antes_win - 1
    else:
        antes_next = 0
    return ate_next, antes_next


def _extract_unique_lrf_date(raw_tokens: list[str], reject_ate: bool) -> int | None:
    found: list[int] = []
    ate_win = 0
    antes_win = 0
    i = 0
    n = len(raw_tokens)
    while i < n:
        tok = raw_tokens[i]
        cur_clean = _clean_lrf_token(tok)
        in_deadline = reject_ate and (ate_win > 0 or antes_win > 0)
        slash = _decode_lrf_slash_date(tok)
        if slash is not None:
            if in_deadline:
                return None
            found.append(slash)
            ate_win, antes_win = _advance_lrf_deadline_window(
                cur_clean, ate_win, antes_win
            )
            i += 1
            continue
        ext5 = None
        if i + 4 < n:
            cand5 = " ".join(
                [
                    raw_tokens[i],
                    raw_tokens[i + 1],
                    raw_tokens[i + 2],
                    raw_tokens[i + 3],
                    _clean_lrf_token(raw_tokens[i + 4]),
                ]
            )
            ext5 = decode_written_date_dia_strict(cand5)
        if ext5 is not None:
            if in_deadline:
                return None
            found.append(ext5)
            ate_win, antes_win = _advance_lrf_deadline_window(
                _clean_lrf_token(raw_tokens[i + 4]), 0, 0
            )
            i += 5
            continue
        ext6 = None
        if i + 5 < n:
            cand6 = " ".join(
                [
                    raw_tokens[i],
                    raw_tokens[i + 1],
                    raw_tokens[i + 2],
                    raw_tokens[i + 3],
                    raw_tokens[i + 4],
                    _clean_lrf_token(raw_tokens[i + 5]),
                ]
            )
            ext6 = decode_written_date_dia_strict(cand6)
        if ext6 is not None:
            if in_deadline:
                return None
            found.append(ext6)
            ate_win, antes_win = _advance_lrf_deadline_window(
                _clean_lrf_token(raw_tokens[i + 5]), 0, 0
            )
            i += 6
            continue
        ate_win, antes_win = _advance_lrf_deadline_window(cur_clean, ate_win, antes_win)
        i += 1
    return found[0] if len(found) == 1 else None


def _has_lrf_art14_ref(clean: list[str]) -> bool:
    return _has_any_seq((("art", "14"), ("artigo", "14")), clean) and _has_any_seq(
        _LRF_ART14_REF_SEQS, clean
    )


def decode_lrf_art14_benefit_clause(text: str) -> int | None:
    """Decode operative tax-benefit granting clause matching BrLaw.Evidencia.decodificarBeneficioTributarioArt14."""
    if not _is_complete_lrf_clause(text):
        return None
    raw_tokens = _lrf_raw_tokens(text)
    if len(raw_tokens) < 2 or raw_tokens[0] != "art.":
        return None
    artigo = _decode_lrf_article_header(raw_tokens[1])
    if artigo is None:
        return None
    clean = _lrf_clean_tokens(raw_tokens)
    if _has_any_seq(_LRF_BENEFIT_EXCLUSION_SEQS, clean):
        return None
    if _has_seq(("carater", "geral"), clean) and not _has_seq(
        ("carater", "nao", "geral"), clean
    ):
        return None
    has_tax = _has_any_seq(_LRF_TAX_NATURE_SEQS, clean)
    has_red_obj = _has_any_seq(_LRF_REDUCTION_OBJ_SEQS, clean)
    has_direct = False
    has_red_verb = False
    neg_win = 0
    grant_win = 0
    n = len(clean)
    for idx, tok in enumerate(clean):
        is_neg = tok in ("sem", "nao")
        is_direct = _has_any_seq_at(_LRF_DIRECT_WAIVER_SEQS, clean, idx)
        is_red_verb = _has_any_seq_at(_LRF_REDUCTION_VERB_SEQS, clean, idx)
        is_grant = _has_any_seq_at(_LRF_BENEFIT_VERB_SEQS, clean, idx)
        is_direct_verb = tok in _LRF_BENEFIT_DIRECT_WAIVER_VERBS or (
            tok in ("fica", "ficam")
            and idx + 1 < n
            and clean[idx + 1] in _LRF_BENEFIT_FICA_DIRECT_WAIVER
        )
        if neg_win > 0 and (is_direct or is_red_verb or is_direct_verb):
            return None
        affirmative = neg_win == 0 and (grant_win > 0 or is_direct_verb)
        if affirmative and is_direct:
            has_direct = True
        if affirmative and is_red_verb:
            has_red_verb = True
        if is_neg:
            neg_win = 4
            grant_win = 0
        else:
            if neg_win > 0 and tok in _LRF_BENEFIT_NEG_CONNECTORS:
                neg_win = 3
            elif neg_win > 0:
                neg_win -= 1
            if is_grant:
                grant_win = 6
            elif tok == "com":
                grant_win = max(grant_win, 3)
            elif grant_win > 0:
                grant_win -= 1
    if has_tax and (has_direct or (has_red_verb and has_red_obj)):
        return artigo
    return None


def decode_lrf_art14_schedule_clause(text: str) -> tuple[int, int, int] | None:
    """Decode closed 3-year impact schedule matching BrLaw.Evidencia.decodificarCronogramaArt14."""
    if not _is_complete_lrf_clause(text):
        return None
    clean = _lrf_clean_tokens(_lrf_raw_tokens(text))
    has_impact = _has_any_seq(
        (
            ("impacto", "orcamentario"),
            ("impacto", "orcamentario-financeiro"),
            ("impacto", "financeiro"),
            ("estimativa", "de", "impacto"),
            ("estimativa", "do", "impacto"),
        ),
        clean,
    )
    has_year_word = _has_any_seq(
        (("exercicios",), ("exercicio",), ("anos",), ("trienio",)), clean
    )
    has_open = _has_any_seq(
        (
            ("entre", "outros"),
            ("dentre", "outros"),
            ("inclusive",),
            ("seguintes",),
            ("parcial",),
            ("preliminar",),
            ("nao", "exaustivo"),
            ("exemplificativo",),
            ("a", "partir"),
            ("e", "posteriores"),
            ("e", "subsequentes"),
            ("calamidade",),
            ("emergencia",),
            ("baseada",),
            ("baseado",),
            ("arrecadacao",),
            ("arrecadada",),
            ("arrecadado",),
            ("historico",),
            ("historica",),
            ("anteriores",),
            ("com", "base"),
            ("media", "dos"),
            ("media", "de"),
            ("apurada", "nos"),
            ("apurado", "nos"),
            ("realizada", "nos"),
            ("realizado", "nos"),
            ("custo", "de", "cobranca"),
            ("custos", "de", "cobranca"),
        ),
        clean,
    )
    if not has_impact or not has_year_word or has_open:
        return None
    years = [
        int(tok)
        for tok in clean
        if len(tok) == 4
        and tok.isascii()
        and tok.isdigit()
        and 1900 <= int(tok) <= 2100
    ]
    if len(years) != 3:
        return None
    a1, a2, a3 = years
    if len({a1, a2, a3}) != 3:
        return None
    if not _has_seq((str(a1), str(a2), "e", str(a3)), clean):
        return None
    return (a1, a2, a3)


def decode_lrf_art14_waiver_clause(text: str) -> bool:
    """Decode explicit LRF art. 14 waiver matching BrLaw.Evidencia.decodificarDispensaArt14."""
    if not _is_complete_lrf_clause(text):
        return False
    clean = _lrf_clean_tokens(_lrf_raw_tokens(text))
    if not _has_lrf_art14_ref(clean) or _has_any_seq(_LRF_VIA_I_SEQS, clean):
        return False
    has_excl = _has_any_seq(
        (
            ("vedada", "a", "dispensa"),
            ("inciso", "ii"),
            ("art", "14", "ii"),
            ("artigo", "14", "ii"),
            ("medida", "de", "compensacao"),
            ("medidas", "de", "compensacao"),
            ("observado", "o", "disposto"),
            ("observado", "o", "art"),
            ("atendido", "o", "disposto"),
            ("atendido", "o", "art"),
            ("cumprido", "o", "art"),
            ("cumpridos", "os", "requisitos"),
            ("calamidade",),
            ("emergencia",),
            ("custo", "de", "cobranca"),
            ("custos", "de", "cobranca"),
            ("§", "3º"),
            ("§", "3°"),
            ("paragrafo", "3"),
        ),
        clean,
    )
    if has_excl:
        return False
    has_obj = _has_any_seq(
        (
            ("observancia",),
            ("cumprimento",),
            ("exigencia",),
            ("exigencias",),
            ("estimativa",),
            ("impacto",),
            ("requisitos",),
            ("requisito",),
            ("disposto",),
            ("aplicacao",),
        ),
        clean,
    )
    has_waiver = False
    nao_win = 0
    n = len(clean)
    for idx, tok in enumerate(clean):
        is_nao_se_aplica = _has_any_seq_at(
            (("nao", "se", "aplica"), ("nao", "se", "aplicam")), clean, idx
        )
        if nao_win > 0 and tok in _LRF_WAIVER_WORDS:
            return False
        if nao_win == 0 and (
            is_nao_se_aplica
            or tok in _LRF_WAIVER_AUTONOMOUS
            or (
                tok in _LRF_WAIVER_AUXILIARIES
                and idx + 1 < n
                and clean[idx + 1] in _LRF_WAIVER_PARTICIPLES
            )
            or _has_any_seq_at(
                (
                    ("sem", "observancia"),
                    ("sem", "a", "observancia"),
                    ("sem", "cumprimento"),
                    ("sem", "o", "cumprimento"),
                ),
                clean,
                idx,
            )
        ):
            has_waiver = True
        if tok == "nao" and not is_nao_se_aplica:
            nao_win = 3
        elif nao_win > 0:
            nao_win -= 1
    return has_waiver and has_obj


def decode_lrf_art14_route_clause(text: str) -> str:
    """Decode LRF art. 14 route matching BrLaw.Evidencia.decodificarViaArt14."""
    if not _is_complete_lrf_clause(text):
        return "nao_especificada"
    clean = _lrf_clean_tokens(_lrf_raw_tokens(text))
    neg_or_alt = _has_any_seq(
        (
            ("nao", "se", "enquadra"),
            ("nao", "se", "aplica"),
            ("dispensada", "a", "medida", "de", "compensacao"),
            ("dispensadas", "as", "medidas", "de", "compensacao"),
            ("alternativamente",),
            ("ou", "inciso", "i"),
            ("ou", "do", "inciso", "i"),
            ("calamidade",),
            ("emergencia",),
        ),
        clean,
    )
    if not _has_lrf_art14_ref(clean) or neg_or_alt:
        return "nao_especificada"
    has_i = _has_any_seq(_LRF_VIA_I_SEQS, clean)
    has_ii = _has_any_seq(
        (
            ("inciso", "ii"),
            ("art", "14", "ii"),
            ("artigo", "14", "ii"),
            ("medida", "de", "compensacao"),
            ("medidas", "de", "compensacao"),
        ),
        clean,
    )
    if has_i and has_ii:
        return "incisos_i_e_ii"
    if has_i:
        return "inciso_i"
    if has_ii:
        return "inciso_ii"
    return "nao_especificada"


def decode_lrf_art14_start_date_clause(text: str) -> int | None:
    """Decode fixed effective start date matching BrLaw.Evidencia.decodificarDataInicioBeneficio."""
    if not _is_complete_lrf_clause(text):
        return None
    raw_tokens = _lrf_raw_tokens(text)
    clean = _lrf_clean_tokens(raw_tokens)
    has_cue = _has_any_seq(
        (
            ("entra", "em", "vigor"),
            ("entrara", "em", "vigor"),
            ("vigencia",),
            ("vigora",),
            ("vigorara",),
            ("produz", "efeitos"),
            ("produzira", "efeitos"),
            ("produzindo", "efeitos"),
            ("efeitos", "a", "partir"),
            ("efeitos", "financeiros"),
            ("eficacia",),
            ("inicio", "da", "vigencia"),
        ),
        clean,
    )
    is_comp = _has_any_seq(
        (
            ("compensacao",),
            ("compensatoria",),
            ("compensatorias",),
            ("majoracao",),
            ("elevacao", "de", "aliquota"),
            ("elevacao", "da", "aliquota"),
            ("ampliacao", "da", "base"),
            ("criacao", "de", "tributo"),
        ),
        clean,
    )
    if not has_cue or is_comp:
        return None
    return _extract_unique_lrf_date(raw_tokens, reject_ate=True)


def is_lrf_art14_publication_effective_clause(text: str) -> bool:
    """Recognize publication-effective clause matching BrLaw.Evidencia.ehClausulaVigenciaPublicacao."""
    if not _is_complete_lrf_clause(text):
        return False
    raw_tokens = _lrf_raw_tokens(text)
    clean = _lrf_clean_tokens(raw_tokens)
    has_pub = _has_any_seq(
        (
            ("entra", "em", "vigor", "na", "data", "de", "sua", "publicacao"),
            ("entrara", "em", "vigor", "na", "data", "de", "sua", "publicacao"),
            (
                "entra",
                "em",
                "vigor",
                "a",
                "partir",
                "da",
                "data",
                "de",
                "sua",
                "publicacao",
            ),
        ),
        clean,
    )
    return has_pub and _extract_unique_lrf_date(raw_tokens, reject_ate=False) is None


def decode_lrf_art14_compensation_date_clause(text: str) -> int | None:
    """Decode fixed compensation implementation date matching BrLaw.Evidencia.decodificarDataCompensacao."""
    if not _is_complete_lrf_clause(text):
        return None
    raw_tokens = _lrf_raw_tokens(text)
    clean = _lrf_clean_tokens(raw_tokens)
    has_comp = _has_any_seq(
        (
            ("compensacao",),
            ("compensatoria",),
            ("compensatorias",),
            ("majoracao",),
            ("elevacao", "de", "aliquota"),
            ("elevacao", "da", "aliquota"),
            ("ampliacao", "da", "base"),
            ("criacao", "de", "tributo"),
            ("aumento", "de", "receita"),
        ),
        clean,
    )
    has_impl = _has_any_seq(
        (
            ("implementada",),
            ("implementadas",),
            ("implementacao",),
            ("entra", "em", "vigor"),
            ("entrara", "em", "vigor"),
            ("entrarao", "em", "vigor"),
            ("vigencia",),
            ("vigorara",),
            ("vigorarao",),
            ("produzira", "efeitos"),
            ("produzirao", "efeitos"),
            ("a", "partir", "de"),
            ("a", "contar", "de"),
            ("eficacia",),
        ),
        clean,
    )
    if not has_comp or not has_impl:
        return None
    return _extract_unique_lrf_date(raw_tokens, reject_ate=True)


def lrf_art14_schedule_compatible(start_date: int, y1: int, y2: int, y3: int) -> bool:
    """Check whether (y1, y2, y3) matches {anoBase, anoBase+1, anoBase+2} strictly."""
    ano_base = start_date // 10000
    return ano_base > 0 and {y1, y2, y3} == {ano_base, ano_base + 1, ano_base + 2}


def decode_lrf_art14a_beneficiary_clause(text: str) -> str:
    """Decode beneficiary scope matching BrLaw.Evidencia.decodificarBeneficiarioArt14A."""
    if not _is_complete_lrf_clause(text):
        return "nao_especificado"
    clean = _lrf_clean_tokens(_lrf_raw_tokens(text))
    excludes_pj = _has_any_seq(
        (
            ("exceto", "pessoa", "juridica"),
            ("exceto", "pessoas", "juridicas"),
            ("vedado", "a", "pessoa", "juridica"),
            ("vedada", "a", "pessoa", "juridica"),
            ("vedado", "as", "pessoas", "juridicas"),
            ("vedada", "as", "pessoas", "juridicas"),
            ("exclusivamente", "pessoa", "fisica"),
            ("exclusivamente", "pessoas", "fisicas"),
            ("somente", "pessoas", "fisicas"),
            ("apenas", "pessoas", "fisicas"),
            ("empresa", "publica"),
            ("empresas", "publicas"),
        ),
        clean,
    )
    if excludes_pj:
        return "pessoa_fisica"
    pj_seqs = (
        ("pessoa", "juridica"),
        ("pessoas", "juridicas"),
        ("sociedade", "empresaria"),
        ("sociedades", "empresarias"),
        ("sociedade", "empresarial"),
        ("sociedades", "empresariais"),
        ("empresa",),
        ("empresas",),
        ("microempresa",),
        ("microempresas",),
        ("estabelecimento", "empresarial"),
        ("estabelecimentos", "empresariais"),
        ("cnpj",),
    )
    pf_seqs = (
        ("pessoa", "fisica"),
        ("pessoas", "fisicas"),
        ("aposentado",),
        ("aposentados",),
        ("idoso",),
        ("idosos",),
        ("cidadao",),
        ("cidadaos",),
    )
    joint_seqs = (
        ("pessoa", "fisica", "e", "juridica"),
        ("pessoas", "fisicas", "e", "juridicas"),
    )
    has_pj = False
    has_pf = False
    has_joint = False
    rec_win = 0
    for idx, tok in enumerate(clean):
        if rec_win > 0 and _has_any_seq_at(pj_seqs, clean, idx):
            has_pj = True
        if rec_win > 0 and _has_any_seq_at(joint_seqs, clean, idx):
            has_joint = True
        if _has_any_seq_at(pf_seqs, clean, idx):
            has_pf = True
        if tok in _LRF_PJ_RECIPIENT_INTRODUCERS:
            rec_win = 3
        elif rec_win > 0 and tok in _LRF_PJ_RECIPIENT_FILLERS:
            rec_win -= 1
        else:
            rec_win = 0
    if has_joint:
        return "pessoa_juridica"
    if has_pf:
        return "pessoa_fisica"
    if has_pj:
        return "pessoa_juridica"
    return "nao_especificado"


def _decode_small_cardinal_lrf(words: list[str]) -> int | None:
    if len(words) == 1:
        w = words[0]
        if w in _LRF_CARDINAL_UNITS:
            return _LRF_CARDINAL_UNITS[w]
        if w in _LRF_CARDINAL_TENS:
            return _LRF_CARDINAL_TENS[w]
        return _LRF_CARDINAL_HUNDREDS.get(w)
    if len(words) == 3 and words[1] == "e":
        a, _, b = words
        if (
            a in _LRF_CARDINAL_TENS
            and b in _LRF_CARDINAL_UNITS
            and _LRF_CARDINAL_UNITS[b] <= 9
        ):
            return _LRF_CARDINAL_TENS[a] + _LRF_CARDINAL_UNITS[b]
        if a == "cento" and b in _LRF_CARDINAL_UNITS:
            return 100 + _LRF_CARDINAL_UNITS[b]
        if a == "cento" and b in _LRF_CARDINAL_TENS:
            return 100 + _LRF_CARDINAL_TENS[b]
        return None
    if len(words) == 5 and words[1] == "e" and words[3] == "e":
        a, _, b, _, c = words
        if (
            a == "cento"
            and b in _LRF_CARDINAL_TENS
            and c in _LRF_CARDINAL_UNITS
            and _LRF_CARDINAL_UNITS[c] <= 9
        ):
            return 100 + _LRF_CARDINAL_TENS[b] + _LRF_CARDINAL_UNITS[c]
    return None


def _consume_parenthetical_cardinal(
    expected: int, tokens: list[str], idx: int
) -> int | None:
    if idx >= len(tokens) or not tokens[idx].startswith("("):
        return idx
    words: list[str] = []
    j = idx
    while j < len(tokens):
        w = tokens[j]
        cw = _clean_lrf_token(w)
        if cw:
            words.append(cw)
        if w.endswith(")"):
            val = _decode_small_cardinal_lrf(words)
            return (j + 1) if val == expected else None
        j += 1
    return None


def decode_lrf_art14a_duration_clause(text: str) -> tuple[str, int] | None:
    """Decode duration in months matching BrLaw.Evidencia.decodificarPrazoBeneficioArt14A."""
    if not _is_complete_lrf_clause(text):
        return None
    raw_tokens = _lrf_raw_tokens(text)
    clean = _lrf_clean_tokens(raw_tokens)
    has_carveout = _has_any_seq(
        (
            ("investimento", "de", "longo", "prazo"),
            ("investimentos", "de", "longo", "prazo"),
            ("calamidade",),
            ("emergencia",),
            ("trabalhado",),
            ("trabalhou",),
            ("trabalhe",),
            ("empregado",),
            ("residido",),
            ("reside",),
            ("nao", "podera", "ser", "superior"),
            ("nao", "excedera"),
            ("limite", "maximo", "de", "5"),
            ("ate", "o", "limite", "de", "5"),
            ("anos", "de", "atividade"),
            ("anos", "de", "existencia"),
            ("anos", "de", "funcionamento"),
            ("anos", "de", "constituicao"),
            ("anos", "de", "residencia"),
            ("anos", "de", "idade"),
            ("meses", "de", "atividade"),
            ("meses", "de", "funcionamento"),
        ),
        clean,
    )
    has_inv_lp = (
        _has_seq(("investimento",), clean) or _has_seq(("investimentos",), clean)
    ) and _has_seq(("longo", "prazo"), clean)
    if has_carveout or has_inv_lp:
        return None
    durations: list[tuple[bool, int]] = []
    prev_clean = ""
    dur_win = 0
    in_relative = False
    i = 0
    n_tok = len(raw_tokens)
    while i < n_tok:
        cur_clean = _clean_lrf_token(raw_tokens[i])
        if cur_clean in _LRF_DURATION_CORES:
            next_dur_win = 4
            next_in_relative = False
        else:
            if dur_win > 0 and cur_clean in _LRF_DURATION_CONNECTORS:
                next_dur_win = dur_win - 1
            else:
                next_dur_win = 0
            next_in_relative = in_relative or (
                cur_clean in _LRF_DURATION_RELATIVE_MARKERS
            )
        if (
            1 <= len(cur_clean) <= 3
            and cur_clean.isascii()
            and cur_clean.isdigit()
            and int(cur_clean) > 0
            and prev_clean in _LRF_DURATION_INTRODUCERS
        ):
            val = int(cur_clean)
            u_idx = _consume_parenthetical_cardinal(val, raw_tokens, i + 1)
            if u_idx is not None and u_idx < n_tok:
                unit = _clean_lrf_token(raw_tokens[u_idx])
                if unit in ("parcela", "parcelas", "prestacao", "prestacoes"):
                    durations.append((True, val))
                    prev_clean = unit
                    dur_win = 0
                    in_relative = next_in_relative
                    i = u_idx + 1
                    continue
                if not (in_relative and dur_win == 0):
                    if unit in ("ano", "anos"):
                        meses_extra = 0
                        next_i = u_idx + 1
                        if (
                            next_i + 1 < n_tok
                            and _clean_lrf_token(raw_tokens[next_i]) == "e"
                        ):
                            m_str = _clean_lrf_token(raw_tokens[next_i + 1])
                            if (
                                1 <= len(m_str) <= 2
                                and m_str.isascii()
                                and m_str.isdigit()
                                and 0 < int(m_str) < 12
                            ):
                                m_val = int(m_str)
                                mu_idx = _consume_parenthetical_cardinal(
                                    m_val, raw_tokens, next_i + 2
                                )
                                if (
                                    mu_idx is not None
                                    and mu_idx < n_tok
                                    and _clean_lrf_token(raw_tokens[mu_idx])
                                    in ("mes", "meses")
                                ):
                                    meses_extra = m_val
                                    next_i = mu_idx + 1
                        durations.append((False, val * 12 + meses_extra))
                        prev_clean = unit
                        dur_win = 0
                        in_relative = next_in_relative
                        i = next_i
                        continue
                    if unit in ("mes", "meses"):
                        durations.append((False, val))
                        prev_clean = unit
                        dur_win = 0
                        in_relative = next_in_relative
                        i = u_idx + 1
                        continue
        prev_clean = cur_clean
        dur_win = next_dur_win
        in_relative = next_in_relative
        i += 1
    if len(durations) != 1:
        return None
    is_installment_unit, meses = durations[0]
    has_installment = is_installment_unit or _has_any_seq(
        (
            ("parcelamento",),
            ("parcelado",),
            ("parcelada",),
            ("parcelados",),
            ("parceladas",),
            ("parcela",),
            ("parcelas",),
            ("prestacao",),
            ("prestacoes",),
        ),
        clean,
    )
    has_deferral = _has_any_seq(
        (
            ("diferimento",),
            ("diferido",),
            ("diferida",),
            ("diferidos",),
            ("diferidas",),
        ),
        clean,
    )
    has_vigencia = _has_any_seq(
        (
            ("prazo",),
            ("vigencia",),
            ("vigorara",),
            ("vigorar",),
            ("validade",),
            ("duracao",),
            ("isencao",),
            ("beneficio",),
            ("beneficios",),
            ("incentivo",),
            ("incentivos",),
            ("reducao",),
            ("remissao",),
            ("anistia",),
            ("concedida",),
            ("concedido",),
        ),
        clean,
    )
    if has_installment:
        return ("parcelamento_pagamento", meses)
    if has_deferral:
        return ("diferimento_tributario", meses)
    if has_vigencia:
        return ("vigencia_beneficio", meses)
    return None


def _span_fields(span: TextSpan | dict) -> tuple[int, int, int, int, str]:
    if isinstance(span, dict):
        return (
            int(span["inicio"]),
            int(span["fim"]),
            int(span["linha_inicio"]),
            int(span["linha_fim"]),
            str(span["trecho_exato"]),
        )
    return (
        span.inicio,
        span.fim,
        span.linha_inicio,
        span.linha_fim,
        span.trecho_exato,
    )


def lrf_art14a_clause_links_article(
    article_desig: int, benefit_span: TextSpan | dict, clause_span: TextSpan | dict
) -> bool:
    """Verify same-benefit linkage matching BrLaw.Evidencia.vinculaAoArtigoLrf."""
    b_ini, b_fim, b_li, b_lf, b_txt = _span_fields(benefit_span)
    c_ini, c_fim, c_li, c_lf, c_txt = _span_fields(clause_span)
    if (b_ini, b_fim, b_li, b_lf, b_txt) == (c_ini, c_fim, c_li, c_lf, c_txt):
        return True
    raw_tokens = _lrf_raw_tokens(c_txt)
    clean = _lrf_clean_tokens(raw_tokens)
    ref_art_num = False
    for idx in range(len(raw_tokens) - 1):
        if raw_tokens[idx] in ("art.", "artigo"):
            if (
                _decode_lrf_article_header(_clean_lrf_token(raw_tokens[idx + 1]))
                == article_desig
            ):
                ref_art_num = True
                break
    if b_fim <= c_ini and ref_art_num:
        return True
    if (
        b_fim == c_ini
        and bool(c_txt)
        and c_txt[0] in _LRF_WS
        and (
            (len(clean) >= 2 and clean[0] == "paragrafo" and clean[1] == "unico")
            or (bool(clean) and clean[0].startswith("§"))
        )
        and _has_any_seq(
            (
                ("este", "artigo"),
                ("deste", "artigo"),
                ("neste", "artigo"),
                ("no", "caput"),
                ("do", "caput"),
                ("previsto", "no", "caput"),
                ("prevista", "no", "caput"),
            ),
            clean,
        )
    ):
        return True
    return False


def _extract_operative_clause_spans(
    parsed: ParsedNorma, sanction_end: int, body_end: int
) -> tuple[list[tuple[int, TextSpan]], list[TextSpan]]:
    """Extract operative article caputs and complete clause spans (<= 384 chars)."""
    text = parsed._source_text
    caputs: list[tuple[int, TextSpan]] = []
    all_clauses: list[TextSpan] = []
    seen_ranges: set[tuple[int, int]] = set()

    def _add_clause(start: int, end: int) -> TextSpan | None:
        if not (0 <= start < end <= len(text)) or end - start > 384:
            return None
        if not _is_complete_lrf_clause(text[start:end]):
            return None
        key = (start, end)
        span = parsed.slice_span(start, end)
        if span is None:
            return None
        if key not in seen_ranges:
            seen_ranges.add(key)
            all_clauses.append(span)
        return span

    for article in parsed.artigo_ocorrencias:
        if (
            article.span is None
            or article.span.inicio < sanction_end
            or article.span.inicio >= body_end
            or article.revogado
            or article.has_amendment_block
            or article.suspect_ocr
        ):
            continue
        art_start = article.span.inicio
        boundary = article.closing_boundary_span
        art_end = boundary.inicio if boundary is not None else body_end
        art_end = min(art_end, body_end)
        while art_end > art_start and text[art_end - 1] in _LRF_WS:
            art_end -= 1
        if art_end <= art_start:
            continue

        block = text[art_start:art_end]
        para_breaks = [m.start() for m in _LRF_PARAGRAPH_SPLIT.finditer(block)]
        chunk_bounds: list[tuple[int, int, bool]] = []
        prev = 0
        for idx_b, brk in enumerate(para_breaks):
            chunk_bounds.append((art_start + prev, art_start + brk, idx_b == 0))
            prev = brk
        chunk_bounds.append((art_start + prev, art_end, len(para_breaks) == 0))

        caput_end_trimmed: int | None = None
        for idx_c, (raw_s, raw_e, is_caput) in enumerate(chunk_bounds):
            s = raw_s
            e = raw_e
            while e > s and text[e - 1] in _LRF_WS:
                e -= 1
            trimmed_s = s
            while trimmed_s < e and text[trimmed_s] in _LRF_WS:
                trimmed_s += 1
            if trimmed_s >= e:
                continue

            if is_caput:
                caput_end_trimmed = e
                caput_span = _add_clause(trimmed_s, e)
                if caput_span is not None:
                    caputs.append((article.desig, caput_span))
            else:
                # Preserve exact zero-gap adjacent span for first paragraph right after caput.
                if (
                    idx_c == 1
                    and caput_end_trimmed is not None
                    and caput_end_trimmed == raw_s
                ):
                    _add_clause(caput_end_trimmed, e)
                _add_clause(trimmed_s, e)

            chunk_text = text[trimmed_s:e]
            sent_splits = [m.end() for m in _LRF_SENTENCE_SPLIT.finditer(chunk_text)]
            if sent_splits:
                sent_prev = 0
                for sp in sent_splits:
                    ss = trimmed_s + sent_prev
                    se = trimmed_s + sp
                    while ss < se and text[ss] in _LRF_WS:
                        ss += 1
                    span = _add_clause(ss, se)
                    if is_caput and sent_prev == 0 and span is not None:
                        caputs.append((article.desig, span))
                    sent_prev = sp
                ss = trimmed_s + sent_prev
                while ss < e and text[ss] in _LRF_WS:
                    ss += 1
                _add_clause(ss, e)

    return caputs, all_clauses


def _prepare_lrf_norm(
    meta: NormaMeta, parsed: ParsedNorma | None, min_date: int
) -> tuple[int, object, TextSpan, int, int] | None:
    if (
        parsed is None
        or not parsed.source_sha256
        or meta.tipo_sigla not in ("LO", "LC")
        or not meta.data
        or parsed.has_duplicate_scan
        or parsed.has_consolidated_history
    ):
        return None
    data_ev = catalog_field_evidence(meta, "data", "data_norma")
    date = decode_sanction_date_strict(data_ev.trecho_exato)
    if date is None or date < min_date:
        return None
    text = parsed._source_text
    sanction = _SANCTION_FORMULA_RE.search(text)
    if (
        sanction is None
        or not is_sanction_formula_strict(sanction[0])
        or not _signature_date_matches_catalog(text, date)
    ):
        return None
    sanction_span = parsed.slice_span(*sanction.span())
    if sanction_span is None:
        return None
    heading = _ART44_NONOPERATIVE_HEADING.search(text, sanction.end())
    body_end = heading.start() if heading is not None else len(text)
    operative_body = text[sanction.end() : body_end]
    if _LRF_NORM_CALAMITY_RE.search(operative_body):
        return None
    return date, data_ev, sanction_span, sanction.end(), body_end


def analyze_beneficio_fiscal_lrf_art14(
    catalog: list[NormaMeta], parsed_by_urn: dict[str, ParsedNorma]
) -> list[Achado]:
    """Detect textual contradictions with LRF art. 14 (LC 101/2000) in tax-benefit laws."""
    findings: list[Achado] = []
    for meta in catalog:
        parsed = parsed_by_urn.get(meta.urn)
        prep = _prepare_lrf_norm(meta, parsed, LRF_EFFECTIVE_DATE)
        if prep is None or parsed is None:
            continue
        date, data_ev, sanction_span, sanction_end, body_end = prep
        operative_body = parsed._source_text[sanction_end:body_end]
        if _LRF_ART14_COST_EXEMPTION_RE.search(operative_body):
            continue

        caputs, clauses = _extract_operative_clause_spans(
            parsed, sanction_end, body_end
        )
        benefit_candidates: list[tuple[int, TextSpan]] = []
        for desig, caput_span in caputs:
            decoded_art = decode_lrf_art14_benefit_clause(caput_span.trecho_exato)
            if decoded_art == desig:
                benefit_candidates.append((desig, caput_span))
        if len(benefit_candidates) != 1:
            continue
        benefit_art, benefit_span = benefit_candidates[0]

        waivers = [c for c in clauses if decode_lrf_art14_waiver_clause(c.trecho_exato)]
        waiver_span = waivers[0] if len(waivers) == 1 else None
        schedules = [
            (c, yrs)
            for c in clauses
            if (yrs := decode_lrf_art14_schedule_clause(c.trecho_exato)) is not None
        ]
        schedule_match = schedules[0] if len(schedules) == 1 else None
        routes = [
            (c, route)
            for c in clauses
            if (route := decode_lrf_art14_route_clause(c.trecho_exato))
            != "nao_especificada"
        ]
        has_route_i_anywhere = any(
            r in ("inciso_i", "incisos_i_e_ii") for _, r in routes
        )
        route_ii_spans = [c for c, r in routes if r == "inciso_ii"]
        route_ii_span = route_ii_spans[0] if len(route_ii_spans) == 1 else None

        fixed_starts = [
            (c, d)
            for c in clauses
            if (d := decode_lrf_art14_start_date_clause(c.trecho_exato)) is not None
        ]
        fixed_start_match = fixed_starts[0] if len(fixed_starts) == 1 else None
        pub_starts = [
            c
            for c in clauses
            if is_lrf_art14_publication_effective_clause(c.trecho_exato)
        ]
        pub_start_span = (
            pub_starts[0] if not fixed_starts and len(pub_starts) == 1 else None
        )
        comp_dates = [
            (c, d)
            for c in clauses
            if (d := decode_lrf_art14_compensation_date_clause(c.trecho_exato))
            is not None
        ]
        comp_date_match = comp_dates[0] if len(comp_dates) == 1 else None

        label = f"{meta.tipo_sigla} {meta.numero}/{meta.ano}"

        if waiver_span is not None:
            findings.append(
                Achado(
                    prefixo="lrf14",
                    categoria="beneficio_fiscal_lrf_art14",
                    grau="certo",
                    urn_origem=meta.urn,
                    norma_origem=label,
                    url_origem=meta.url_norma,
                    urn_alvo="",
                    norma_alvo="",
                    url_alvo="",
                    artigo=benefit_art,
                    paragrafo=0,
                    detalhe=(
                        f"{label} concede benefício tributário com renúncia de receita e dispensa "
                        "expressamente a observância do art. 14 da LRF (LC 101/2000). "
                        "O achado refere-se apenas à contradição textual na lei, sem afirmar ausência "
                        "de estudo externo no processo legislativo."
                    ),
                    trecho=waiver_span.trecho_exato,
                    payload={
                        "data_sancao": date,
                        "via": "nao_especificada",
                        "contradicao": "dispensa_expressa_art14",
                    },
                    evidencias=[
                        text_span_evidence(
                            meta, parsed, sanction_span, "formula_sancao"
                        ),
                        data_ev,
                        text_span_evidence(
                            meta, parsed, benefit_span, "beneficio_tributario"
                        ),
                        text_span_evidence(
                            meta, parsed, waiver_span, "contradicao_art14"
                        ),
                    ],
                    extracao="verificada_no_kernel",
                )
            )

        if (
            not has_route_i_anywhere
            and route_ii_span is not None
            and fixed_start_match is not None
            and comp_date_match is not None
        ):
            start_span, start_date = fixed_start_match
            comp_span, comp_date = comp_date_match
            if start_date < comp_date:
                findings.append(
                    Achado(
                        prefixo="lrf14",
                        categoria="beneficio_fiscal_lrf_art14",
                        grau="certo",
                        urn_origem=meta.urn,
                        norma_origem=label,
                        url_origem=meta.url_norma,
                        urn_alvo="",
                        norma_alvo="",
                        url_alvo="",
                        artigo=benefit_art,
                        paragrafo=0,
                        detalhe=(
                            f"{label} adota exclusivamente a via de compensação do art. 14, II, da LRF "
                            f"(LC 101/2000), mas fixa o início do benefício em {_format_dia(start_date)} "
                            f"antes da implementação da medida de compensação em {_format_dia(comp_date)}, "
                            "em afronta ao art. 14, § 2º, da LRF."
                        ),
                        trecho=comp_span.trecho_exato,
                        payload={
                            "data_sancao": date,
                            "via": "inciso_ii",
                            "contradicao": "vigencia_anterior_compensacao_inciso_ii",
                            "data_inicio": start_date,
                            "data_compensacao": comp_date,
                        },
                        evidencias=[
                            text_span_evidence(
                                meta, parsed, sanction_span, "formula_sancao"
                            ),
                            data_ev,
                            text_span_evidence(
                                meta, parsed, benefit_span, "beneficio_tributario"
                            ),
                            text_span_evidence(
                                meta, parsed, route_ii_span, "contradicao_art14"
                            ),
                            text_span_evidence(
                                meta, parsed, start_span, "data_inicio_beneficio"
                            ),
                            text_span_evidence(
                                meta, parsed, comp_span, "data_compensacao"
                            ),
                        ],
                        extracao="verificada_no_kernel",
                    )
                )

        if schedule_match is not None:
            sched_span, (y1, y2, y3) = schedule_match
            sched_start_span: TextSpan | None = None
            sched_start_date: int | None = None
            pub_ev = None
            if fixed_start_match is not None:
                sched_start_span, sched_start_date = fixed_start_match
            elif pub_start_span is not None and meta.data_publicacao:
                cand_pub_ev = catalog_field_evidence(
                    meta, "data_publicacao", "data_publicacao"
                )
                pub_date = decode_catalog_date_field_strict(
                    "data_publicacao", cand_pub_ev.trecho_exato
                )
                if pub_date is not None:
                    sched_start_span = pub_start_span
                    sched_start_date = pub_date
                    pub_ev = cand_pub_ev
            if (
                sched_start_span is not None
                and sched_start_date is not None
                and not lrf_art14_schedule_compatible(sched_start_date, y1, y2, y3)
            ):
                ano_base = sched_start_date // 10000
                evidencias = [
                    text_span_evidence(meta, parsed, sanction_span, "formula_sancao"),
                    data_ev,
                    text_span_evidence(
                        meta, parsed, benefit_span, "beneficio_tributario"
                    ),
                    text_span_evidence(meta, parsed, sched_span, "contradicao_art14"),
                    text_span_evidence(
                        meta, parsed, sched_start_span, "data_inicio_beneficio"
                    ),
                ]
                if pub_ev is not None:
                    evidencias.append(pub_ev)
                findings.append(
                    Achado(
                        prefixo="lrf14",
                        categoria="beneficio_fiscal_lrf_art14",
                        grau="certo",
                        urn_origem=meta.urn,
                        norma_origem=label,
                        url_origem=meta.url_norma,
                        urn_alvo="",
                        norma_alvo="",
                        url_alvo="",
                        artigo=benefit_art,
                        paragrafo=0,
                        detalhe=(
                            f"{label} fixa estimativa de impacto orçamentário-financeiro para os "
                            f"exercícios de {y1}, {y2} e {y3}, incompatível com o triênio exigido "
                            f"pelo art. 14, caput, da LRF ({ano_base}, {ano_base + 1} e {ano_base + 2}) "
                            f"a partir da vigência em {_format_dia(sched_start_date)}."
                        ),
                        trecho=sched_span.trecho_exato,
                        payload={
                            "data_sancao": date,
                            "via": "nao_especificada",
                            "contradicao": "cronograma_exercicios_incorreto",
                            "data_inicio": sched_start_date,
                            "ano1": y1,
                            "ano2": y2,
                            "ano3": y3,
                        },
                        evidencias=evidencias,
                        extracao="verificada_no_kernel",
                    )
                )

    return findings


def analyze_beneficio_pj_longo_prazo_lrf_art14a(
    catalog: list[NormaMeta], parsed_by_urn: dict[str, ParsedNorma]
) -> list[Achado]:
    """Detect >5-year corporate tax benefits sanctioned from 2026-01-01 violating LRF art. 14-A."""
    findings: list[Achado] = []
    for meta in catalog:
        parsed = parsed_by_urn.get(meta.urn)
        prep = _prepare_lrf_norm(meta, parsed, LC224_EFFECTIVE_DATE)
        if prep is None or parsed is None:
            continue
        date, data_ev, sanction_span, sanction_end, body_end = prep
        operative_body = parsed._source_text[sanction_end:body_end]
        if _LRF_ART14A_LONG_TERM_INV_RE.search(operative_body):
            continue

        caputs, clauses = _extract_operative_clause_spans(
            parsed, sanction_end, body_end
        )
        label = f"{meta.tipo_sigla} {meta.numero}/{meta.ano}"
        seen_articles: set[int] = set()

        for desig, benefit_span in caputs:
            if desig in seen_articles:
                continue
            if decode_lrf_art14_benefit_clause(benefit_span.trecho_exato) != desig:
                continue

            # Candidate clauses linked to this exact granting article (caput first).
            linked_clauses = [benefit_span] + [
                c
                for c in clauses
                if c != benefit_span
                and lrf_art14a_clause_links_article(desig, benefit_span, c)
            ]

            pj_span = next(
                (
                    c
                    for c in linked_clauses
                    if decode_lrf_art14a_beneficiary_clause(c.trecho_exato)
                    == "pessoa_juridica"
                ),
                None,
            )
            if pj_span is None:
                continue

            dur_match = next(
                (
                    (c, dur)
                    for c in linked_clauses
                    if (dur := decode_lrf_art14a_duration_clause(c.trecho_exato))
                    is not None
                    and dur[0] in ("vigencia_beneficio", "diferimento_tributario")
                    and dur[1] > 60
                ),
                None,
            )
            if dur_match is None:
                continue

            dur_span, (tipo_prazo, prazo_meses) = dur_match
            seen_articles.add(desig)
            findings.append(
                Achado(
                    prefixo="lrf14a",
                    categoria="beneficio_pj_longo_prazo_lrf_art14a",
                    grau="certo",
                    urn_origem=meta.urn,
                    norma_origem=label,
                    url_origem=meta.url_norma,
                    urn_alvo="",
                    norma_alvo="",
                    url_alvo="",
                    artigo=desig,
                    paragrafo=0,
                    detalhe=(
                        f"{label} (sancionada em {_format_dia(date)}) concede benefício tributário "
                        f"a pessoa jurídica com prazo de {prazo_meses} meses, superior ao limite de "
                        "5 anos (60 meses) estabelecido pelo art. 14-A da LRF (LC 224/2025), sem "
                        "ressalva de investimento de longo prazo ou calamidade/emergência pública."
                    ),
                    trecho=dur_span.trecho_exato,
                    payload={
                        "data_sancao": date,
                        "tipo_prazo": tipo_prazo,
                        "prazo_meses": prazo_meses,
                    },
                    evidencias=[
                        text_span_evidence(
                            meta, parsed, sanction_span, "formula_sancao"
                        ),
                        data_ev,
                        text_span_evidence(
                            meta, parsed, benefit_span, "beneficio_tributario"
                        ),
                        text_span_evidence(meta, parsed, pj_span, "beneficiario_pj"),
                        text_span_evidence(meta, parsed, dur_span, "prazo_beneficio"),
                    ],
                    extracao="verificada_no_kernel",
                )
            )

    return findings
