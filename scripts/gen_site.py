"""Generate the static dashboard bundle from a city's data and results."""

from __future__ import annotations

import argparse
from collections.abc import Callable, Mapping
from datetime import date
from functools import lru_cache, partial

try:
    import fcntl
except ImportError:  # pragma: no cover - non-POSIX
    fcntl = None  # type: ignore[assignment]
import hashlib
import json
import math
import os
import re
import shutil
import sqlite3
import struct
import time
import zlib
from html import escape as html_escape
from pathlib import Path
from string import Template
from typing import Literal, overload
from urllib.parse import urlsplit

from scripts.categorize import TOPIC_LABELS, categorize_law
from scripts.city_config import (
    DEFAULT_REPO_URL,
    CityConfig,
    CityRegistry,
    PlannedCity,
    add_city_argument,
    city_from_registry,
    is_city_lean_module,
    load_registry,
)
from scripts.extract_text import (
    classify_published_norma_text,
    decode_published_norma_text,
    published_norma_text_sha256,
)
from scripts.legislaturas import (
    backfill_legislature_mayors,
    compute_legislature_aggregates,
    resolve_norm_date,
    resolve_origin_law_ids,
)
from scripts.site_footer import FEEDBACK_EMAIL as FEEDBACK_EMAIL
from scripts.site_footer import FEEDBACK_LINK_TEXT as FEEDBACK_LINK_TEXT
from scripts.site_footer import (
    append_footer_css,
    feedback_mailto_url,
    render_city_glossary_slot,
    render_city_source_slot,
    render_site_footer,
)
from scripts.site_shell import (
    PageSocialMeta,
    render_not_found_content,
    render_site_shell,
)
from scripts.sources.google_drive import strip_appended_publication_pages
from scripts.text_quality import (
    QUALITY_REASON_META,
    compact_quality,
    score_text_quality,
)
from scripts.text_utils import normalize_ascii

EVIDENCE_META = {
    "source_extracted": (
        "Dado extraído",
        "O pipeline extraiu texto ou metadados. Nenhuma regra foi checada para este dado.",
    ),
    "structurally_checked": (
        "",
        "O analisador aplicou uma regra aos valores extraídos. Este resultado não confirma a extração nem registra uma checagem do kernel.",
    ),
    "kernel_verified": (
        "Proposição codificada verificada pelo Lean",
        "O kernel do Lean aceitou a proposição sobre os valores codificados. Isso não confirma que esses valores correspondam ao texto ou aos metadados da fonte.",
    ),
}

EVIDENCE_UNKNOWN = (
    "Evidência não registrada",
    "Este artefato não registra um estado de evidência reconhecido. Não presuma verificação pelo kernel nem fidelidade à fonte.",
)

SEVERITY_META = {
    "high": "Crítico",
    "med": "Médio",
    "low": "Baixo",
}

CATEGORY_META = {
    "comando_alterador_divergente": (
        "Comando alterador divergente",
        "high",
        "Divergência entre o dispositivo declarado no comando alterador e o dispositivo transcrito (LC 95/1998, art. 12, III; CF/88, art. 5º, caput e XXXVI).",
        34,
    ),
    "anterioridade_e_irretroatividade_tributaria": (
        "Violação da anterioridade tributária anual, nonagesimal ou irretroatividade",
        "high",
        "Lei municipal institui ou majora tributo com efeitos retroativos, vigência imediata ou vacatio inferior a 90 dias, violando CF/88 art. 150, III, 'a', 'b' e 'c' (observada a exceção do § 1º para base de cálculo do IPTU) e CTN art. 104.",
        36,
    ),
    "hierarquia_normativa": (
        "Hierarquia normativa",
        "high",
        "Lei de hierarquia menor tenta alterar ou revogar norma superior (como Lei Ordinária alterando Lei Complementar).",
        19,
    ),
    "colisao_normativa_simultanea": (
        "Colisão normativa simultânea",
        "high",
        "Duas normas distintas que entram em vigor na mesma data atuam simultaneamente sobre o mesmo dispositivo (LINDB art. 2º, § 1º), ou o mesmo ato simultaneamente altera e revoga o mesmo dispositivo (LC 95/1998 arts. 9º e 12).",
        29,
    ),
    "vinculacao_salario_minimo": (
        "Vinculação ao salário mínimo",
        "high",
        "Vinculação de remuneração, bolsa, auxílio, subsídio ou taxa ao salário mínimo (vedada pela CF/88, art. 7º, IV, e Súmula Vinculante nº 4/STF; excluídas multas administrativas, STF Tema 1.244).",
        30,
    ),
    "delegacao_decreto_reserva_legal": (
        "Delegação a Decreto em matéria sob reserva legal estrita (multas e tributos)",
        "high",
        "Lei delega a Decreto a fixação de multas sem faixa legal, reduções tributárias ou atualização da Tabela de Valores do IPTU sem índice oficial (CF/88 art. 5º, II e art. 150, I e § 6º; CTN art. 97, II, V e VI; Súmula 160/STJ).",
        32,
    ),
    "quorum_insuficiente": (
        "Quórum insuficiente",
        "high",
        "Votação registrada como aprovada no SAPL com votos favoráveis abaixo do quórum exigido pela regra selecionada.",
        20,
    ),
    "credito_adicional_soma_incorreta": (
        "Soma orçamentária",
        "high",
        "Total declarado de crédito adicional não bate com a soma das dotações listadas na lei.",
        21,
    ),
    "credito_adicional_sem_fonte_ou_ilimitado": (
        "Crédito adicional sem limite de valor, sem fonte legal ou com cobertura insuficiente",
        "high",
        "Autoriza crédito adicional suplementar ou especial sem teto monetário (CF/88, art. 167, VII), sem fonte legal do art. 43 da Lei 4.320/1964 ou delegando a escolha a Decreto (CF/88, art. 167, V), ou com cobertura inferior ao crédito autorizado.",
        31,
    ),
    "numeral_extenso_divergente": (
        "Numeral por extenso",
        "high",
        "Valor numérico (valor monetário ou percentual) diverge do valor escrito por extenso entre parênteses.",
        8,
    ),
    "remissao_artigo_inexistente": (
        "Artigo inexistente",
        "high",
        "Norma cita um número de artigo que não aparece no texto extraído da norma referenciada.",
        22,
    ),
    "remissao_artigo_revogado": (
        "Artigo revogado",
        "high",
        "Lei em vigor cita um artigo que já foi revogado.",
        23,
    ),
    "data_impossivel": (
        "Data impossível",
        "high",
        "Texto registra uma data que não existe no calendário (como 31 de novembro).",
        17,
    ),
    "publicacao_anterior_sancao": (
        "Publicação < sanção",
        "high",
        "Catálogo oficial registra data de publicação anterior à data de assinatura (sanção).",
        13,
    ),
    "vigencia_anterior_sancao": (
        "Vigência < sanção",
        "high",
        "Cláusula de vigência com data fixa anterior à sanção/publicação sem retroatividade expressa (LINDB art. 1º; LC 95/1998 art. 8º; CF/88 art. 5º, XXXVI).",
        28,
    ),
    "multa_faixa_invertida": (
        "Multa com faixa invertida",
        "high",
        "Valor mínimo da multa é maior que o valor máximo na mesma cláusula (erro aritmético de redação).",
        24,
    ),
    "anexo_normativo_ausente": (
        "Anexo normativo ausente",
        "high",
        "Anexo ou tabela essencial referenciado no texto mas ausente do ato publicado (CF/88 art. 37, LINDB art. 1º, LC 95/1998 art. 3º). Distingue-se omissão de publicação oficial de eventual arquivamento separado no portal SAPL.",
        33,
    ),
    "multa_faixas_incompativeis": (
        "Faixas de multa incompatíveis",
        "med",
        "Duas cláusulas com descritores textuais coincidentes (infração referenciada, unidade, sujeito e qualificadores) fixam faixas de multa disjuntas sem sobreposição.",
        25,
    ),
    "paragrafo_unico_com_numerado": (
        "Parágrafo único + §",
        "med",
        "Mesmo artigo declara 'Parágrafo único' junto com parágrafos numerados (viola a LC 95/1998, art. 10).",
        9,
    ),
    "revogacao_duplicada": (
        "Revogação duplicada",
        "med",
        "Revoga uma lei que outra norma anterior já havia revogado.",
        18,
    ),
    "remissao_futura": (
        "Remissão futura",
        "med",
        "Lei cita outra norma cuja data de sanção no catálogo é posterior à sua própria data de sanção.",
        16,
    ),
    "remissao_norma_revogada": (
        "Remissão e revogação",
        "med",
        "Lei cita outra norma com cláusula operativa de revogação ou aviso no cabeçalho consolidado. O aviso no cabeçalho, isoladamente, não comprova revogação operativa nem sua data.",
        5,
    ),
    "remissao_dispositivo_duplicado": (
        "Remissão a dispositivo duplicado",
        "med",
        "A norma cita um dispositivo cuja designação aparece mais de uma vez na mesma lei ou dentro do mesmo dispositivo pai, sem indicar a ocorrência pretendida.",
        37,
    ),
    "prazo_vencido_na_publicacao": (
        "Prazo vencido",
        "med",
        "Texto fixa prazo anterior à data de publicação registrada no catálogo (ou à data de sanção quando a publicação não consta).",
        26,
    ),
    "clausula_revogacao_generica": (
        "Revogação genérica",
        "low",
        "Usa 'revogam-se as disposições em contrário' sem indicar qual lei acabou (proibido pela LC 107/2001).",
        2,
    ),
    "numeracao_duplicada": (
        "Numeração duplicada",
        "low",
        "Repete o mesmo número de artigo mais de uma vez dentro da mesma lei.",
        12,
    ),
    "formatacao_artigo_lc95": (
        "Formatação de artigo (LC 95)",
        "low",
        "Formatação de artigo diverge da LC 95/1998, art. 10, I (abreviatura 'Art.', ordinal até 9º e cardinal a partir de 10).",
        1,
    ),
    "salto_numeracao_artigo": (
        "Salto de artigo",
        "low",
        "Pula número de artigo na sequência da lei (anomalia redacional da LC 95/1998).",
        6,
    ),
    "paragrafo_unico_numerado": (
        "§ 1º isolado",
        "low",
        "Artigo possui apenas § 1º sem outros parágrafos numerados, embora a LC 95/1998 (art. 10, II) preveja 'Parágrafo único'.",
        7,
    ),
    "paragrafo_duplicado": (
        "Parágrafo duplicado",
        "low",
        "Repete o mesmo número de parágrafo dentro do mesmo artigo.",
        15,
    ),
    "salto_numeracao_paragrafo": (
        "Salto de parágrafo",
        "low",
        "Pula número de parágrafo na sequência do mesmo artigo.",
        14,
    ),
    "inciso_duplicado": (
        "Inciso duplicado",
        "low",
        "Repete o mesmo algarismo romano de inciso dentro do mesmo dispositivo.",
        4,
    ),
    "salto_numeracao_inciso": (
        "Salto de inciso",
        "low",
        "Pula algarismo romano de inciso na sequência do mesmo dispositivo.",
        3,
    ),
    "alinea_duplicada": (
        "Alínea duplicada",
        "low",
        "Repete a mesma letra de alínea dentro do mesmo inciso.",
        10,
    ),
    "salto_numeracao_alinea": (
        "Salto de alínea",
        "low",
        "Pula letra de alínea na sequência do mesmo inciso.",
        11,
    ),
    "palavra_repetida": (
        "Palavra repetida",
        "low",
        "Texto extraído apresenta a mesma palavra repetida em sequência (pode refletir digitação no original ou artefato de extração/OCR).",
        27,
    ),
    "despesa_pessoal_periodo_eleitoral_lrf": (
        "Despesa de pessoal em período eleitoral (LRF)",
        "high",
        "Lei sancionada ou promulgada nos últimos 180 dias do mandato, ou com parcelas implementadas após o término do mandato, que eleva subsídios de agentes políticos (incisos II e III) ou reajusta planos de carreira com aumento comprovado de despesa (incisos II, III e IV) em afronta ao art. 21 da LRF (LC 101/2000 e LC 173/2020).",
        35,
    ),
    "receita_alienacao_despesa_corrente_lrf": (
        "Receita de alienação destinada a despesa corrente (LRF)",
        "high",
        "Lei destina receita de alienação de patrimônio público a despesa corrente em afronta ao art. 44 da LRF (LC 101/2000). O achado não afirma execução financeira.",
        38,
    ),
    "beneficio_fiscal_lrf_art14": (
        "Benefício fiscal em contradição com o art. 14 da LRF",
        "high",
        "Lei que concede benefício tributário com renúncia de receita dispensa expressamente o art. 14 da LRF (LC 101/2000), fixa cronograma de impacto incompatível com o triênio legal ou inicia vigência antes da compensação na via exclusiva do inciso II. O achado não afirma ausência de estudo externo.",
        39,
    ),
    "beneficio_pj_longo_prazo_lrf_art14a": (
        "Benefício fiscal a PJ acima de 5 anos (LRF art. 14-A)",
        "high",
        "Lei sancionada a partir de 2026-01-01 concede benefício tributário ou diferimento a pessoa jurídica com prazo superior a 5 anos (60 meses), sem ressalva de investimento de longo prazo ou calamidade/emergência pública, em afronta ao art. 14-A da LRF (LC 224/2025).",
        40,
    ),
    "subvencao_lrf_art26": (
        "Subvenção ou auxílio em contradição com o art. 26 da LRF",
        "high",
        "Lei que destina recursos públicos ao setor privado contradiz expressamente condição ou teto fixado pela LDO do mesmo exercício, ou vincula a subvenção a dotação da LOA ou crédito adicional destinada exclusivamente a outro beneficiário ou finalidade, em afronta ao art. 26 da LRF (LC 101/2000). O achado não afirma ausência de previsão orçamentária externa nem irregularidade contábil.",
        41,
    ),
}

CATEGORY_GROUPS: tuple[tuple[str, tuple[str, ...]], ...] = (
    (
        "Direito constitucional (CF/88)",
        (
            "anterioridade_e_irretroatividade_tributaria",
            "vinculacao_salario_minimo",
            "delegacao_decreto_reserva_legal",
        ),
    ),
    (
        "Finanças públicas (LRF e Lei 4.320/1964)",
        (
            "despesa_pessoal_periodo_eleitoral_lrf",
            "receita_alienacao_despesa_corrente_lrf",
            "beneficio_fiscal_lrf_art14",
            "beneficio_pj_longo_prazo_lrf_art14a",
            "subvencao_lrf_art26",
            "credito_adicional_soma_incorreta",
            "credito_adicional_sem_fonte_ou_ilimitado",
        ),
    ),
    (
        "Técnica legislativa (LC 95/1998 e LC 107/2001)",
        (
            "clausula_revogacao_generica",
            "comando_alterador_divergente",
            "formatacao_artigo_lc95",
            "paragrafo_unico_com_numerado",
            "paragrafo_unico_numerado",
        ),
    ),
    (
        "Estrutura e numeração",
        (
            "numeracao_duplicada",
            "salto_numeracao_artigo",
            "paragrafo_duplicado",
            "salto_numeracao_paragrafo",
            "inciso_duplicado",
            "salto_numeracao_inciso",
            "alinea_duplicada",
            "salto_numeracao_alinea",
        ),
    ),
    (
        "Datas e cronologia",
        (
            "data_impossivel",
            "publicacao_anterior_sancao",
            "vigencia_anterior_sancao",
            "prazo_vencido_na_publicacao",
        ),
    ),
    (
        "Remissões e anexos",
        (
            "remissao_artigo_inexistente",
            "remissao_artigo_revogado",
            "remissao_dispositivo_duplicado",
            "remissao_futura",
            "remissao_norma_revogada",
            "anexo_normativo_ausente",
        ),
    ),
    (
        "Conflitos entre normas e revogações",
        (
            "hierarquia_normativa",
            "colisao_normativa_simultanea",
            "revogacao_duplicada",
        ),
    ),
    (
        "Votação e quórum",
        ("quorum_insuficiente",),
    ),
    (
        "Faixas de multa",
        (
            "multa_faixa_invertida",
            "multa_faixas_incompativeis",
        ),
    ),
    (
        "Redação e digitação",
        (
            "numeral_extenso_divergente",
            "palavra_repetida",
        ),
    ),
)

RE_NORMA_LABEL = re.compile(r"^([A-Z]+)\s+.+?/(\d{4})$")
RE_TOKEN = re.compile(r"[a-z0-9]{3,}")
SEARCH_SHARDS = 64
STOPWORDS = frozenset(
    {
        "que",
        "para",
        "com",
        "dos",
        "das",
        "nos",
        "nas",
        "por",
        "uma",
        "uns",
        "umas",
        "pelo",
        "pela",
        "pelos",
        "pelas",
        "como",
        "mais",
        "mas",
        "nao",
        "seu",
        "sua",
        "seus",
        "suas",
        "esta",
        "este",
        "isto",
        "isso",
        "aquele",
        "aquela",
        "entre",
        "sobre",
        "ate",
        "sem",
        "sob",
        "aos",
        "foi",
        "sao",
        "ser",
        "tem",
        "ter",
        "num",
        "numa",
    }
)


def _tokenize(text: str) -> set[str]:
    norm = normalize_ascii(text)
    return {t for t in RE_TOKEN.findall(norm) if t not in STOPWORDS and len(t) <= 32}


def _fnv1a32(token: str) -> int:
    h = 2166136261
    for b in token.encode("ascii", "ignore"):
        h ^= b
        h = (h * 16777619) & 0xFFFFFFFF
    return h


def _resolve_norm_link_ids(
    records: list[dict],
    catalog: list[dict],
    base_ids: list[int | None] | None = None,
) -> list[int | None]:
    """Resolve norm link IDs via URN lookup with exact unique url_norma fallback when URN is not ambiguous."""
    resolved = (
        list(base_ids)
        if base_ids is not None
        else resolve_origin_law_ids(records, catalog)
    )
    if not catalog:
        return resolved

    urn_counts: dict[str, int] = {}
    by_url: dict[str, list[int]] = {}
    for entry in catalog:
        raw_sid = entry.get("source_id")
        if raw_sid is None or isinstance(raw_sid, bool):
            continue
        sid = int(raw_sid)
        urn = str(entry.get("urn") or "").strip()
        if urn:
            urn_counts[urn] = urn_counts.get(urn, 0) + 1
        url_norma = str(entry.get("url_norma") or "").strip()
        if url_norma:
            by_url.setdefault(url_norma, []).append(sid)

    for idx, item in enumerate(records):
        if resolved[idx] is not None:
            continue
        urn = str(item.get("urn_origem") or "").strip()
        if urn and urn_counts.get(urn, 0) > 1:
            continue
        url = str(item.get("url_origem") or "").strip()
        if not url:
            continue
        url_matches = by_url.get(url) or []
        if len(url_matches) == 1:
            resolved[idx] = url_matches[0]
    return resolved


CACHE_FILENAME = ".gen_site_cache.sqlite3"
CACHE_SCHEMA_VERSION = 3
_RACY_CLEAN_NS = 1_000_000_000
_CACHE_CONNECT_TIMEOUT = 5.0
_SEARCH_MANIFEST_REL_PATH = "search/.manifest"
_CACHE_CODE_FILES = (
    Path(__file__).resolve(),
    Path(__file__).resolve().parent / "text_quality.py",
    Path(__file__).resolve().parent / "categorize.py",
    Path(__file__).resolve().parent / "extract_text.py",
    Path(__file__).resolve().parent / "sources" / "google_drive.py",
)

_CACHE_SCHEMA_SQL = """
CREATE TABLE IF NOT EXISTS meta (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS laws (
    sid INTEGER PRIMARY KEY,
    ano INTEGER NOT NULL,
    txt_exists INTEGER NOT NULL,
    mtime_ns INTEGER NOT NULL,
    size INTEGER NOT NULL,
    ctime_ns INTEGER NOT NULL,
    ino INTEGER NOT NULL,
    txt_sha256 TEXT NOT NULL,
    meta_sig TEXT NOT NULL,
    usable INTEGER NOT NULL,
    topic TEXT NOT NULL,
    quality_json TEXT NOT NULL,
    tokens_blob BLOB NOT NULL
);
CREATE TABLE IF NOT EXISTS outputs (
    docs_dir TEXT NOT NULL,
    rel_path TEXT NOT NULL,
    input_sig TEXT NOT NULL,
    content_hash TEXT NOT NULL,
    file_size INTEGER NOT NULL,
    file_mtime_ns INTEGER NOT NULL,
    PRIMARY KEY (docs_dir, rel_path)
);
"""


def _compute_cache_code_sig(
    exempt_mixed_case: frozenset[str],
    place_anchors: frozenset[str],
    clean_text_name: str = "",
) -> str:
    h = hashlib.sha256()
    h.update(f"schema={CACHE_SCHEMA_VERSION}\0".encode())
    h.update(
        json.dumps(
            [sorted(exempt_mixed_case), sorted(place_anchors), clean_text_name]
        ).encode()
    )
    for path in _CACHE_CODE_FILES:
        h.update(path.name.encode("utf-8"))
        h.update(b"\0")
        h.update(path.read_bytes())
        h.update(b"\0")
    return h.hexdigest()


def _is_sqlite_corrupt_error(exc: sqlite3.DatabaseError) -> bool:
    code = getattr(exc, "sqlite_errorcode", None)
    if isinstance(code, int):
        return (code & 0xFF) in (11, 26)
    msg = str(exc).lower()
    return (
        "file is not a database" in msg
        or "database disk image is malformed" in msg
        or "malformed" in msg
        or "corrupt" in msg
    )


def _unlink_cache_files(cache_path: Path) -> None:
    for suffix in ("", "-wal", "-shm", "-journal"):
        p = Path(f"{cache_path}{suffix}")
        try:
            p.unlink()
        except OSError:
            pass


def _try_unlink_corrupt_cache(cache_path: Path) -> bool:
    if not cache_path.exists():
        return True
    if fcntl is None:
        _unlink_cache_files(cache_path)
        return True
    try:
        with cache_path.open("r+b") as fh:
            fcntl.lockf(fh.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
            _unlink_cache_files(cache_path)
            return True
    except (BlockingIOError, OSError):
        return False


def _open_site_cache(cache_path: Path, code_sig: str) -> sqlite3.Connection | None:
    for attempt in range(2):
        conn: sqlite3.Connection | None = None
        try:
            conn = sqlite3.connect(cache_path, timeout=_CACHE_CONNECT_TIMEOUT)
            conn.execute("PRAGMA synchronous = NORMAL")
            conn.executescript(_CACHE_SCHEMA_SQL)
            row = conn.execute(
                "SELECT value FROM meta WHERE key = 'code_sig'"
            ).fetchone()
            if row is None or row[0] != code_sig:
                conn.execute("DELETE FROM laws")
                conn.execute("DELETE FROM outputs")
                conn.execute(
                    "INSERT OR REPLACE INTO meta(key, value) VALUES ('code_sig', ?)",
                    (code_sig,),
                )
                conn.commit()
            return conn
        except sqlite3.DatabaseError as exc:
            if conn is not None:
                try:
                    conn.close()
                except sqlite3.Error:
                    pass
            if (
                attempt == 0
                and _is_sqlite_corrupt_error(exc)
                and _try_unlink_corrupt_cache(cache_path)
            ):
                continue
            return None
    return None


def _is_output_valid_on_disk(
    path: Path, expected_size: int, expected_mtime_ns: int
) -> bool:
    try:
        st = path.stat()
    except OSError:
        return False
    return st.st_size == expected_size and st.st_mtime_ns == expected_mtime_ns


def _scan_txt_stats(txt_dir: Path) -> dict[int, tuple[int, int, int, int, Path]]:
    stats: dict[int, tuple[int, int, int, int, Path]] = {}
    if not txt_dir.is_dir():
        return stats
    with os.scandir(txt_dir) as it:
        for entry in it:
            name = entry.name
            if not name.endswith(".txt"):
                continue
            sid_str = name[:-4]
            if not sid_str.isascii() or not sid_str.isdigit():
                continue
            sid = int(sid_str)
            if sid_str != str(sid):
                continue
            try:
                if not entry.is_file():
                    continue
                st = entry.stat()
            except OSError:
                continue
            stats[sid] = (
                st.st_mtime_ns,
                st.st_size,
                st.st_ctime_ns,
                st.st_ino,
                Path(entry.path),
            )
    return stats


def _write_versioned_bytes(path: Path, data: bytes) -> str:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    return hashlib.sha256(data).hexdigest()[:8]


def _build_search_shards(postings: dict[str, list[int]]) -> list[dict[str, list[int]]]:
    shards: list[dict[str, list[int]]] = [{} for _ in range(SEARCH_SHARDS)]
    for tok, sids in postings.items():
        shards[_fnv1a32(tok) & (SEARCH_SHARDS - 1)][tok] = sorted(set(sids))
    return shards


def _cleanup_orphan_txt_years(
    out_txt_dir: Path,
    active_year_names: set[str],
) -> list[str]:
    removed_rel_paths: list[str] = []
    if not out_txt_dir.is_dir():
        return removed_rel_paths
    for existing in out_txt_dir.glob("*.json"):
        if existing.stem not in active_year_names:
            try:
                existing.unlink()
            except OSError:
                continue
            removed_rel_paths.append(f"txt/{existing.name}")
    return removed_rel_paths


def _finite_float(val: object) -> float | None:
    if isinstance(val, bool) or not isinstance(val, (int, float)):
        return None
    try:
        f = float(val)
    except OverflowError:
        return None
    return f if math.isfinite(f) else None


_AI_DRAFTING_SCHEMA_VERSION = "v3"
_AI_DRAFTING_PROMPT_VERSION = "v3"
_AI_DRAFTING_TARGET = "norma_text"
_AI_DRAFTING_EVIDENCIA = "heuristic_unverified"
_AI_DRAFTING_SHA256_RE = re.compile(r"^[0-9a-f]{64}$")
_RELATIONSHIPS_SCHEMA_VERSION = 1


def _load_relationships_asset(resultados_dir: Path) -> bytes | None:
    """Optionally load and compact ``relationships.json`` for lazy modal lookup.

    Missing or malformed files fall back cleanly to ``None`` so callers omit
    ``SITE_ASSETS.relationships`` and preserve the absent-catalog manifest.
    """
    path = resultados_dir / "relationships.json"
    if not path.is_file():
        return None
    try:
        raw = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return None
    if not isinstance(raw, dict):
        return None
    if raw.get("schema_version") != _RELATIONSHIPS_SCHEMA_VERSION:
        return None
    rels = raw.get("relationships")
    gens = raw.get("generic_revocations")
    if not isinstance(rels, list) or not isinstance(gens, list):
        return None

    by_id: dict[str, dict[str, list[dict]]] = {}

    def _bucket(sid: int) -> dict[str, list[dict]]:
        key = str(sid)
        entry = by_id.get(key)
        if entry is None:
            entry = {"out": [], "in": [], "gen": []}
            by_id[key] = entry
        return entry

    for rel in rels:
        if not isinstance(rel, dict):
            continue
        src_id = rel.get("source_id")
        tgt_id = rel.get("target_id")
        tgt_resolved = bool(rel.get("target_resolved"))
        kind = str(rel.get("kind") or "outro")
        scope = str(rel.get("scope") or "norma")
        disp = str(rel.get("dispositivo") or "")
        prov = str(rel.get("provenance") or "")
        ev = rel.get("evidence") if isinstance(rel.get("evidence"), dict) else {}
        trecho = str(ev.get("trecho") or "")[:240]
        from_mixed = bool(ev.get("from_mixed_generic_clause"))

        if isinstance(src_id, int) and src_id > 0 and rel.get("source_urn"):
            out_item: dict[str, object] = {
                "tid": tgt_id if (tgt_resolved and isinstance(tgt_id, int)) else None,
                "tl": str(rel.get("target_label") or ""),
                "k": kind,
                "s": scope,
                "d": disp,
                "p": prov,
            }
            if from_mixed:
                out_item["m"] = True
            if trecho:
                out_item["t"] = trecho
            if prov == "sapl_normarelacionada":
                sa = str(ev.get("sapl_descricao_ativa") or "")
                if sa:
                    out_item["sa"] = sa
            _bucket(src_id)["out"].append(out_item)

        if (
            tgt_resolved
            and isinstance(tgt_id, int)
            and tgt_id > 0
            and rel.get("target_urn")
        ):
            src_resolved = bool(rel.get("source_urn"))
            in_item: dict[str, object] = {
                "sid": src_id if (src_resolved and isinstance(src_id, int)) else None,
                "sl": str(rel.get("source_label") or ""),
                "k": kind,
                "s": scope,
                "d": disp,
                "p": prov,
            }
            if from_mixed:
                in_item["m"] = True
            if trecho:
                in_item["t"] = trecho
            if prov == "sapl_normarelacionada":
                sp = str(ev.get("sapl_descricao_passiva") or "")
                if sp:
                    in_item["sp"] = sp
            _bucket(tgt_id)["in"].append(in_item)

    for gen in gens:
        if not isinstance(gen, dict):
            continue
        src_id = gen.get("source_id")
        if not (isinstance(src_id, int) and src_id > 0):
            continue
        raw_cands = gen.get("candidates")
        compact_cands: list[dict[str, object]] = []
        if isinstance(raw_cands, list):
            for c in raw_cands:
                if not isinstance(c, dict):
                    continue
                c_tid = c.get("target_id")
                compact_cands.append(
                    {
                        "tid": c_tid if isinstance(c_tid, int) and c_tid > 0 else None,
                        "tl": str(c.get("target_label") or ""),
                        "r": str(c.get("reason") or "")[:200],
                    }
                )
        gen_item: dict[str, object] = {
            "c": str(gen.get("clause") or "")[:240],
            "m": bool(gen.get("has_explicit_named_targets")),
            "cand": compact_cands,
        }
        _bucket(src_id)["gen"].append(gen_item)

    sources_raw = raw.get("sources") if isinstance(raw.get("sources"), dict) else {}
    explicit_src = (
        sources_raw.get("explicit_text")
        if isinstance(sources_raw.get("explicit_text"), dict)
        else {}
    )
    sapl_src = (
        sources_raw.get("sapl_normarelacionada")
        if isinstance(sources_raw.get("sapl_normarelacionada"), dict)
        else {}
    )
    compact_payload = {
        "v": _RELATIONSHIPS_SCHEMA_VERSION,
        "sources": {
            "explicit_text": str(explicit_src.get("status") or "evaluated"),
            "sapl_normarelacionada": str(sapl_src.get("status") or "not_fetched"),
        },
        "by_id": {k: by_id[k] for k in sorted(by_id, key=int)},
    }
    return json.dumps(
        compact_payload,
        ensure_ascii=True,
        separators=(",", ":"),
    ).encode("utf-8")


def _load_ai_drafting(
    resultados_dir: Path,
) -> tuple[dict[int, tuple[str, dict]], dict | None]:
    """Optionally load heuristic AI-drafting scores from the city's results.

    Returns ``(by_sid, meta)``, where ``by_sid`` maps ``source_id`` to
    ``(expected_text_sha256, compact_scores)``. Missing, malformed, or legacy
    (non-v3 / non-``norma_text``) files fall back cleanly to ``({}, None)``.
    Never touches Lean 4 formal findings.
    """
    path = resultados_dir / "ai_drafting.json"
    if not path.is_file():
        return {}, None
    try:
        raw = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return {}, None
    if not isinstance(raw, dict):
        return {}, None
    if (
        raw.get("schema_version") != _AI_DRAFTING_SCHEMA_VERSION
        or raw.get("prompt_version") != _AI_DRAFTING_PROMPT_VERSION
        or raw.get("target") != _AI_DRAFTING_TARGET
        or raw.get("evidencia") != _AI_DRAFTING_EVIDENCIA
    ):
        return {}, None
    items = raw.get("items")
    if not isinstance(items, list):
        return {}, None

    model = str(raw.get("model") or "jev-1.14.0").strip() or "jev-1.14.0"
    threshold_val = _finite_float(raw.get("threshold"))
    threshold = (
        threshold_val
        if threshold_val is not None and 0.0 <= threshold_val <= 1.0
        else 0.5
    )

    by_sid: dict[int, tuple[str, dict]] = {}
    for item in items:
        if not isinstance(item, dict) or item.get("status") != "ok":
            continue
        if (
            item.get("evidencia") != _AI_DRAFTING_EVIDENCIA
            or item.get("target") != _AI_DRAFTING_TARGET
            or item.get("truncated") is True
        ):
            continue
        sid = item.get("norma_source_id")
        if isinstance(sid, bool) or not isinstance(sid, int) or sid <= 0:
            continue
        text_sha256 = item.get("text_sha256")
        if not isinstance(text_sha256, str) or not _AI_DRAFTING_SHA256_RE.match(
            text_sha256
        ):
            continue
        scores = item.get("scores")
        if not isinstance(scores, dict):
            continue
        ai_drafted = _finite_float(scores.get("ai_drafted"))
        if ai_drafted is None or not (0.0 <= ai_drafted <= 1.0):
            continue

        compact: dict[str, object] = {
            "s": round(ai_drafted * 100),
        }
        ai_likelihood = _finite_float(scores.get("ai_likelihood"))
        if ai_likelihood is not None and 0.0 <= ai_likelihood <= 4.0:
            compact["l"] = round(ai_likelihood, 2)
        for src_key, dst_key in (
            ("llm_prose_style", "p"),
            ("federal_or_model_template", "t"),
            ("ocr_artifacts", "o"),
        ):
            v = _finite_float(scores.get(src_key))
            if v is not None and 0.0 <= v <= 1.0:
                compact[dst_key] = round(v * 100)

        by_sid[sid] = (text_sha256, compact)

    if not by_sid:
        return {}, None
    return by_sid, {"model": model, "threshold": threshold}


def generate_catalog_assets(
    data_dir: Path,
    achados: list[dict],
    resumo: dict,
    docs_dir: Path,
    topics_out: dict[str, str] | None = None,
    origin_ids_out: list[int | None] | None = None,
    catalog_out: list[dict] | None = None,
    usable_text_ids_out: set[int] | None = None,
    quality_by_sid_out: dict[int, dict] | None = None,
    asset_urls_out: dict | None = None,
    use_cache: bool = True,
    ai_drafting_by_sid: dict[int, tuple[str, dict]] | None = None,
    ai_attached_sids_out: set[int] | None = None,
    *,
    exempt_mixed_case: frozenset[str] = frozenset(),
    place_anchors: frozenset[str] = frozenset(),
    clean_text_fn: Callable[[str], str] | None = None,
) -> int:
    """Write docs/laws.json, docs/txt/<year>.json, and 64 inverted-index shards."""
    catalog_path = data_dir / "catalog.json"
    if not catalog_path.exists():
        stale_laws = docs_dir / "laws.json"
        if stale_laws.exists():
            stale_laws.unlink()
        for stale_dir_name in ("search", "txt"):
            stale_dir = docs_dir / stale_dir_name
            if stale_dir.is_dir():
                shutil.rmtree(stale_dir)
        if origin_ids_out is not None:
            origin_ids_out[:] = [None] * len(achados)
        if catalog_out is not None:
            catalog_out.clear()
        if usable_text_ids_out is not None:
            usable_text_ids_out.clear()
        if quality_by_sid_out is not None:
            quality_by_sid_out.clear()
        if ai_attached_sids_out is not None:
            ai_attached_sids_out.clear()
        if asset_urls_out is not None:
            asset_urls_out.clear()
            asset_urls_out.update({"laws": "", "search": {}, "txt": {}})
        return 0

    catalog = json.loads(catalog_path.read_text(encoding="utf-8"))
    if catalog_out is not None:
        catalog_out[:] = catalog
    if usable_text_ids_out is not None:
        usable_text_ids_out.clear()
    if quality_by_sid_out is not None:
        quality_by_sid_out.clear()
    if ai_attached_sids_out is not None:
        ai_attached_sids_out.clear()
    txt_dir = data_dir / "txt"
    revogadas = resumo.get("revogadas") or {}

    resolved_origin_ids = resolve_origin_law_ids(achados, catalog)
    if origin_ids_out is not None:
        origin_ids_out[:] = resolved_origin_ids

    findings_by_sid: dict[int, int] = {}
    for sid in resolved_origin_ids:
        if sid is not None:
            findings_by_sid[sid] = findings_by_sid.get(sid, 0) + 1

    def _decode_norma_bytes(raw_bytes: bytes) -> str:
        text = decode_published_norma_text(raw_bytes)
        if clean_text_fn is not None:
            return clean_text_fn(text)
        return text

    cache_path = data_dir / CACHE_FILENAME
    code_sig = _compute_cache_code_sig(
        exempt_mixed_case,
        place_anchors,
        clean_text_fn.__name__ if clean_text_fn is not None else "",
    )
    conn: sqlite3.Connection | None = None
    if use_cache:
        conn = _open_site_cache(cache_path, code_sig)
    score_quality = partial(
        score_text_quality,
        exempt_mixed_case=exempt_mixed_case,
        place_anchors=place_anchors,
    )

    try:
        cached_laws: dict[int, tuple] = {}
        cached_outputs: dict[str, tuple[str, str, int, int]] = {}
        docs_key = str(docs_dir.resolve())
        if conn is not None:
            try:
                for row in conn.execute(
                    "SELECT sid, ano, txt_exists, mtime_ns, size, ctime_ns, ino, "
                    "txt_sha256, meta_sig, usable, topic, quality_json FROM laws"
                ):
                    cached_laws[int(row[0])] = row
                for row in conn.execute(
                    "SELECT rel_path, input_sig, content_hash, file_size, file_mtime_ns "
                    "FROM outputs WHERE docs_dir = ?",
                    (docs_key,),
                ):
                    cached_outputs[row[0]] = (row[1], row[2], int(row[3]), int(row[4]))
            except sqlite3.DatabaseError as exc:
                conn.close()
                conn = None
                if _is_sqlite_corrupt_error(exc) and _try_unlink_corrupt_cache(
                    cache_path
                ):
                    conn = _open_site_cache(cache_path, code_sig)
                cached_laws.clear()
                cached_outputs.clear()

        txt_stats = _scan_txt_stats(txt_dir) if conn is not None else {}
        now_ns = time.time_ns()

        laws: list[dict] = []
        usable_sids_by_year: dict[int, list[int]] = {}
        raw_by_sid: dict[int, str] = {}
        txt_sha_by_sid: dict[int, str] = {}
        meta_sig_by_sid: dict[int, str] = {}
        recomputed_tokens: dict[int, set[str]] = {}
        dirty_token_sids: set[int] = set()
        dirty_years: set[int] = set()
        current_sids: set[int] = set()

        law_upserts: list[tuple] = []
        law_stat_updates: list[tuple] = []
        law_ano_updates: list[tuple] = []

        for entry in catalog:
            sid = int(entry["source_id"])
            current_sids.add(sid)
            ano = int(entry.get("ano") or 0)
            sigla = entry.get("tipo_sigla") or ""
            numero = str(entry.get("numero") or "")
            ementa = (entry.get("ementa") or "").strip()
            label = f"{sigla} {numero}/{ano}"

            if conn is None:
                txt_path = txt_dir / f"{sid}.txt"
                raw: str | None = None
                text = ""
                txt_sha256 = ""
                usable = 0
                if txt_path.is_file():
                    raw = _decode_norma_bytes(txt_path.read_bytes())
                    txt_sha256 = published_norma_text_sha256(raw)
                    if classify_published_norma_text(raw) is None:
                        text = raw.strip()
                        usable = 1
                        raw_by_sid[sid] = raw

                txt_sha_by_sid[sid] = txt_sha256
                quality = compact_quality(score_quality(raw))
                tokens = _tokenize(f"{numero} {ementa}")
                if text:
                    tokens.update(_tokenize(text))
                recomputed_tokens[sid] = tokens
                topic = categorize_law(ementa, text)
            else:
                meta_sig = hashlib.sha256(f"{numero}\0{ementa}".encode()).hexdigest()
                meta_sig_by_sid[sid] = meta_sig
                cached = cached_laws.get(sid)
                stat_info = txt_stats.get(sid)
                raw = None

                if stat_info is None:
                    txt_exists = 0
                    mtime_ns = size = ctime_ns = ino = 0
                    txt_sha256 = ""
                    txt_changed = cached is None or cached[2] != 0
                else:
                    mtime_ns, size, ctime_ns, ino, txt_path = stat_info
                    txt_exists = 1
                    stat_matches = (
                        cached is not None
                        and cached[2] == 1
                        and cached[3] == mtime_ns
                        and cached[4] == size
                        and cached[5] == ctime_ns
                        and cached[6] == ino
                    )
                    racy = abs(now_ns - mtime_ns) < _RACY_CLEAN_NS
                    if stat_matches and not racy:
                        txt_changed = False
                        txt_sha256 = cached[7]
                    else:
                        raw_decoded = _decode_norma_bytes(txt_path.read_bytes())
                        txt_sha256 = published_norma_text_sha256(raw_decoded)
                        if (
                            cached is not None
                            and cached[2] == 1
                            and cached[7] == txt_sha256
                        ):
                            txt_changed = False
                            raw = raw_decoded
                            if not stat_matches:
                                law_stat_updates.append(
                                    (mtime_ns, size, ctime_ns, ino, sid)
                                )
                        else:
                            txt_changed = True
                            raw = raw_decoded

                txt_sha_by_sid[sid] = txt_sha256
                meta_changed = cached is None or cached[8] != meta_sig
                ano_changed = cached is not None and cached[1] != ano

                if cached is None or txt_changed or meta_changed:
                    if txt_exists == 1 and raw is None:
                        raw = _decode_norma_bytes(stat_info[4].read_bytes())
                    text = ""
                    usable = 0
                    if raw is not None and classify_published_norma_text(raw) is None:
                        text = raw.strip()
                        usable = 1
                        raw_by_sid[sid] = raw

                    quality = compact_quality(score_quality(raw))
                    quality_json = json.dumps(
                        quality, ensure_ascii=False, separators=(",", ":")
                    )
                    tokens = _tokenize(f"{numero} {ementa}")
                    if text:
                        tokens.update(_tokenize(text))
                    recomputed_tokens[sid] = tokens
                    tokens_blob = "\n".join(sorted(tokens)).encode("ascii")
                    topic = categorize_law(ementa, text)

                    dirty_token_sids.add(sid)
                    if cached is None:
                        if usable:
                            dirty_years.add(ano)
                    else:
                        old_ano = cached[1]
                        old_usable = cached[9]
                        if txt_changed and (old_usable or usable):
                            dirty_years.add(ano)
                        if ano_changed and (old_usable or usable):
                            dirty_years.add(old_ano)
                            dirty_years.add(ano)

                    law_upserts.append(
                        (
                            sid,
                            ano,
                            txt_exists,
                            mtime_ns,
                            size,
                            ctime_ns,
                            ino,
                            txt_sha256,
                            meta_sig,
                            usable,
                            topic,
                            quality_json,
                            tokens_blob,
                        )
                    )
                else:
                    usable = cached[9]
                    topic = cached[10]
                    quality = json.loads(cached[11])
                    if ano_changed:
                        if usable:
                            dirty_years.add(cached[1])
                            dirty_years.add(ano)
                        law_ano_updates.append((ano, sid))

            if usable:
                usable_sids_by_year.setdefault(ano, []).append(sid)
                if usable_text_ids_out is not None:
                    usable_text_ids_out.add(sid)
            if quality_by_sid_out is not None:
                quality_by_sid_out[sid] = quality
            if topics_out is not None:
                topics_out[label] = topic

            law_row = {
                "id": sid,
                "t": sigla,
                "n": numero,
                "y": ano,
                "d": entry.get("data") or "",
                "e": ementa,
                "u": entry.get("url_norma") or "",
                "p": entry.get("url_pdf") or "",
                "r": revogadas.get(str(sid), ""),
                "f": findings_by_sid.get(sid, 0),
                "x": usable,
                "c": topic,
                "q": quality,
            }
            if ai_drafting_by_sid and usable:
                ai_entry = ai_drafting_by_sid.get(sid)
                if ai_entry is not None and ai_entry[0] == txt_sha256:
                    law_row["ai"] = ai_entry[1]
                    if ai_attached_sids_out is not None:
                        ai_attached_sids_out.add(sid)
            laws.append(law_row)

        removed_sids: list[int] = []
        if conn is not None:
            for cached_sid, cached_row in cached_laws.items():
                if cached_sid not in current_sids:
                    removed_sids.append(cached_sid)
                    dirty_token_sids.add(cached_sid)
                    if cached_row[9]:
                        dirty_years.add(cached_row[1])

        def _sort_key(row: dict) -> tuple:
            num_digits = re.sub(r"\D", "", row["n"])
            num_val = int(num_digits) if num_digits else 0
            return (row["y"], row["d"], num_val, row["id"])

        laws.sort(key=_sort_key, reverse=True)

        docs_dir.mkdir(parents=True, exist_ok=True)
        output_upserts: list[tuple] = []
        output_deletes: list[str] = []

        laws_bytes = json.dumps(laws, ensure_ascii=False, separators=(",", ":")).encode(
            "utf-8"
        )
        laws_sha = hashlib.sha256(laws_bytes).hexdigest()
        laws_path = docs_dir / "laws.json"
        cached_laws_out = cached_outputs.get("laws.json")
        if (
            conn is not None
            and cached_laws_out is not None
            and cached_laws_out[0] == laws_sha
            and _is_output_valid_on_disk(
                laws_path, cached_laws_out[2], cached_laws_out[3]
            )
        ):
            laws_hash = cached_laws_out[1]
        else:
            laws_hash = _write_versioned_bytes(laws_path, laws_bytes)
            if conn is not None:
                st = laws_path.stat()
                output_upserts.append(
                    (
                        docs_key,
                        "laws.json",
                        laws_sha,
                        laws_hash,
                        st.st_size,
                        st.st_mtime_ns,
                    )
                )

        out_txt_dir = docs_dir / "txt"
        out_txt_dir.mkdir(parents=True, exist_ok=True)
        active_years = sorted(usable_sids_by_year)
        output_deletes.extend(
            _cleanup_orphan_txt_years(out_txt_dir, {str(y) for y in active_years})
        )
        txt_urls: dict[str, str] = {}
        for year in active_years:
            rel_path = f"txt/{year}.json"
            year_path = out_txt_dir / f"{year}.json"
            year_sids = usable_sids_by_year[year]
            if conn is not None:
                sig_h = hashlib.sha256()
                for ysid in sorted(set(year_sids)):
                    sig_h.update(
                        f"{ysid}:{txt_sha_by_sid.get(ysid, '')}\n".encode("ascii")
                    )
                year_sig = sig_h.hexdigest()
                cached_year_out = cached_outputs.get(rel_path)
                if (
                    year not in dirty_years
                    and cached_year_out is not None
                    and cached_year_out[0] == year_sig
                    and _is_output_valid_on_disk(
                        year_path, cached_year_out[2], cached_year_out[3]
                    )
                ):
                    txt_urls[str(year)] = f"./txt/{year}.json?v={cached_year_out[1]}"
                    continue
            else:
                year_sig = ""

            year_map: dict[str, str] = {}
            for ysid in year_sids:
                raw_text = raw_by_sid.get(ysid)
                if raw_text is None:
                    raw_text = _decode_norma_bytes(
                        (txt_dir / f"{ysid}.txt").read_bytes()
                    )
                year_map[str(ysid)] = raw_text
            year_bytes = json.dumps(
                year_map,
                ensure_ascii=False,
                sort_keys=True,
                separators=(",", ":"),
            ).encode("utf-8")
            year_hash = _write_versioned_bytes(year_path, year_bytes)
            if conn is not None:
                st = year_path.stat()
                output_upserts.append(
                    (
                        docs_key,
                        rel_path,
                        year_sig,
                        year_hash,
                        st.st_size,
                        st.st_mtime_ns,
                    )
                )
            txt_urls[str(year)] = f"./txt/{year}.json?v={year_hash}"

        out_search_dir = docs_dir / "search"
        out_search_dir.mkdir(parents=True, exist_ok=True)
        search_urls: dict[str, str] = {}

        search_input_sig = ""
        if conn is not None:
            search_sig_h = hashlib.sha256()
            for sid_key in sorted(current_sids):
                search_sig_h.update(
                    f"{sid_key}:{meta_sig_by_sid.get(sid_key, '')}:{txt_sha_by_sid.get(sid_key, '')}\n".encode(
                        "ascii"
                    )
                )
            search_input_sig = search_sig_h.hexdigest()

        cached_search_manifest = cached_outputs.get(_SEARCH_MANIFEST_REL_PATH)
        all_shards_clean = (
            conn is not None
            and not dirty_token_sids
            and cached_search_manifest is not None
            and cached_search_manifest[0] == search_input_sig
        )
        if all_shards_clean:
            for i in range(SEARCH_SHARDS):
                hex_key = f"{i:02x}"
                rel_path = f"search/{hex_key}.json"
                cached_shard = cached_outputs.get(rel_path)
                if cached_shard is None or not _is_output_valid_on_disk(
                    out_search_dir / f"{hex_key}.json", cached_shard[2], cached_shard[3]
                ):
                    all_shards_clean = False
                    break

        if all_shards_clean:
            for i in range(SEARCH_SHARDS):
                hex_key = f"{i:02x}"
                search_urls[hex_key] = (
                    f"./search/{hex_key}.json?v={cached_outputs[f'search/{hex_key}.json'][1]}"
                )
        else:
            postings: dict[str, list[int]] = {}
            for sid, tokens in recomputed_tokens.items():
                for tok in tokens:
                    postings.setdefault(tok, []).append(sid)
            if conn is not None:
                loaded_sids: set[int] = set(recomputed_tokens)
                try:
                    for row_sid, blob in conn.execute(
                        "SELECT sid, tokens_blob FROM laws"
                    ):
                        sid_int = int(row_sid)
                        if sid_int in loaded_sids or sid_int not in current_sids:
                            continue
                        loaded_sids.add(sid_int)
                        if blob:
                            for tok in blob.decode("ascii").split("\n"):
                                postings.setdefault(tok, []).append(sid_int)
                except sqlite3.DatabaseError as exc:
                    conn.close()
                    conn = None
                    if _is_sqlite_corrupt_error(exc):
                        _try_unlink_corrupt_cache(cache_path)
                    for entry in catalog:
                        sid_int = int(entry["source_id"])
                        if sid_int in loaded_sids:
                            continue
                        loaded_sids.add(sid_int)
                        numero = str(entry.get("numero") or "")
                        ementa = (entry.get("ementa") or "").strip()
                        tokens = _tokenize(f"{numero} {ementa}")
                        raw_text = raw_by_sid.get(sid_int)
                        if raw_text is None:
                            txt_path = txt_dir / f"{sid_int}.txt"
                            if txt_path.exists():
                                raw_text = _decode_norma_bytes(txt_path.read_bytes())
                        if raw_text and classify_published_norma_text(raw_text) is None:
                            tokens.update(_tokenize(raw_text.strip()))
                        for tok in tokens:
                            postings.setdefault(tok, []).append(sid_int)
            shards = _build_search_shards(postings)
            for i, bucket in enumerate(shards):
                hex_key = f"{i:02x}"
                rel_path = f"search/{hex_key}.json"
                shard_path = out_search_dir / f"{hex_key}.json"
                compact = {k: bucket[k] for k in sorted(bucket)}
                shard_bytes = json.dumps(
                    compact, ensure_ascii=False, separators=(",", ":")
                ).encode("utf-8")
                shard_sha = hashlib.sha256(shard_bytes).hexdigest()
                cached_shard = cached_outputs.get(rel_path)
                if (
                    conn is not None
                    and cached_shard is not None
                    and cached_shard[0] == shard_sha
                    and _is_output_valid_on_disk(
                        shard_path, cached_shard[2], cached_shard[3]
                    )
                ):
                    search_urls[hex_key] = (
                        f"./search/{hex_key}.json?v={cached_shard[1]}"
                    )
                    continue
                shard_hash = _write_versioned_bytes(shard_path, shard_bytes)
                if conn is not None:
                    st = shard_path.stat()
                    output_upserts.append(
                        (
                            docs_key,
                            rel_path,
                            shard_sha,
                            shard_hash,
                            st.st_size,
                            st.st_mtime_ns,
                        )
                    )
                search_urls[hex_key] = f"./search/{hex_key}.json?v={shard_hash}"
            if conn is not None:
                output_upserts.append(
                    (docs_key, _SEARCH_MANIFEST_REL_PATH, search_input_sig, "", 0, 0)
                )

        if conn is not None and (
            law_upserts
            or law_stat_updates
            or law_ano_updates
            or removed_sids
            or output_upserts
            or output_deletes
        ):
            try:
                if law_upserts:
                    conn.executemany(
                        "INSERT OR REPLACE INTO laws ("
                        "sid, ano, txt_exists, mtime_ns, size, ctime_ns, ino, "
                        "txt_sha256, meta_sig, usable, topic, quality_json, tokens_blob"
                        ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                        law_upserts,
                    )
                if law_stat_updates:
                    conn.executemany(
                        "UPDATE laws SET mtime_ns = ?, size = ?, ctime_ns = ?, ino = ? WHERE sid = ?",
                        law_stat_updates,
                    )
                if law_ano_updates:
                    conn.executemany(
                        "UPDATE laws SET ano = ? WHERE sid = ?", law_ano_updates
                    )
                if removed_sids:
                    conn.executemany(
                        "DELETE FROM laws WHERE sid = ?", [(s,) for s in removed_sids]
                    )
                if output_upserts:
                    conn.executemany(
                        "INSERT OR REPLACE INTO outputs ("
                        "docs_dir, rel_path, input_sig, content_hash, file_size, file_mtime_ns"
                        ") VALUES (?, ?, ?, ?, ?, ?)",
                        output_upserts,
                    )
                if output_deletes:
                    conn.executemany(
                        "DELETE FROM outputs WHERE docs_dir = ? AND rel_path = ?",
                        [(docs_key, rp) for rp in output_deletes],
                    )
                conn.commit()
            except sqlite3.DatabaseError as exc:
                conn.close()
                conn = None
                if _is_sqlite_corrupt_error(exc):
                    _try_unlink_corrupt_cache(cache_path)

        if asset_urls_out is not None:
            asset_urls_out.clear()
            asset_urls_out.update(
                {
                    "laws": f"./laws.json?v={laws_hash}",
                    "search": search_urls,
                    "txt": txt_urls,
                }
            )

        return len(laws)
    finally:
        if conn is not None:
            conn.close()


REPO_URL = DEFAULT_REPO_URL
LEAN_URL = "https://lean-lang.org/"
SITE_DATA_SCHEMA_VERSION = 1
SITE_SOCIAL_IMAGE_WIDTH = 1200
SITE_SOCIAL_IMAGE_HEIGHT = 630
RE_THEOREM_DEF = re.compile(r"^theorem\s+(\S+)\s*:")

SITE_ASSETS_DIR = Path(__file__).resolve().parent / "site"
SITE_TEMPLATE_PATH = SITE_ASSETS_DIR / "index.html"
SITE_OVERLAYS_PATH = SITE_ASSETS_DIR / "overlays.html"
SITE_SHARED_STYLES_PATH = SITE_ASSETS_DIR / "shared.css"
SITE_STYLES_PATH = SITE_ASSETS_DIR / "styles.css"
SITE_SWITCHER_TEMPLATE_PATH = SITE_ASSETS_DIR / "city-switcher.html"
SITE_SWITCHER_JS_PATH = SITE_ASSETS_DIR / "city-switcher.js"
SITE_APP_JS_PATH = SITE_ASSETS_DIR / "app.js"
SITE_FAVICON_TEMPLATE_PATH = SITE_ASSETS_DIR / "favicon.svg"
PIPELINE_TEMPLATE_PATH = SITE_ASSETS_DIR / "pipeline.html"
PIPELINE_STYLES_PATH = SITE_ASSETS_DIR / "pipeline.css"
SITE_PIPELINE_CAPTION_HTML = (
    "Na auditoria formal, os metadados do SAPL seguem direto às regras, "
    "sem passar pelo PDF. Nas execuções verificadas, o kernel do "
    "Lean 4 (<code>decide +kernel</code>) checa proposições em todas as "
    "categorias: decodifica o trecho citado quando aplicável e checa a regra "
    "sobre valores extraídos pelo analisador nos demais casos."
)
HUB_SWITCHER_LABEL = "Portal"
SOCIAL_CARDS_DIR = Path(__file__).resolve().parent / "assets" / "social-cards"
CITY_FLAGS_DIR = SITE_ASSETS_DIR / "hub" / "flags"
CITY_FLAG_EXTENSIONS = (".svg", ".png")


@overload
def resolve_flag_asset(
    slug: str, flags_dir: Path = ..., *, required: Literal[True] = ...
) -> Path: ...


@overload
def resolve_flag_asset(
    slug: str, flags_dir: Path = ..., *, required: Literal[False]
) -> Path | None: ...


def resolve_flag_asset(
    slug: str,
    flags_dir: Path = CITY_FLAGS_DIR,
    *,
    required: bool = True,
) -> Path | None:
    """Resolve a city's vendored municipal flag asset (.svg or .png)."""
    matches = [
        flags_dir / f"{slug}{ext}"
        for ext in CITY_FLAG_EXTENSIONS
        if (flags_dir / f"{slug}{ext}").is_file()
    ]
    if not matches:
        if required:
            expected = " or ".join(f"{slug}{ext}" for ext in CITY_FLAG_EXTENSIONS)
            raise FileNotFoundError(
                f"Missing municipal flag asset for city {slug!r} in {flags_dir} "
                f"(expected {expected})"
            )
        return None
    if len(matches) > 1:
        names = ", ".join(p.name for p in matches)
        raise ValueError(
            f"Ambiguous municipal flag assets for city {slug!r} in {flags_dir}: {names}"
        )
    return matches[0]


def _switcher_entries(
    city: CityConfig, registry: CityRegistry, *, explicit_registry: bool
) -> tuple[CityConfig | PlannedCity, ...]:
    active = registry.active_cities()
    planned = registry.planned_cities()
    if city.slug in registry.active:
        return (
            *(city if entry.slug == city.slug else entry for entry in active),
            *planned,
        )
    if explicit_registry:
        raise ValueError(
            f"City {city.slug!r} is not an active city in the provided registry"
        )
    return (city, *active, *planned)


def _render_switcher_flag_img(flag_url: str | None, *, defer_src: bool = False) -> str:
    if flag_url is None:
        return ""
    src = html_escape(flag_url, quote=True)
    if defer_src:
        return f'<span data-mount-flag="{src}" hidden></span>'
    return (
        f'<img class="city-switcher-flag" src="{src}" alt="" aria-hidden="true" '
        'width="24" height="16" decoding="async" />'
    )


def compose_site_styles(local_styles_path: Path) -> str:
    """Compose shared theme/navigation CSS ahead of a site-specific stylesheet."""
    return (
        SITE_SHARED_STYLES_PATH.read_text(encoding="utf-8")
        + "\n"
        + local_styles_path.read_text(encoding="utf-8")
    )


def bundle_site_styles(local_styles_path: Path) -> tuple[str, bytes]:
    """Bundle shared, local, pipeline, and footer CSS in canonical cascade order."""
    composed_css = compose_site_styles(local_styles_path)
    bundled_bytes = append_footer_css(
        append_pipeline_styles(composed_css.encode("utf-8"))
    )
    return composed_css, bundled_bytes


def _render_city_switcher_rows(
    entries: tuple[CityConfig | PlannedCity, ...],
    current_slug: str | None,
    flag_urls: Mapping[str, str],
    *,
    defer_flag_src: bool = False,
) -> str:
    rows: list[str] = []
    for entry in entries:
        flag_img = _render_switcher_flag_img(
            flag_urls.get(entry.slug), defer_src=defer_flag_src
        )
        name = html_escape(entry.name, quote=True)
        if isinstance(entry, CityConfig):
            site_url = html_escape(entry.site_url, quote=True)
            current_attr = (
                ' aria-current="true"'
                if current_slug is not None and entry.slug == current_slug
                else ""
            )
            rows.append(
                f'<li><a class="city-switcher-link" href="{site_url}"{current_attr}>'
                f'{flag_img}<span class="city-switcher-label">{name}</span>'
                "</a></li>"
            )
        else:
            rows.append(
                '<li><span class="city-switcher-planned">'
                f'{flag_img}<span class="city-switcher-label">{name}</span> '
                '<span class="city-switcher-status">Em breve</span>'
                "</span></li>"
            )
    return "\n".join(rows)


def render_city_switcher(
    *,
    trigger_label: str,
    trigger_flag_url: str | None,
    hub_url: str,
    hub_is_current: bool,
    entries: tuple[CityConfig | PlannedCity, ...],
    current_slug: str | None,
    flag_urls: Mapping[str, str],
    defer_flag_src: bool = False,
) -> str:
    """Render the shared <details class="city-switcher"> disclosure fragment."""
    hub_current_attr = ' aria-current="page"' if hub_is_current else ""
    hub_link_html = (
        '<a class="city-switcher-link city-switcher-hub" '
        f'href="{html_escape(hub_url, quote=True)}"{hub_current_attr}>'
        f"{html_escape(HUB_SWITCHER_LABEL, quote=True)}</a>"
    )
    template = Template(SITE_SWITCHER_TEMPLATE_PATH.read_text(encoding="utf-8"))
    return template.substitute(
        trigger_flag_html=_render_switcher_flag_img(
            trigger_flag_url, defer_src=defer_flag_src
        ),
        trigger_label=html_escape(trigger_label, quote=True),
        hub_link_html=hub_link_html,
        city_switcher_rows=_render_city_switcher_rows(
            entries,
            current_slug,
            flag_urls,
            defer_flag_src=defer_flag_src,
        ),
    )


def _render_city_nav_links(
    *,
    home_href: str,
    findings_href: str,
    catalog_href: str,
    is_spa_shell: bool = True,
    include_catalog_tab: bool = True,
    mount_relative: bool = False,
) -> str:
    escaped_home = html_escape(home_href, quote=True)
    escaped_findings = html_escape(findings_href, quote=True)
    escaped_catalog = html_escape(catalog_href, quote=True)
    if is_spa_shell:
        return "\n".join(
            [
                (
                    '<a class="nav-link active" id="tab-home" '
                    f'href="{escaped_home}" aria-current="page">'
                    "<span>Início</span></a>"
                ),
                (
                    f'<a class="nav-link" id="tab-findings" href="{escaped_findings}">'
                    '<span>Achados</span><span class="nav-count" id="tab-findings-count"></span></a>'
                ),
                (
                    f'<a class="nav-link" id="tab-catalog" href="{escaped_catalog}" '
                    'style="display: none">'
                    "<span>Catálogo de leis</span>"
                    '<span class="nav-count" id="tab-catalog-count"></span></a>'
                ),
            ]
        )

    def _mount_attr(rel: str) -> str:
        return f' data-mount-href="{rel}"' if mount_relative else ""

    items = [
        f'<a class="nav-link" href="{escaped_home}"{_mount_attr("")}><span>Início</span></a>',
        f'<a class="nav-link" href="{escaped_findings}"{_mount_attr("achados")}><span>Achados</span></a>',
    ]
    if include_catalog_tab:
        items.append(
            f'<a class="nav-link" href="{escaped_catalog}"{_mount_attr("catalogo")}>'
            "<span>Catálogo de leis</span></a>"
        )
    return "\n".join(items)


def _sync_city_flag_assets(
    assets_dir: Path, flag_sources: Mapping[str, Path]
) -> dict[str, tuple[str, str]]:
    flags_dir = assets_dir / "flags"
    expected_names = {src.name for src in flag_sources.values()}
    if flags_dir.is_dir() and not flags_dir.is_symlink():
        if not expected_names:
            shutil.rmtree(flags_dir)
            return {}
        for existing in flags_dir.iterdir():
            if existing.name not in expected_names:
                if existing.is_dir() and not existing.is_symlink():
                    shutil.rmtree(existing)
                else:
                    existing.unlink()
    elif flags_dir.exists() or flags_dir.is_symlink():
        flags_dir.unlink()
    if not expected_names:
        return {}
    published: dict[str, tuple[str, str]] = {}
    for slug, flag_src in flag_sources.items():
        flag_hash = _write_versioned_bytes(
            flags_dir / flag_src.name, flag_src.read_bytes()
        )
        published[slug] = (flag_src.name, flag_hash)
    return published


def render_favicon_svg(aria_label: str) -> str:
    """Render the shared SVG favicon with a site-specific accessible label."""
    template = Template(SITE_FAVICON_TEMPLATE_PATH.read_text(encoding="utf-8"))
    return template.substitute(aria_label=html_escape(aria_label, quote=True))


def _png_chunk(tag: bytes, payload: bytes) -> bytes:
    return (
        struct.pack(">I", len(payload))
        + tag
        + payload
        + struct.pack(">I", zlib.crc32(tag + payload) & 0xFFFFFFFF)
    )


def _fill_rect(
    rows: list[bytearray],
    x0: int,
    y0: int,
    x1: int,
    y1: int,
    rgb: tuple[int, int, int],
) -> None:
    color = bytes(rgb)
    span = color * (x1 - x0)
    start = 1 + x0 * 3
    end = 1 + x1 * 3
    for y in range(y0, y1):
        rows[y][start:end] = span


@lru_cache(maxsize=1)
def render_neutral_social_card_png() -> bytes:
    """Render a deterministic 1200x630 neutral editorial social card PNG."""
    width = SITE_SOCIAL_IMAGE_WIDTH
    height = SITE_SOCIAL_IMAGE_HEIGHT
    paper = (252, 249, 243)
    border = (228, 222, 211)
    terracotta = (124, 62, 38)
    ink = (24, 24, 23)
    muted = (118, 112, 102)
    green = (31, 92, 58)
    pill_warm = (239, 231, 216)
    pill_green = (217, 233, 220)

    base_row = b"\x00" + bytes(paper) * width
    rows = [bytearray(base_row) for _ in range(height)]

    # Top editorial terracotta bar and document-check emblem.
    _fill_rect(rows, 96, 118, 280, 128, terracotta)
    _fill_rect(rows, 96, 176, 680, 216, ink)
    _fill_rect(rows, 96, 236, 520, 276, ink)
    _fill_rect(rows, 96, 310, 920, 314, terracotta)
    _fill_rect(rows, 96, 352, 760, 368, muted)
    _fill_rect(rows, 96, 386, 620, 402, muted)
    _fill_rect(rows, 96, 470, 1104, 472, border)

    # Bottom editorial pill accents and formal verification badge block.
    _fill_rect(rows, 96, 504, 290, 548, pill_warm)
    _fill_rect(rows, 314, 504, 578, 548, pill_green)
    _fill_rect(rows, 336, 522, 354, 530, green)

    # Right-side document emblem matching favicon geometry.
    _fill_rect(rows, 960, 160, 1104, 330, border)
    _fill_rect(rows, 968, 168, 1096, 322, paper)
    _fill_rect(rows, 992, 206, 1072, 214, ink)
    _fill_rect(rows, 992, 232, 1054, 240, terracotta)
    _fill_rect(rows, 992, 258, 1044, 266, muted)
    _fill_rect(rows, 1042, 280, 1078, 296, green)

    ihdr = struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)
    idat = zlib.compress(b"".join(rows), level=9)
    return (
        b"\x89PNG\r\n\x1a\n"
        + _png_chunk(b"IHDR", ihdr)
        + _png_chunk(b"IDAT", idat)
        + _png_chunk(b"IEND", b"")
    )


def write_site_static_assets(
    out_dir: Path, *, aria_label: str, slug: str | None = None
) -> None:
    """Emit favicon.svg and social-card.png into a generated site directory."""
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "favicon.svg").write_text(
        render_favicon_svg(aria_label), encoding="utf-8"
    )
    city_card = SOCIAL_CARDS_DIR / f"{slug}.png" if slug else None
    png_bytes = (
        city_card.read_bytes()
        if city_card is not None and city_card.is_file()
        else render_neutral_social_card_png()
    )
    (out_dir / "social-card.png").write_bytes(png_bytes)


RE_DARK_MEDIA_ROOT = re.compile(
    r"@media\s*\(\s*prefers-color-scheme\s*:\s*dark\s*\)\s*\{\s*:root\s*\{([^}]*)\}",
    re.S,
)
RE_ROOT_BLOCK = re.compile(r":root\s*\{([^}]*)\}", re.S)
RE_BG_HEX = re.compile(r"(?:^|[;\s])--bg\s*:\s*(#[0-9A-Fa-f]{6})\s*;")


def _extract_theme_bg_colors(styles_css: str) -> tuple[str, str]:
    """Extract and validate light and dark --bg hex colors from styles.css."""
    dark_match = RE_DARK_MEDIA_ROOT.search(styles_css)
    if not dark_match:
        raise ValueError(
            "Missing @media (prefers-color-scheme: dark) :root block in styles.css"
        )
    without_dark = styles_css[: dark_match.start()] + styles_css[dark_match.end() :]
    light_match = RE_ROOT_BLOCK.search(without_dark)
    if not light_match:
        raise ValueError("Missing light :root block in styles.css")
    light_bg = RE_BG_HEX.search(light_match.group(1))
    dark_bg = RE_BG_HEX.search(dark_match.group(1))
    if not light_bg:
        raise ValueError("Missing or invalid light --bg hex color in styles.css")
    if not dark_bg:
        raise ValueError("Missing or invalid dark --bg hex color in styles.css")
    return light_bg.group(1), dark_bg.group(1)


def render_pipeline_diagram(caption_html: str) -> str:
    """Render the shared animated pipeline figure with caller-provided caption HTML."""
    template = Template(PIPELINE_TEMPLATE_PATH.read_text(encoding="utf-8"))
    return template.substitute(caption_html=caption_html.strip())


def append_pipeline_styles(base_styles_bytes: bytes) -> bytes:
    """Append the shared pipeline CSS bytes to a page stylesheet before hashing."""
    pipeline_bytes = PIPELINE_STYLES_PATH.read_bytes()
    if base_styles_bytes and not base_styles_bytes.endswith(b"\n"):
        return base_styles_bytes + b"\n" + pipeline_bytes
    return base_styles_bytes + pipeline_bytes


SITE_CANONICAL_ROUTE_ENTRYPOINTS = ("achados", "catalogo")
SITE_LEGACY_ROUTE_ALIASES = ("inicio", "auditoria")
SITE_ROUTE_ENTRYPOINTS = (
    *SITE_CANONICAL_ROUTE_ENTRYPOINTS,
    *SITE_LEGACY_ROUTE_ALIASES,
)


def _render_404_fallback(
    city: CityConfig,
    *,
    theme_color_light: str,
    theme_color_dark: str,
    styles_css_rel: str,
    switcher_js_rel: str,
    city_switcher_html: str,
    sapl_url: str | None,
    feedback_mailto: str,
    include_catalog_tab: bool,
) -> str:
    styles_rel_js = json.dumps(styles_css_rel).replace("</", "<\\/")
    switcher_rel_js = json.dumps(switcher_js_rel).replace("</", "<\\/")
    canonical_site_url = city.site_url
    escaped_noscript_icon = html_escape(f"{canonical_site_url}favicon.svg", quote=True)
    escaped_noscript_css = html_escape(
        f"{canonical_site_url}{styles_css_rel}", quote=True
    )
    head_extra_html = (
        "<noscript>\n"
        f'      <link rel="icon" href="{escaped_noscript_icon}" type="image/svg+xml" />\n'
        f'      <link rel="stylesheet" href="{escaped_noscript_css}" />\n'
        "    </noscript>\n"
        "    <script>\n"
        "      (function () {\n"
        '        var pathname = (typeof location !== "undefined" && location.pathname) || "/";\n'
        '        var hostname = (typeof location !== "undefined" && location.hostname) || "";\n'
        '        var segments = pathname.split("/").filter(Boolean);\n'
        "        var known = { inicio: 1, auditoria: 1, achados: 1, catalogo: 1 };\n"
        '        var basePath = "/";\n'
        "        for (var i = 0; i < segments.length; i++) {\n"
        "          if (known[segments[i]]) {\n"
        '            basePath = i > 0 ? "/" + segments.slice(0, i).join("/") + "/" : "/";\n'
        "            break;\n"
        "          }\n"
        "        }\n"
        '        if (basePath === "/" && /\\.github\\.io$/i.test(hostname) && segments.length > 0) {\n'
        '          basePath = "/" + segments[0] + "/";\n'
        "        }\n"
        '        if (typeof location !== "undefined" && typeof location.replace === "function" && pathname !== basePath) {\n'
        "          location.replace(basePath);\n"
        "          return;\n"
        "        }\n"
        '        if (typeof document === "undefined" || typeof document.createElement !== "function") {\n'
        "          return;\n"
        "        }\n"
        "        if (document.head) {\n"
        '          var link = document.createElement("link");\n'
        '          link.rel = "stylesheet";\n'
        f"          link.href = basePath + {styles_rel_js};\n"
        "          document.head.appendChild(link);\n"
        '          var icon = document.createElement("link");\n'
        '          icon.rel = "icon";\n'
        '          icon.type = "image/svg+xml";\n'
        '          icon.href = basePath + "favicon.svg";\n'
        "          document.head.appendChild(icon);\n"
        "        }\n"
        "        function hydrate() {\n"
        '          if (typeof document.querySelectorAll === "function") {\n'
        '            var links = document.querySelectorAll("[data-mount-href]");\n'
        "            for (var j = 0; j < links.length; j++) {\n"
        '              var relHref = links[j].getAttribute("data-mount-href");\n'
        "              if (relHref !== null) {\n"
        '                links[j].setAttribute("href", basePath + relHref);\n'
        "              }\n"
        "            }\n"
        '            var flags = document.querySelectorAll("[data-mount-flag]");\n'
        "            for (var k = 0; k < flags.length; k++) {\n"
        '              var relFlag = flags[k].getAttribute("data-mount-flag");\n'
        "              if (relFlag && flags[k].parentNode) {\n"
        '                var img = document.createElement("img");\n'
        '                img.className = "city-switcher-flag";\n'
        "                img.src = basePath + relFlag;\n"
        '                img.alt = "";\n'
        '                img.setAttribute("aria-hidden", "true");\n'
        '                img.setAttribute("width", "24");\n'
        '                img.setAttribute("height", "16");\n'
        '                img.setAttribute("decoding", "async");\n'
        "                flags[k].parentNode.replaceChild(img, flags[k]);\n"
        "              }\n"
        "            }\n"
        "          }\n"
        "          var scriptHost = document.body || document.head;\n"
        "          if (scriptHost) {\n"
        '            var script = document.createElement("script");\n'
        f"            script.src = basePath + {switcher_rel_js};\n"
        "            scriptHost.appendChild(script);\n"
        "          }\n"
        "        }\n"
        '        if (document.readyState === "loading" && typeof document.addEventListener === "function") {\n'
        '          document.addEventListener("DOMContentLoaded", hydrate, { once: true });\n'
        "        } else {\n"
        "          hydrate();\n"
        "        }\n"
        "      })();\n"
        "    </script>"
    )
    nav_links_html = _render_city_nav_links(
        home_href=canonical_site_url,
        findings_href=f"{canonical_site_url}achados",
        catalog_href=f"{canonical_site_url}catalogo",
        is_spa_shell=False,
        include_catalog_tab=include_catalog_tab,
        mount_relative=True,
    )
    footer_html = render_site_footer(
        repo_url=city.repo_url,
        feedback_mailto=feedback_mailto,
        context_item_html=render_city_source_slot(
            sapl_url,
            source_url=city.source_url,
            city_name=city.name,
            source_label=city.source_label,
            is_sapl_only=city.is_sapl_only,
        ),
    )
    return render_site_shell(
        title=f"Página não encontrada · {city.site_title}",
        theme_color_light=theme_color_light,
        theme_color_dark=theme_color_dark,
        head_extra_html=head_extra_html,
        city_switcher_html=city_switcher_html,
        nav_links_html=nav_links_html,
        main_html=render_not_found_content(
            lead="O endereço solicitado não existe neste painel.",
            home_href=canonical_site_url,
            mount_href="",
        ),
        site_footer_html=footer_html,
    )


_MONTH_NAMES_PT = (
    "",
    "janeiro",
    "fevereiro",
    "março",
    "abril",
    "maio",
    "junho",
    "julho",
    "agosto",
    "setembro",
    "outubro",
    "novembro",
    "dezembro",
)
_RE_IMPOSSIBLE_DMY = re.compile(r"\b(\d{1,2})/(\d{1,2})/(\d{4})\b")


def _origin_key(url: str) -> tuple[str, str, int] | None:
    if not url or "\\" in url or any(ord(ch) <= 0x20 or ord(ch) == 0x7F for ch in url):
        return None
    try:
        parts = urlsplit(url)
        port = parts.port
    except ValueError:
        return None
    if (
        parts.scheme not in {"http", "https"}
        or not parts.hostname
        or parts.username is not None
        or parts.password is not None
    ):
        return None
    if port is None:
        port = 443 if parts.scheme == "https" else 80
    return (parts.scheme.lower(), parts.hostname.lower(), port)


def _same_origin(url: str, base_url: str) -> bool:
    left = _origin_key(url)
    right = _origin_key(base_url)
    return left is not None and left == right


def _example_excerpt(row: dict) -> str:
    for ev in row.get("evidencias") or []:
        if isinstance(ev, dict):
            exact = str(ev.get("trecho_exato") or "").strip()
            if exact:
                return exact[:120]
    return str(row.get("trecho") or "").strip()[:120]


def _example_line(row: dict) -> int | None:
    for ev in row.get("evidencias") or []:
        if isinstance(ev, dict):
            line = ev.get("linha_inicio")
            if isinstance(line, int) and not isinstance(line, bool) and line > 0:
                return line
    return None


def _example_source_id(row: dict) -> int | None:
    origin_id = row.get("origin_law_id")
    if isinstance(origin_id, int) and not isinstance(origin_id, bool) and origin_id > 0:
        return origin_id
    for ev in row.get("evidencias") or []:
        if isinstance(ev, dict):
            sid = ev.get("source_id")
            if isinstance(sid, int) and not isinstance(sid, bool) and sid > 0:
                return sid
    return None


def _find_pipeline_example_row(rows: list[dict]) -> dict | None:
    fallback: dict | None = None
    for row in rows:
        if row.get("categoria") != "data_impossivel":
            continue
        norma = str(row.get("norma_origem") or "").strip()
        excerpt = _example_excerpt(row)
        if not norma or not excerpt:
            continue
        origin_id = row.get("origin_law_id")
        is_classic_mcr = (
            origin_id == 12952
            or "/norma/12952" in str(row.get("url_origem", ""))
            or norma == "LO 2157/1989"
        ) and "31 de novembro de 1989" in (excerpt + " " + str(row.get("trecho") or ""))
        if is_classic_mcr:
            return row
        if fallback is None:
            fallback = row
    return fallback


def _pipeline_example_audit_href(
    rows: list[dict],
    root_prefix: str = "./",
    *,
    example_row: dict | None = None,
) -> str:
    row = example_row if example_row is not None else _find_pipeline_example_row(rows)
    if row is None:
        return f"{root_prefix}achados"
    origin_id = row.get("origin_law_id")
    if isinstance(origin_id, int) and origin_id > 0:
        return f"{root_prefix}achados?lei={origin_id}&categoria=data_impossivel"
    tipo = str(row.get("tipo") or "")
    ano = row.get("ano")
    if tipo and isinstance(ano, int) and ano > 0:
        return f"{root_prefix}achados?categoria=data_impossivel&tipo={tipo}&ano={ano}"
    return f"{root_prefix}achados?categoria=data_impossivel"


def _pipeline_example_meta(
    example_row: dict | None, city: CityConfig
) -> dict[str, str]:
    portal_url = (
        f"{city.sapl.base_url}/"
        if city.is_sapl_only and city.sapl is not None
        else city.source_url
    )
    portal_label = (
        "Consultar portal SAPL" if city.is_sapl_only else "Consultar portal oficial"
    )
    if example_row is None:
        return {
            "label": "Exemplo ilustrativo",
            "citation": "Data impossível em texto legislativo",
            "excerpt": "31 de novembro",
            "proposition": (
                "Proposição: decodificação da data citada e checagem da regra de "
                "calendário; novembro não tem dia 31."
            ),
            "source_href": portal_url,
            "source_label": portal_label,
        }

    norma = str(example_row.get("norma_origem") or "").strip()
    line = _example_line(example_row)
    citation = (
        f"{norma} · linha {line} do texto extraído" if line is not None else norma
    )
    excerpt = _example_excerpt(example_row)
    proposition = (
        "Proposição: decodificação da data citada e checagem da regra de calendário."
    )
    date_match = _RE_IMPOSSIBLE_DMY.search(str(example_row.get("detalhe") or ""))
    if date_match:
        day = int(date_match.group(1))
        month = int(date_match.group(2))
        if 1 <= month <= 12 and day > 0:
            proposition = (
                "Proposição: decodificação da data citada e checagem da regra de "
                f"calendário; {_MONTH_NAMES_PT[month]} não tem dia {day}."
            )

    source_id = _example_source_id(example_row)
    raw_url = str(example_row.get("url_origem") or "").strip()
    if raw_url and city.sapl is not None and _same_origin(raw_url, city.sapl.base_url):
        source_href = raw_url
        source_label = "Consultar norma no SAPL"
    elif raw_url and any(_same_origin(raw_url, u) for u in city.allowed_source_urls):
        source_href = raw_url
        source_label = "Consultar norma na fonte oficial"
    elif city.is_sapl_only and city.sapl is not None and source_id is not None:
        source_href = f"{city.sapl.base_url.rstrip('/')}/norma/{source_id}"
        source_label = "Consultar norma no SAPL"
    else:
        source_href = portal_url
        source_label = portal_label

    return {
        "label": "Exemplo real",
        "citation": citation,
        "excerpt": excerpt,
        "proposition": proposition,
        "source_href": source_href,
        "source_label": source_label,
    }


def _index_lean_theorems(
    repo_root: Path,
    *,
    proof_base_url: str | None = None,
    module_prefix: str | None = None,
) -> dict[str, str]:
    achados_dir = repo_root / "BrLaw" / "Achados"
    if not achados_dir.is_dir():
        return {}
    base_url = (proof_base_url or f"{REPO_URL}/blob/main/BrLaw/Achados").rstrip("/")
    urls: dict[str, str] = {}
    for path in sorted(achados_dir.glob("*.lean")):
        if module_prefix is not None and not is_city_lean_module(
            path.stem, module_prefix
        ):
            continue
        for lineno, line in enumerate(
            path.read_text(encoding="utf-8", errors="replace").splitlines(),
            start=1,
        ):
            m = RE_THEOREM_DEF.match(line)
            if m:
                urls[m.group(1)] = f"{base_url}/{path.name}#L{lineno}"
    return urls


def _compact_evidence(evidencias: list[dict] | None) -> list[dict]:
    out: list[dict] = []
    for ev in evidencias or []:
        tipo_fonte = ev.get("tipo_fonte", "")
        item = {
            "papel": ev.get("papel", ""),
            "tipo_fonte": tipo_fonte,
            "snapshot": ev.get("snapshot", ""),
            "sha256": ev.get("sha256", ""),
            "trecho_exato": (ev.get("trecho_exato") or "")[:320],
            "inicio": int(ev.get("inicio", 0)),
            "fim": int(ev.get("fim", 0)),
            "linha_inicio": int(ev.get("linha_inicio", 1)),
            "linha_fim": int(ev.get("linha_fim", 1)),
            "ponteiro_json": ev.get("ponteiro_json") or "",
        }
        if tipo_fonte == "texto_extraido":
            raw_sid = ev.get("source_id")
            if (
                isinstance(raw_sid, int)
                and not isinstance(raw_sid, bool)
                and raw_sid > 0
            ):
                item["source_id"] = raw_sid
        out.append(item)
    return out


def _evidence_snapshot_fingerprint(rows: list[dict]) -> str:
    h = hashlib.sha256()
    for r in rows:
        row_id = str(r.get("id") or "")
        for idx, ev in enumerate(r.get("evidencias") or []):
            if ev.get("tipo_fonte") != "texto_extraido" or "source_id" not in ev:
                continue
            h.update(
                f"{row_id}|{idx}|{ev['source_id']}|{ev.get('sha256', '')}|{ev.get('inicio', 0)}|{ev.get('fim', 0)}\n".encode()
            )
    return h.hexdigest()[:12]


def _build_legislatura_by_sid(
    catalog_entries: list[dict], city: CityConfig
) -> dict[int, int]:
    leg_bounds = [
        (
            leg.numero,
            date.fromisoformat(leg.data_inicio),
            date.fromisoformat(leg.data_fim),
        )
        for leg in city.legislaturas
    ]
    out: dict[int, int] = {}
    for entry in catalog_entries:
        sid = entry.get("source_id")
        if sid is None or isinstance(sid, bool):
            continue
        sid_int = int(sid)
        if sid_int in out:
            continue
        eff_date, _ = resolve_norm_date(entry, city.date_overrides)
        if eff_date is None:
            continue
        for num, start, end in leg_bounds:
            if start <= eff_date <= end:
                out[sid_int] = num
                break
    return out


def _compact_rows(
    achados: list[dict],
    theorem_urls: dict[str, str] | None = None,
    topic_by_norma: dict[str, str] | None = None,
    origin_law_ids: list[int | None] | None = None,
    origin_link_ids: list[int | None] | None = None,
    target_link_ids: list[int | None] | None = None,
    legislatura_by_sid: dict[int, int] | None = None,
) -> list[dict]:
    theorem_urls = theorem_urls or {}
    topic_by_norma = topic_by_norma or {}
    legislatura_by_sid = legislatura_by_sid or {}
    rows: list[dict] = []
    for idx, item in enumerate(achados):
        norma_origem = item.get("norma_origem", "")
        m = RE_NORMA_LABEL.match(norma_origem)
        tipo = m.group(1) if m else "OUTRO"
        ano = int(m.group(2)) if m else 0
        teorema = item.get("teorema", "")
        origin_law_id = (
            origin_law_ids[idx]
            if origin_law_ids is not None and idx < len(origin_law_ids)
            else None
        )
        origin_link_id = (
            origin_link_ids[idx]
            if origin_link_ids is not None and idx < len(origin_link_ids)
            else origin_law_id
        )
        target_link_id = (
            target_link_ids[idx]
            if target_link_ids is not None and idx < len(target_link_ids)
            else None
        )
        leg_num = (
            legislatura_by_sid.get(origin_law_id) if origin_law_id is not None else None
        )
        rows.append(
            {
                "id": item.get("id", ""),
                "categoria": item.get("categoria", ""),
                "grau": item.get("grau", ""),
                "extracao": item.get("extracao") or "",
                "tipo": tipo,
                "ano": ano,
                "legislatura": leg_num,
                "norma_origem": norma_origem,
                "origin_law_id": origin_law_id,
                "origin_link_id": origin_link_id,
                "url_origem": item.get("url_origem", ""),
                "norma_alvo": item.get("norma_alvo", ""),
                "target_link_id": target_link_id,
                "url_alvo": item.get("url_alvo", ""),
                "detalhe": item.get("detalhe", ""),
                "trecho": (item.get("trecho") or "")[:320],
                "evidencias": _compact_evidence(item.get("evidencias")),
                "teorema": teorema,
                "url_prova": theorem_urls.get(teorema, ""),
                "tema": topic_by_norma.get(norma_origem, "outros"),
                "evidencia": item.get("evidencia", ""),
            }
        )
    return rows


def _source_tile_label(city: CityConfig) -> str:
    if city.is_sapl_only:
        return "SAPL"
    if city.adapter == "prefeitura_sapl":
        return "Prefeitura + SAPL"
    if city.adapter == "google_drive":
        return "Câmara"
    if city.adapter == "dom_sc":
        if city.dom_sc is not None and city.dom_sc.camara_resolucoes is not None:
            return "DOM/SC + Câmara"
        return "DOM/SC"
    return "Prefeitura"


def generate_site(
    resultados_dir: Path,
    out_path: Path,
    data_dir: Path | None = None,
    use_cache: bool = True,
    *,
    city: CityConfig | None = None,
    registry: CityRegistry | None = None,
    repo_root: Path | None = None,
    flags_dir: Path | None = None,
) -> int:
    """Write the HTML dashboard shell, versioned static assets, and catalog/search data. Returns finding count."""
    achados = json.loads((resultados_dir / "achados.json").read_text(encoding="utf-8"))
    resumo = json.loads((resultados_dir / "resumo.json").read_text(encoding="utf-8"))
    repo_root = repo_root if repo_root is not None else out_path.parent.parent
    explicit_registry = registry is not None
    resolved_registry = registry if registry is not None else load_registry()
    city = city if city is not None else city_from_registry(resolved_registry)
    switcher_entries = _switcher_entries(
        city, resolved_registry, explicit_registry=explicit_registry
    )
    resolved_flags_dir = flags_dir if flags_dir is not None else CITY_FLAGS_DIR
    flag_sources: dict[str, Path] = {}
    for entry in switcher_entries:
        flag_src = resolve_flag_asset(entry.slug, resolved_flags_dir, required=False)
        if flag_src is not None:
            flag_sources[entry.slug] = flag_src
    theorem_urls = _index_lean_theorems(
        repo_root,
        proof_base_url=city.proof_base_url,
        module_prefix=city.lean_module_prefix,
    )

    if data_dir is None:
        data_dir = city.data_dir(repo_root)
    topic_by_norma: dict[str, str] = {}
    origin_law_ids: list[int | None] = []
    catalog_entries: list[dict] = []
    usable_text_ids: set[int] = set()
    quality_by_sid: dict[int, dict] = {}
    asset_urls: dict[str, object] = {}
    ai_drafting_by_sid, ai_drafting_meta = _load_ai_drafting(resultados_dir)
    ai_attached_sids: set[int] = set()
    catalog_count = generate_catalog_assets(
        data_dir,
        achados,
        resumo,
        out_path.parent,
        topics_out=topic_by_norma,
        origin_ids_out=origin_law_ids,
        catalog_out=catalog_entries,
        usable_text_ids_out=usable_text_ids,
        quality_by_sid_out=quality_by_sid,
        asset_urls_out=asset_urls,
        use_cache=use_cache,
        ai_drafting_by_sid=ai_drafting_by_sid,
        ai_attached_sids_out=ai_attached_sids,
        exempt_mixed_case=city.quality_exempt_mixed_case,
        place_anchors=city.quality_place_anchors,
        clean_text_fn=(
            strip_appended_publication_pages if city.adapter == "google_drive" else None
        ),
    )
    if not ai_attached_sids:
        ai_drafting_meta = None
    origin_link_ids = _resolve_norm_link_ids(
        achados,
        catalog_entries,
        base_ids=origin_law_ids,
    )
    target_records = [
        {
            "urn_origem": item.get("urn_alvo", ""),
            "url_origem": item.get("url_alvo", ""),
        }
        for item in achados
    ]
    target_link_ids = _resolve_norm_link_ids(target_records, catalog_entries)
    legislatura_by_sid = (
        _build_legislatura_by_sid(catalog_entries, city) if catalog_entries else {}
    )
    rows = _compact_rows(
        achados,
        theorem_urls,
        topic_by_norma,
        origin_law_ids,
        origin_link_ids,
        target_link_ids,
        legislatura_by_sid,
    )

    catalog_by_sid = {int(entry["source_id"]): entry for entry in catalog_entries}
    referenced_sids: set[int] = set()
    for row in rows:
        evs = row.get("evidencias") or []
        if evs:
            for ev in evs:
                if ev.get("tipo_fonte") != "texto_extraido":
                    continue
                sid = ev.get("source_id")
                if isinstance(sid, int) and sid > 0:
                    referenced_sids.add(sid)
        else:
            for key in ("origin_link_id", "origin_law_id"):
                sid = row.get(key)
                if isinstance(sid, int) and sid > 0:
                    referenced_sids.add(sid)
    low_quality_sources: dict[str, dict] = {}
    for sid in sorted(referenced_sids):
        q = quality_by_sid.get(sid)
        if q and q.get("b") == "baixa":
            cat_entry = catalog_by_sid.get(sid) or {}
            low_quality_sources[str(sid)] = {
                **q,
                "p": cat_entry.get("url_pdf") or "",
                "u": cat_entry.get("url_norma") or "",
            }

    resumo_embed = {k: v for k, v in resumo.items() if k != "revogadas"}
    persisted_leg = resumo_embed.get("achados_por_legislatura")
    has_persisted_leg = (
        isinstance(persisted_leg, dict)
        and isinstance(persisted_leg.get("legislaturas"), list)
        and len(persisted_leg["legislaturas"]) > 0
    )
    if has_persisted_leg:
        resumo_embed["achados_por_legislatura"] = backfill_legislature_mayors(
            persisted_leg, city=city
        )
    elif catalog_entries:
        resumo_embed["achados_por_legislatura"] = compute_legislature_aggregates(
            catalog_entries,
            achados,
            city=city,
            usable_text_source_ids=usable_text_ids,
        )
    evidence_fingerprint = _evidence_snapshot_fingerprint(rows)
    payload_json = json.dumps(
        {
            "schema_version": SITE_DATA_SCHEMA_VERSION,
            "resumo": resumo_embed,
            "rows": rows,
            "severities": SEVERITY_META,
            "categories": CATEGORY_META,
            "category_groups": [
                {"label": label, "categories": list(ids)}
                for label, ids in CATEGORY_GROUPS
            ],
            "stopwords": sorted(STOPWORDS),
            "evidence": EVIDENCE_META,
            "evidence_unknown": EVIDENCE_UNKNOWN,
            "topics": TOPIC_LABELS,
            "catalog_count": catalog_count,
            "evidence_fingerprint": evidence_fingerprint,
            "quality_reasons": QUALITY_REASON_META,
            "low_quality_sources": low_quality_sources,
            "ai_drafting_meta": ai_drafting_meta,
            "source_meta": {
                "adapter": city.adapter,
                "label": city.source_label,
                "tile_label": _source_tile_label(city),
                "sapl_base_url": city.sapl.base_url if city.sapl is not None else "",
                "is_sapl_only": city.is_sapl_only,
            },
        },
        ensure_ascii=True,
        separators=(",", ":"),
    )
    payload_js_literal = json.dumps(payload_json, ensure_ascii=True).replace(
        "<", "\\u003c"
    )
    data_js_bytes = (
        f"globalThis.LAW_AUDIT_SITE_DATA = JSON.parse({payload_js_literal});\n".encode()
    )

    template_text = SITE_TEMPLATE_PATH.read_text(encoding="utf-8")
    overlays_html = SITE_OVERLAYS_PATH.read_text(encoding="utf-8").strip()
    styles_css, styles_bytes = bundle_site_styles(SITE_STYLES_PATH)
    switcher_js_bytes = SITE_SWITCHER_JS_PATH.read_bytes()
    app_js_bytes = SITE_APP_JS_PATH.read_bytes()

    theme_color_light, theme_color_dark = _extract_theme_bg_colors(styles_css)

    assets_dir = out_path.parent / "assets"
    styles_hash = _write_versioned_bytes(assets_dir / "styles.css", styles_bytes)
    switcher_hash = _write_versioned_bytes(
        assets_dir / "city-switcher.js", switcher_js_bytes
    )
    data_hash = _write_versioned_bytes(assets_dir / "data.js", data_js_bytes)
    app_hash = _write_versioned_bytes(assets_dir / "app.js", app_js_bytes)
    published_flags = _sync_city_flag_assets(assets_dir, flag_sources)

    relationships_bytes = _load_relationships_asset(resultados_dir)
    relationships_asset_path = assets_dir / "relationships.json"
    if relationships_bytes is not None:
        rel_hash = _write_versioned_bytes(relationships_asset_path, relationships_bytes)
        asset_urls["relationships"] = f"assets/relationships.json?v={rel_hash}"
    elif relationships_asset_path.exists():
        relationships_asset_path.unlink()

    asset_urls_json = json.dumps(
        asset_urls,
        ensure_ascii=True,
        sort_keys=True,
        separators=(",", ":"),
    ).replace("</", "<\\/")

    content_template = Template(template_text)
    site_url = city.site_url
    social_image_alt = (
        f"{city.site_title}: pesquisa de leis públicas "
        "da Câmara Municipal e verificação automatizada dos textos oficiais."
    )
    social_meta = PageSocialMeta(
        description=city.site_description,
        canonical_url=site_url,
        site_name=city.site_title,
        title=city.site_title,
        image_url=f"{site_url}social-card.png",
        image_width=SITE_SOCIAL_IMAGE_WIDTH,
        image_height=SITE_SOCIAL_IMAGE_HEIGHT,
        image_alt=social_image_alt,
    )
    sapl_url = f"{city.sapl.base_url}/" if city.sapl is not None else None
    feedback_mailto = feedback_mailto_url(city.name)
    site_footer_html = render_site_footer(
        repo_url=city.repo_url,
        feedback_mailto=feedback_mailto,
        lead_slot_html=render_city_glossary_slot(),
        context_item_html=render_city_source_slot(
            sapl_url,
            source_url=city.source_url,
            city_name=city.name,
            source_label=city.source_label,
            is_sapl_only=city.is_sapl_only,
        ),
    )
    metadata_source_html = (
        '<abbr title="Sistema de Apoio ao Processo Legislativo">SAPL</abbr>'
        if city.is_sapl_only
        else "catálogo oficial"
    )
    main_html = content_template.substitute(
        city_name=html_escape(city.name, quote=True),
        metadata_source_html=metadata_source_html,
    )

    def _render_shell(root_prefix: str) -> str:
        flag_urls = {
            slug: f"{root_prefix}assets/flags/{filename}?v={file_hash}"
            for slug, (filename, file_hash) in published_flags.items()
        }
        city_switcher_html = render_city_switcher(
            trigger_label=city.name,
            trigger_flag_url=flag_urls.get(city.slug),
            hub_url=resolved_registry.hub_url,
            hub_is_current=False,
            entries=switcher_entries,
            current_slug=city.slug,
            flag_urls=flag_urls,
        )
        findings_href = f"{root_prefix}achados"
        catalog_href = f"{root_prefix}catalogo"
        nav_links_html = _render_city_nav_links(
            home_href=root_prefix,
            findings_href=findings_href,
            catalog_href=catalog_href,
            is_spa_shell=True,
        )
        switcher_js_url = html_escape(
            f"{root_prefix}assets/city-switcher.js?v={switcher_hash}", quote=True
        )
        data_js_url = html_escape(
            f"{root_prefix}assets/data.js?v={data_hash}", quote=True
        )
        app_js_url = html_escape(f"{root_prefix}assets/app.js?v={app_hash}", quote=True)
        after_shell_html = (
            f"{overlays_html}\n"
            f'<script id="site-assets" type="application/json">\n{asset_urls_json}\n</script>\n'
            f'<script src="{switcher_js_url}"></script>\n'
            f'<script src="{data_js_url}"></script>\n'
            f'<script src="{app_js_url}"></script>'
        )
        return render_site_shell(
            title=city.site_title,
            theme_color_light=theme_color_light,
            theme_color_dark=theme_color_dark,
            favicon_url=f"{root_prefix}favicon.svg",
            styles_css_url=f"{root_prefix}assets/styles.css?v={styles_hash}",
            social_meta=social_meta,
            city_switcher_html=city_switcher_html,
            nav_links_html=nav_links_html,
            main_html=main_html,
            site_footer_html=site_footer_html,
            after_shell_html=after_shell_html,
        )

    out_path.parent.mkdir(parents=True, exist_ok=True)
    write_site_static_assets(
        out_path.parent,
        aria_label=f"Legislação Municipal de {city.name}",
        slug=city.slug,
    )
    out_path.write_text(_render_shell("./"), encoding="utf-8")
    route_shell_html = _render_shell("../")
    for route_name in SITE_ROUTE_ENTRYPOINTS:
        route_path = out_path.parent / route_name / "index.html"
        route_path.parent.mkdir(parents=True, exist_ok=True)
        route_path.write_text(route_shell_html, encoding="utf-8")
    flag_rel_urls = {
        slug: f"assets/flags/{filename}?v={file_hash}"
        for slug, (filename, file_hash) in published_flags.items()
    }
    fallback_switcher_html = render_city_switcher(
        trigger_label=city.name,
        trigger_flag_url=flag_rel_urls.get(city.slug),
        hub_url=resolved_registry.hub_url,
        hub_is_current=False,
        entries=switcher_entries,
        current_slug=city.slug,
        flag_urls=flag_rel_urls,
        defer_flag_src=True,
    )
    (out_path.parent / "404.html").write_text(
        _render_404_fallback(
            city,
            theme_color_light=theme_color_light,
            theme_color_dark=theme_color_dark,
            styles_css_rel=f"assets/styles.css?v={styles_hash}",
            switcher_js_rel=f"assets/city-switcher.js?v={switcher_hash}",
            city_switcher_html=fallback_switcher_html,
            sapl_url=sapl_url,
            feedback_mailto=feedback_mailto,
            include_catalog_tab=catalog_count > 0,
        ),
        encoding="utf-8",
    )
    return len(rows)


def _resolve_out_dir(raw: Path | None, default: Path, repo_root: Path) -> Path:
    if raw is None:
        return default
    return raw if raw.is_absolute() else repo_root / raw


def main(argv: list[str] | None = None, *, repo_root: Path | None = None) -> None:
    parser = argparse.ArgumentParser(
        description="Generate the static dashboard bundle."
    )
    add_city_argument(parser)
    parser.add_argument(
        "--all-cities",
        action="store_true",
        help="Build static bundles for every active city under build/sites/<slug>/ (or --out-dir/<slug>/).",
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        help="Destination directory for one city, or parent directory of <slug>/ when --all-cities is set.",
    )
    parser.add_argument(
        "--no-cache",
        action="store_true",
        help="Disable the incremental SQLite cache and rebuild all catalog assets.",
    )
    args = parser.parse_args(argv)
    if args.all_cities and args.city is not None:
        parser.error("--city and --all-cities cannot be used together")
    repo_root = repo_root or Path(__file__).resolve().parent.parent
    try:
        registry = load_registry()
    except ValueError as exc:
        parser.error(str(exc))
    if args.all_cities:
        base_out = _resolve_out_dir(
            args.out_dir, repo_root / "build" / "sites", repo_root
        )
        for city in registry.active_cities():
            out_index = base_out / city.slug / "index.html"
            n = generate_site(
                city.resultados_dir(repo_root),
                out_index,
                use_cache=not args.no_cache,
                city=city,
                registry=registry,
                repo_root=repo_root,
            )
            print(f"Generated {out_index} with {n} findings.")
        return
    try:
        city = city_from_registry(registry, args.city)
    except ValueError as exc:
        parser.error(str(exc))
    out_dir = _resolve_out_dir(args.out_dir, repo_root / "docs", repo_root)
    out_index = out_dir / "index.html"
    n = generate_site(
        city.resultados_dir(repo_root),
        out_index,
        use_cache=not args.no_cache,
        city=city,
        registry=registry,
        repo_root=repo_root,
    )
    print(f"Generated {out_index} with {n} findings.")


if __name__ == "__main__":
    main()
