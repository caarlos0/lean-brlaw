"""Lean category handlers for the Remissoes family (BrLaw.Evidencia.Remissoes / BrLaw.Regras.Remissoes)."""

from __future__ import annotations

import hashlib
import json

from scripts.analyze import (
    SUPPORTED_TIPO_SIGLA,
    _parse_positive_norm_num,
    decode_article_header_strict,
    decode_citation_strict,
    decode_collision_action_clause_strict,
    decode_collision_vigencia_clause_strict,
    decode_consolidated_repeal_header_strict,
    decode_device_citation_strict,
    decode_hierarchy_clause_strict,
    decode_repeal_clause_norms_strict,
    decode_repeal_clause_strict,
    ementa_citada_matches_catalog_text,
    header_gender_matches_tipo,
    header_prefix_has_no_device_marker,
    is_valid_ymd,
    resolve_collision_effective_date_strict,
    verify_remissao_artigo_inexistente_alvo_strict,
    verify_remissao_dispositivo_duplicado_alvo_strict,
)
from scripts.lean_handlers.common import (
    _TIPO_SIGLA_LEAN,
    CategoryHandler,
    _atree,
    _base_data_lean,
    _check_ev_kind,
    _emit_norma_alvo_theorem,
    _emit_recorte_theorem,
    _escape_lean_str,
    _evidencia_catalogo_lit,
    _fonte_trecho_lit,
    _index_verified_evidences,
    _lean_bool,
    _require_catalog_group,
    _require_role,
    _resultado_temporal_lean,
    _validate_text_source_locator,
)

_FORBIDDEN_HEADER_PAYLOAD_KEYS = frozenset(
    {"revogada", "base_data", "data_corte", "resultado_temporal", "data_revogacao"}
)


def _validate_remissao_cabecalho_revogacao(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    forbidden = _FORBIDDEN_HEADER_PAYLOAD_KEYS.intersection(payload.keys())
    if forbidden:
        raise ValueError(
            f"Verified consolidated-header claim {item_id} cannot carry operative fields: "
            f"{sorted(forbidden)}"
        )
    if payload.get("esperado") != "cabecalhoRevogacao":
        raise ValueError(
            f"Verified consolidated-header claim {item_id} must set esperado='cabecalhoRevogacao'"
        )
    by_papel = _index_verified_evidences(evidencias, item_id)
    cit_ev = _require_role(by_papel, "remissao_origem", item_id)
    pref_ev = _require_role(by_papel, "cabecalho_alvo_prefixo", item_id)
    rev_ev = _require_role(by_papel, "revogacao_alvo", item_id)
    cat_orig = _validate_catalog_record_strict(by_papel, "cat_origem", item_id)
    cat_alvo = _validate_catalog_record_strict(by_papel, "cat_alvo", item_id)
    orig_key = (cat_orig["tipo_sigla"], cat_orig["numero"], cat_orig["ano"])
    alvo_key = (cat_alvo["tipo_sigla"], cat_alvo["numero"], cat_alvo["ano"])
    if (
        cat_orig["urn"] == cat_alvo["urn"]
        or cat_orig["source_id"] == cat_alvo["source_id"]
        or orig_key == alvo_key
    ):
        raise ValueError(
            f"Verified consolidated-header claim {item_id} origin and target must be distinct"
        )
    _validate_text_source_locator(cit_ev, item, item_id, "remissao_origem")
    alvo_ref = {"urn_origem": item.get("urn_alvo")}
    _validate_text_source_locator(pref_ev, alvo_ref, item_id, "cabecalho_alvo_prefixo")
    _validate_text_source_locator(rev_ev, alvo_ref, item_id, "revogacao_alvo")
    if (
        pref_ev["urn"] != rev_ev["urn"]
        or int(pref_ev["source_id"]) != int(rev_ev["source_id"])
        or pref_ev["snapshot"] != rev_ev["snapshot"]
        or pref_ev["sha256"] != rev_ev["sha256"]
        or int(pref_ev["inicio"]) != 0
        or int(pref_ev["linha_inicio"]) != 1
        or int(rev_ev["inicio"]) >= int(rev_ev["fim"])
        or int(pref_ev["fim"]) != int(rev_ev["fim"])
        or int(rev_ev["fim"]) > 800
    ):
        raise ValueError(
            f"Verified consolidated-header claim {item_id} has invalid header prefix bounds"
        )
    pref_txt = str(pref_ev["trecho_exato"])
    rev_txt = str(rev_ev["trecho_exato"])
    rev_ini = int(rev_ev["inicio"])
    rev_fim = int(rev_ev["fim"])
    if (
        len(pref_txt) != rev_fim
        or len(rev_txt) != rev_fim - rev_ini
        or pref_txt[rev_ini:] != rev_txt
    ):
        raise ValueError(
            f"Verified consolidated-header claim {item_id} prefix does not bind header span"
        )
    if not header_prefix_has_no_device_marker(pref_txt[:rev_ini]):
        raise ValueError(
            f"Verified consolidated-header claim {item_id} header prefix contains device marker"
        )
    if not header_gender_matches_tipo(str(cat_alvo["tipo_sigla"]), rev_txt):
        raise ValueError(
            f"Verified consolidated-header claim {item_id} header gender disagrees with target type {cat_alvo['tipo_sigla']!r}"
        )
    rem = payload["remissao"]
    dec_cit = decode_citation_strict(str(cit_ev["trecho_exato"]))
    if (
        dec_cit is None
        or dec_cit["artigo"] != int(rem["artigo"])
        or dec_cit["paragrafo"] != int(rem["paragrafo"])
        or (dec_cit["tipo"], dec_cit["numero"], dec_cit["ano"]) != alvo_key
        or (
            dec_cit["data_escrita"] is not None
            and dec_cit["data_escrita"] != cat_alvo["data_int"]
        )
    ):
        raise ValueError(
            f"Verified claim {item_id} citation quote does not decode to expected target"
        )
    dec_hdr = decode_consolidated_repeal_header_strict(rev_txt)
    rep = payload.get("revogadora_reportada")
    rep_key = (
        (
            str(rep.get("tipo") or ""),
            int(rep.get("numero") or 0),
            int(rep.get("ano") or 0),
        )
        if isinstance(rep, dict)
        else None
    )
    if (
        dec_hdr is None
        or dec_hdr["data_escrita"] is not None
        or rep_key is None
        or rep_key[0] not in _TIPO_SIGLA_LEAN
        or (dec_hdr["tipo"], dec_hdr["numero"], dec_hdr["ano"]) != rep_key
        or rep_key == alvo_key
        or rep_key == orig_key
    ):
        raise ValueError(
            f"Verified claim {item_id} consolidated header does not match revogadora_reportada"
        )


def _require_matching_cat_alvo_ementa(
    by_papel: dict[str, dict], dec_events: list[dict], item_id: str
) -> None:
    cited_ementas = [
        ev["ementa_citada"] for ev in dec_events if ev.get("ementa_citada") is not None
    ]
    if not cited_ementas:
        return
    em_ev = _require_role(by_papel, "cat_alvo_ementa", item_id)
    alvo_sid_ev = _require_role(by_papel, "cat_alvo_source_id", item_id)
    if (
        em_ev.get("tipo_fonte") != "catalogo_sapl"
        or em_ev.get("ponteiro_json") != "/ementa"
        or not _is_strict_int(em_ev.get("source_id"))
        or em_ev.get("source_id") != alvo_sid_ev.get("source_id")
        or em_ev.get("urn") != alvo_sid_ev.get("urn")
        or em_ev.get("snapshot") != alvo_sid_ev.get("snapshot")
        or em_ev.get("sha256") != alvo_sid_ev.get("sha256")
    ):
        raise ValueError(
            f"Verified claim {item_id} cat_alvo_ementa must match cat_alvo catalog record metadata"
        )
    try:
        pairs = json.loads(
            "{" + str(em_ev.get("trecho_exato") or "") + "}", object_pairs_hook=list
        )
    except json.JSONDecodeError as exc:
        raise ValueError(
            f"Verified claim {item_id} cat_alvo_ementa is not a valid JSON field"
        ) from exc
    if (
        not isinstance(pairs, list)
        or len(pairs) != 1
        or pairs[0][0] != "ementa"
        or not isinstance(pairs[0][1], str)
    ):
        raise ValueError(
            f"Verified claim {item_id} cat_alvo_ementa does not decode to a single ementa string"
        )
    cat_ementa = pairs[0][1]
    for em_cit in cited_ementas:
        if not ementa_citada_matches_catalog_text(em_cit, cat_ementa):
            raise ValueError(
                f"Verified claim {item_id} cat_alvo_ementa does not match cited ementa"
            )


def _validate_remissao_norma_revogada(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    modo = payload.get("modo")
    if modo == "cabecalho_consolidado":
        _validate_remissao_cabecalho_revogacao(item, payload, evidencias, item_id)
        return
    if modo is not None:
        raise ValueError(
            f"Verified claim {item_id} has unsupported remissao_norma_revogada modo={modo!r}"
        )
    by_papel = _index_verified_evidences(evidencias, item_id)
    cit_ev = _require_role(by_papel, "remissao_origem", item_id)
    rev_ev = _require_role(by_papel, "revogacao_alvo", item_id)
    _require_catalog_group(by_papel, "cat_origem", item_id)
    _require_catalog_group(by_papel, "cat_alvo", item_id)
    _require_catalog_group(by_papel, "cat_revogadora", item_id)
    _base_data_lean(str(payload.get("base_data") or ""), item_id)
    _resultado_temporal_lean(str(payload.get("resultado_temporal") or ""), item_id)
    if int(payload.get("data_corte") or 0) <= 0:
        raise ValueError(f"Verified claim {item_id} is missing valid data_corte")
    rem = payload["remissao"]
    dec_cit = decode_citation_strict(str(cit_ev["trecho_exato"]))
    if (
        dec_cit is None
        or dec_cit["artigo"] != int(rem["artigo"])
        or dec_cit["paragrafo"] != int(rem["paragrafo"])
    ):
        raise ValueError(
            f"Verified claim {item_id} citation quote does not decode to expected target"
        )
    dec_revs = decode_repeal_clause_norms_strict(str(rev_ev["trecho_exato"]))
    if not dec_revs or any(ev["artigo"] != 0 for ev in dec_revs):
        raise ValueError(
            f"Verified claim {item_id} repeal quote is not an operative whole-norm repeal"
        )
    _require_matching_cat_alvo_ementa(by_papel, dec_revs, item_id)


def _render_verified_remissao_cabecalho_revogacao(
    lines: list[str],
    thm: str,
    payload: dict,
    by_papel: dict[str, dict],
) -> None:
    rem = payload["remissao"]
    rep = payload["revogadora_reportada"]
    tipo_lean = _TIPO_SIGLA_LEAN[str(rep["tipo"])]
    rev_key_lit = (
        f"{{ tipo := {tipo_lean}, numero := {int(rep['numero'])}, "
        f"ano := {int(rep['ano'])} }}"
    )
    lines.append(
        f"def {thm}_citacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['remissao_origem'])}"
    )
    lines.append(
        f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"def {thm}_prefixo_alvo : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['cabecalho_alvo_prefixo'])}"
    )
    lines.append(
        f"def {thm}_cabecalho : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['revogacao_alvo'])}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.RemissaoCabecalhoRevogacaoConfere "
        f"{thm}_citacao {thm}_cat_orig {thm}_cat_alvo {thm}_prefixo_alvo {thm}_cabecalho "
        f"{int(rem['artigo'])} {int(rem['paragrafo'])} {rev_key_lit} := by decide +kernel"
    )


def _render_verified_remissao_norma_revogada(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    modo = payload.get("modo")
    if modo == "cabecalho_consolidado":
        _render_verified_remissao_cabecalho_revogacao(lines, thm, payload, by_papel)
        return
    if modo is not None:
        raise ValueError(
            f"Verified claim {item['id']} has unsupported remissao_norma_revogada modo={modo!r}"
        )
    rem = payload["remissao"]
    base_lean = _base_data_lean(str(payload["base_data"]), item["id"])
    res_lean = _resultado_temporal_lean(str(payload["resultado_temporal"]), item["id"])
    lines.append(
        f"def {thm}_citacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['remissao_origem'])}"
    )
    lines.append(
        f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"def {thm}_revogacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['revogacao_alvo'])}"
    )
    lines.append(
        f"def {thm}_cat_rev : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_revogadora')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.RemissaoNormaRevogadaConfere "
        f"{thm}_citacao {thm}_cat_orig {thm}_cat_alvo {thm}_revogacao {thm}_cat_rev "
        f"{base_lean} {int(payload['data_corte'])} {int(rem['artigo'])} {int(rem['paragrafo'])} "
        f"{res_lean} := by decide +kernel"
    )


def _validate_remissao_futura(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    cit_ev = _require_role(by_papel, "remissao_origem", item_id)
    _require_catalog_group(by_papel, "cat_origem", item_id)
    _require_catalog_group(by_papel, "cat_alvo", item_id)
    dec_cit = decode_citation_strict(str(cit_ev["trecho_exato"]))
    art_exp = int(payload.get("artigo", item.get("artigo", 0)))
    par_exp = int(payload.get("paragrafo", item.get("paragrafo", 0)))
    if (
        dec_cit is None
        or dec_cit["artigo"] != art_exp
        or dec_cit["paragrafo"] != par_exp
    ):
        raise ValueError(
            f"Verified claim {item_id} citation quote does not decode to expected target"
        )
    if int(payload["data_origem"]) >= int(payload["data_alvo"]):
        raise ValueError(
            f"Verified claim {item_id} does not satisfy data_origem < data_alvo"
        )


def _render_verified_remissao_futura(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    art_val = int(payload.get("artigo", item.get("artigo", 0)))
    par_val = int(payload.get("paragrafo", item.get("paragrafo", 0)))
    lines.append(
        f"def {thm}_citacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['remissao_origem'])}"
    )
    lines.append(
        f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.RemissaoFuturaConfere "
        f"{thm}_citacao {thm}_cat_orig {thm}_cat_alvo "
        f"{art_val} {par_val} {int(payload['data_origem'])} {int(payload['data_alvo'])} "
        f":= by decide +kernel"
    )


def _render_unverified_remissao_futura(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"BrLaw.Regras.remissaoFutura {payload['data_origem']} {payload['data_alvo']} = true"


def _validate_revogacao_duplicada(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    rev1_ev = _require_role(by_papel, "primeira_revogacao", item_id)
    rev2_ev = _require_role(by_papel, "segunda_revogacao", item_id)
    _require_catalog_group(by_papel, "cat_alvo", item_id)
    _require_catalog_group(by_papel, "cat_rev1", item_id)
    _require_catalog_group(by_papel, "cat_rev2", item_id)
    _base_data_lean(str(payload.get("base_data") or ""), item_id)
    dec1 = decode_repeal_clause_norms_strict(str(rev1_ev["trecho_exato"]))
    dec2 = decode_repeal_clause_norms_strict(str(rev2_ev["trecho_exato"]))
    if (
        not dec1
        or any(ev["artigo"] != 0 for ev in dec1)
        or not dec2
        or any(ev["artigo"] != 0 for ev in dec2)
    ):
        raise ValueError(
            f"Verified claim {item_id} repeal quotes must be operative whole-norm repeals"
        )
    _require_matching_cat_alvo_ementa(by_papel, [*dec1, *dec2], item_id)
    if int(payload["primeira"]) >= int(payload["segunda"]):
        raise ValueError(
            f"Verified claim {item_id} does not satisfy primeira < segunda"
        )


def _render_verified_revogacao_duplicada(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    base_lean = _base_data_lean(str(payload["base_data"]), item["id"])
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"def {thm}_rev1 : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['primeira_revogacao'])}"
    )
    lines.append(
        f"def {thm}_cat_rev1 : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_rev1')}"
    )
    lines.append(
        f"def {thm}_rev2 : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['segunda_revogacao'])}"
    )
    lines.append(
        f"def {thm}_cat_rev2 : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_rev2')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.RevogacaoDuplicadaConfere "
        f"{thm}_cat_alvo {thm}_rev1 {thm}_cat_rev1 {thm}_rev2 {thm}_cat_rev2 "
        f"{base_lean} {int(payload['primeira'])} {int(payload['segunda'])} := by decide +kernel"
    )


def _render_unverified_revogacao_duplicada(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"BrLaw.Regras.revogacaoDuplicada {payload['primeira']} {payload['segunda']} = true"


def _validate_remissao_artigo_revogado(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    cit_ev = _require_role(by_papel, "remissao_origem", item_id)
    art_ev = _require_role(by_papel, "artigo_alvo_revogado", item_id)
    rev_ev = _require_role(by_papel, "revogacao_artigo_alvo", item_id)
    _require_catalog_group(by_papel, "cat_origem", item_id)
    _require_catalog_group(by_papel, "cat_alvo", item_id)
    _require_catalog_group(by_papel, "cat_revogadora", item_id)
    _base_data_lean(str(payload.get("base_data") or ""), item_id)
    _resultado_temporal_lean(str(payload.get("resultado_temporal") or ""), item_id)
    if int(payload.get("data_corte") or 0) <= 0:
        raise ValueError(f"Verified claim {item_id} is missing valid data_corte")
    rem = payload["remissao"]
    art_exp = int(rem["artigo"])
    dec_cit = decode_citation_strict(str(cit_ev["trecho_exato"]))
    if (
        dec_cit is None
        or dec_cit["artigo"] != art_exp
        or dec_cit["paragrafo"] != int(rem["paragrafo"])
    ):
        raise ValueError(
            f"Verified claim {item_id} citation quote does not decode to expected article"
        )
    if decode_article_header_strict(str(art_ev["trecho_exato"])) != art_exp:
        raise ValueError(
            f"Verified claim {item_id} baseline article header does not match {art_exp}"
        )
    dec_rev = decode_repeal_clause_strict(str(rev_ev["trecho_exato"]))
    if dec_rev is None or dec_rev["artigo"] != art_exp:
        raise ValueError(
            f"Verified claim {item_id} article repeal quote does not match {art_exp}"
        )


def _render_verified_remissao_artigo_revogado(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    rem = payload["remissao"]
    base_lean = _base_data_lean(str(payload["base_data"]), item["id"])
    res_lean = _resultado_temporal_lean(str(payload["resultado_temporal"]), item["id"])
    lines.append(
        f"def {thm}_citacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['remissao_origem'])}"
    )
    lines.append(
        f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
    )
    lines.append(
        f"def {thm}_art_alvo : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['artigo_alvo_revogado'])}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"def {thm}_rev_art : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['revogacao_artigo_alvo'])}"
    )
    lines.append(
        f"def {thm}_cat_rev : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_revogadora')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.RemissaoArtigoRevogadoConfere "
        f"{thm}_citacao {thm}_cat_orig {thm}_art_alvo {thm}_cat_alvo {thm}_rev_art {thm}_cat_rev "
        f"{base_lean} {int(payload['data_corte'])} {int(rem['artigo'])} {int(rem['paragrafo'])} "
        f"{res_lean} := by decide +kernel"
    )


def _render_unverified_avaliar_remissao(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    rev = _lean_bool(bool(payload["revogada"]))
    ver = _lean_bool(bool(payload["verificavel"]))
    op = _lean_bool(bool(payload["anexos_opacos"]))
    atree = _atree(payload["artigos"])
    rem = payload["remissao"]
    esp = payload["esperado"]
    lines.append(f"def {thm}_alvo : BrLaw.Norma :=")
    lines.append(
        f"  {{ revogada := {rev}, artigos := {atree}, somenteOriginal := .leaf, "
        f"anexos := .leaf, verificavel := {ver}, anexosOpacos := {op} }}"
    )
    return (
        f"BrLaw.avaliar {thm}_alvo "
        f"⟨1, {rem['artigo']}, {rem['paragrafo']}, {rem['inciso']}⟩ = .{esp}"
    )


def _validate_remissao_dispositivo_duplicado(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    cit_ev = _require_role(by_papel, "remissao_origem", item_id)
    alvo_ev = _require_role(by_papel, "recorte_estrutural", item_id)
    _check_ev_kind(cit_ev, "texto_extraido", "", item_id)
    _check_ev_kind(alvo_ev, "texto_extraido", "", item_id)
    modo = str(payload.get("modo") or "")
    if modo not in ("interna_explicita", "interna_nomeada", "externa"):
        raise ValueError(f"Verified claim {item_id} has invalid modo {modo!r}")
    caminho = payload.get("caminho")
    if not isinstance(caminho, dict):
        raise ValueError(f"Verified claim {item_id} is missing caminho dict")
    art = int(caminho.get("artigo", 0))
    par = int(caminho.get("paragrafo", 0))
    inc = int(caminho.get("inciso", 0))
    ali = int(caminho.get("alinea", 0))
    pos1 = payload.get("pos1")
    pos2 = payload.get("pos2")
    if type(pos1) is not int or type(pos2) is not int or not (0 <= pos1 < pos2):
        raise ValueError(
            f"Verified claim {item_id} has invalid target positions ({pos1!r}, {pos2!r})"
        )
    dec_cit = decode_device_citation_strict(str(cit_ev["trecho_exato"]))
    if (
        dec_cit is None
        or dec_cit["artigo"] != art
        or dec_cit["paragrafo"] != par
        or dec_cit["inciso"] != inc
        or dec_cit["alinea"] != ali
    ):
        raise ValueError(
            f"Verified claim {item_id} citation quote does not decode to expected caminho"
        )
    if modo == "interna_explicita":
        if dec_cit["modo"] != "interna_explicita":
            raise ValueError(
                f"Verified claim {item_id} expected interna_explicita citation"
            )
        if (
            cit_ev.get("source_id") != alvo_ev.get("source_id")
            or str(cit_ev.get("urn") or "") != str(alvo_ev.get("urn") or "")
            or str(cit_ev.get("snapshot") or "") != str(alvo_ev.get("snapshot") or "")
            or str(cit_ev.get("sha256") or "") != str(alvo_ev.get("sha256") or "")
            or not str(cit_ev.get("sha256") or "")
        ):
            raise ValueError(
                f"Verified claim {item_id} internal citation/target identity mismatch"
            )
    else:
        if dec_cit["modo"] != "nomeada":
            raise ValueError(
                f"Verified claim {item_id} expected named citation for modo {modo!r}"
            )
        _require_catalog_group(by_papel, "cat_origem", item_id)
        _require_catalog_group(by_papel, "cat_alvo", item_id)
        if modo == "interna_nomeada":
            if (
                cit_ev.get("source_id") != alvo_ev.get("source_id")
                or str(cit_ev.get("urn") or "") != str(alvo_ev.get("urn") or "")
                or str(cit_ev.get("snapshot") or "")
                != str(alvo_ev.get("snapshot") or "")
                or str(cit_ev.get("sha256") or "") != str(alvo_ev.get("sha256") or "")
            ):
                raise ValueError(
                    f"Verified claim {item_id} interna_nomeada identity mismatch"
                )
        else:
            if cit_ev.get("source_id") == alvo_ev.get("source_id") or str(
                cit_ev.get("urn") or ""
            ) == str(alvo_ev.get("urn") or ""):
                raise ValueError(
                    f"Verified claim {item_id} externa requires distinct source and target"
                )
    if not verify_remissao_dispositivo_duplicado_alvo_strict(
        str(alvo_ev["trecho_exato"]),
        {"artigo": art, "paragrafo": par, "inciso": inc, "alinea": ali},
        pos1,
        pos2,
    ):
        raise ValueError(
            f"Verified claim {item_id} failed strict target duplicate witness verification"
        )


def _render_verified_remissao_dispositivo_duplicado(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    modo = str(payload["modo"])
    caminho = payload["caminho"]
    art = int(caminho["artigo"])
    par = int(caminho["paragrafo"])
    inc = int(caminho["inciso"])
    ali = int(caminho["alinea"])
    pos1 = int(payload["pos1"])
    pos2 = int(payload["pos2"])
    lines.append(
        f"def {thm}_citacao : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(by_papel['remissao_origem'])}"
    )
    if modo == "interna_explicita":
        ctx_expr = ".internaExplicita"
    else:
        lines.append(
            f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := "
            f"{_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
        )
        lines.append(
            f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := "
            f"{_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
        )
        ctor = "internaNomeada" if modo == "interna_nomeada" else "externa"
        ctx_expr = f"(.{ctor} {thm}_cat_orig {thm}_cat_alvo)"
    caminho_lit = (
        f"{{ artigo := {art}, paragrafo := {par}, inciso := {inc}, alinea := {ali} }}"
    )
    _emit_recorte_theorem(
        lines,
        thm,
        by_papel["recorte_estrutural"],
        f"BrLaw.Evidencia.RemissaoDispositivoDuplicadoConfere "
        f"{thm}_citacao {thm}_evidencia {ctx_expr} {caminho_lit} {pos1} {pos2}",
        "remissaoDispositivoDuplicadoConfere_of_partes",
        extra_proof_args="(by decide +kernel) ",
    )


_HIERARQUIA_NIVEIS: dict[str, int] = {
    "leiOrdinaria": 1,
    "leiComplementar": 2,
    "leiOrganica": 3,
}

_HIERARQUIA_OP_ROLE: dict[str, str] = {
    "revoga": "clausula_revogacao",
    "altera": "clausula_alteracao",
}


def _validate_hierarquia_normativa(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    operacao = str(payload.get("operacao") or "")
    role = _HIERARQUIA_OP_ROLE.get(operacao)
    if role is None:
        raise ValueError(f"Verified claim {item_id} has invalid operacao: {operacao!r}")
    cl_ev = _require_role(by_papel, role, item_id)
    _check_ev_kind(cl_ev, "texto_extraido", "", item_id)
    _validate_text_source_locator(cl_ev, item, item_id, role)
    _require_catalog_group(by_papel, "cat_origem", item_id)
    _require_catalog_group(by_papel, "cat_alvo", item_id)
    if by_papel["cat_origem_urn"].get("urn") == by_papel["cat_alvo_urn"].get(
        "urn"
    ) or by_papel["cat_origem_source_id"].get("source_id") == by_papel[
        "cat_alvo_source_id"
    ].get("source_id"):
        raise ValueError(
            f"Verified claim {item_id} source and target catalog records must be distinct"
        )
    origem = str(payload.get("origem") or "")
    alvo = str(payload.get("alvo") or "")
    if origem not in _HIERARQUIA_NIVEIS or alvo not in _HIERARQUIA_NIVEIS:
        raise ValueError(
            f"Verified claim {item_id} has invalid hierarchy types: {origem!r} -> {alvo!r}"
        )
    if _HIERARQUIA_NIVEIS[origem] >= _HIERARQUIA_NIVEIS[alvo]:
        raise ValueError(
            f"Verified claim {item_id} does not cross hierarchy levels ({origem} -> {alvo})"
        )
    art_exp = int(payload.get("artigo", item.get("artigo", 0)))
    par_exp = int(payload.get("paragrafo", item.get("paragrafo", 0)))
    dec = decode_hierarchy_clause_strict(str(cl_ev["trecho_exato"]))
    if (
        dec is None
        or dec["operacao"] != operacao
        or dec["artigo"] != art_exp
        or dec["paragrafo"] != par_exp
    ):
        raise ValueError(
            f"Verified claim {item_id} hierarchy clause does not decode to expected target"
        )


def _render_verified_hierarquia_normativa(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    operacao = str(payload["operacao"])
    role = _HIERARQUIA_OP_ROLE[operacao]
    art_val = int(payload.get("artigo", item.get("artigo", 0)))
    par_val = int(payload.get("paragrafo", item.get("paragrafo", 0)))
    lines.append(
        f"def {thm}_clausula : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel[role])}"
    )
    lines.append(
        f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.HierarquiaNormativaConfere "
        f"{thm}_clausula {thm}_cat_orig {thm}_cat_alvo "
        f".{operacao} {art_val} {par_val} .{payload['origem']} .{payload['alvo']} := by decide +kernel"
    )


def _render_unverified_hierarquia_normativa(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"BrLaw.Regras.podeAlterar .{payload['origem']} .{payload['alvo']} = false"


def _validate_colisao_text_span(
    ev: dict,
    cat_urn: str,
    cat_sid: int,
    item_id: str,
    role: str,
) -> None:
    _check_ev_kind(ev, "texto_extraido", "", item_id)
    quote = str(ev.get("trecho_exato") or "")
    digest = str(ev.get("sha256") or "")
    urn = str(ev.get("urn") or "")
    snapshot = str(ev.get("snapshot") or "")
    sid = ev.get("source_id")
    inicio = ev.get("inicio")
    fim = ev.get("fim")
    if not quote or not urn or not snapshot:
        raise ValueError(
            f"Verified claim {item_id} has incomplete {role} source evidence"
        )
    if len(digest) != 64 or any(c not in "0123456789abcdef" for c in digest):
        raise ValueError(
            f"Verified claim {item_id} has invalid {role} sha256: {digest!r}"
        )
    if type(sid) is not int or sid <= 0 or sid != cat_sid:
        raise ValueError(
            f"Verified claim {item_id} {role} source_id {sid!r} does not match catalog {cat_sid}"
        )
    if urn != cat_urn:
        raise ValueError(
            f"Verified claim {item_id} {role} urn {urn!r} does not match catalog {cat_urn!r}"
        )
    if snapshot != f"txt/{sid}.txt":
        raise ValueError(
            f"Verified claim {item_id} {role} snapshot {snapshot!r} does not match txt/{sid}.txt"
        )
    if (
        type(inicio) is not int
        or type(fim) is not int
        or inicio < 0
        or fim <= inicio
        or len(quote) != fim - inicio
    ):
        raise ValueError(
            f"Verified claim {item_id} {role} has invalid span [{inicio}, {fim}]"
        )


def _catalog_field_str_value(
    by_papel: dict[str, dict], prefix: str, field_name: str
) -> str | None:
    ev = by_papel.get(f"{prefix}_{field_name}")
    if ev is None:
        return None
    raw = str(ev.get("trecho_exato") or "")
    try:
        parsed = json.loads("{" + raw + "}")
    except json.JSONDecodeError:
        return None
    val = parsed.get(field_name)
    return str(val) if isinstance(val, str) else None


def _validate_colisao_normativa_simultanea(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    modo = str(payload.get("modo") or "")
    a = payload.get("a")
    b = payload.get("b")
    if not isinstance(a, dict) or not isinstance(b, dict):
        raise ValueError(f"Verified claim {item_id} is missing collision operands")
    disp = str(a.get("dispositivo") or "")
    if not disp or disp != str(b.get("dispositivo") or ""):
        raise ValueError(
            f"Verified claim {item_id} must target the exact same dispositivo on both sides"
        )

    cat_fields = (
        "source_id",
        "urn",
        "tipo_sigla",
        "numero",
        "ano",
        "data",
        "data_publicacao",
        "materia_id",
    )

    if modo == "mesmo_ato":
        allowed = {
            "acao_altera",
            "acao_revoga",
            *(f"{p}_{f}" for p in ("cat_origem", "cat_alvo") for f in cat_fields),
        }
        extra = set(by_papel) - allowed
        if extra:
            raise ValueError(
                f"Verified claim {item_id} has unexpected evidence roles: {sorted(extra)}"
            )
        _require_catalog_group(by_papel, "cat_origem", item_id)
        _require_catalog_group(by_papel, "cat_alvo", item_id)
        orig_urn = str(by_papel["cat_origem_urn"].get("urn") or "")
        orig_sid = int(by_papel["cat_origem_source_id"].get("source_id") or 0)
        alvo_urn = str(by_papel["cat_alvo_urn"].get("urn") or "")
        alvo_sid = int(by_papel["cat_alvo_source_id"].get("source_id") or 0)
        if orig_urn == alvo_urn or orig_sid == alvo_sid:
            raise ValueError(
                f"Verified claim {item_id} origin and target catalog records must be distinct"
            )
        ev_alt = _require_role(by_papel, "acao_altera", item_id)
        ev_rev = _require_role(by_papel, "acao_revoga", item_id)
        _validate_colisao_text_span(ev_alt, orig_urn, orig_sid, item_id, "acao_altera")
        _validate_colisao_text_span(ev_rev, orig_urn, orig_sid, item_id, "acao_revoga")
        if ev_alt["sha256"] != ev_rev["sha256"]:
            raise ValueError(
                f"Verified claim {item_id} acao_altera and acao_revoga must share text sha256"
            )
        if not (
            int(ev_alt["fim"]) <= int(ev_rev["inicio"])
            or int(ev_rev["fim"]) <= int(ev_alt["inicio"])
        ):
            raise ValueError(
                f"Verified claim {item_id} acao_altera and acao_revoga spans overlap"
            )
        dec_alt = decode_collision_action_clause_strict(str(ev_alt["trecho_exato"]))
        dec_rev = decode_collision_action_clause_strict(str(ev_rev["trecho_exato"]))
        if (
            dec_alt is None
            or dec_rev is None
            or dec_alt["operacao"] != "altera"
            or dec_rev["operacao"] != "revoga"
            or dec_alt["dispositivo"] != disp
            or dec_rev["dispositivo"] != disp
        ):
            raise ValueError(
                f"Verified claim {item_id} action clauses do not decode to expected same-act contradiction"
            )
        return

    if modo != "mesma_data":
        raise ValueError(
            f"Verified claim {item_id} has unsupported collision modo: {modo!r}"
        )

    allowed = {
        "acao_norma_a",
        "clausula_vigencia_a",
        "acao_norma_b",
        "clausula_vigencia_b",
        *(
            f"{p}_{f}"
            for p in ("cat_norma_a", "cat_norma_b", "cat_alvo")
            for f in cat_fields
        ),
    }
    extra = set(by_papel) - allowed
    if extra:
        raise ValueError(
            f"Verified claim {item_id} has unexpected evidence roles: {sorted(extra)}"
        )
    _require_catalog_group(by_papel, "cat_norma_a", item_id)
    _require_catalog_group(by_papel, "cat_norma_b", item_id)
    _require_catalog_group(by_papel, "cat_alvo", item_id)
    a_urn = str(by_papel["cat_norma_a_urn"].get("urn") or "")
    a_sid = int(by_papel["cat_norma_a_source_id"].get("source_id") or 0)
    b_urn = str(by_papel["cat_norma_b_urn"].get("urn") or "")
    b_sid = int(by_papel["cat_norma_b_source_id"].get("source_id") or 0)
    t_urn = str(by_papel["cat_alvo_urn"].get("urn") or "")
    t_sid = int(by_papel["cat_alvo_source_id"].get("source_id") or 0)
    if len({a_urn, b_urn, t_urn}) < 3 or len({a_sid, b_sid, t_sid}) < 3:
        raise ValueError(
            f"Verified claim {item_id} norma A, norma B, and alvo must be pairwise distinct"
        )
    ev_acao_a = _require_role(by_papel, "acao_norma_a", item_id)
    ev_vig_a = _require_role(by_papel, "clausula_vigencia_a", item_id)
    ev_acao_b = _require_role(by_papel, "acao_norma_b", item_id)
    ev_vig_b = _require_role(by_papel, "clausula_vigencia_b", item_id)
    _validate_colisao_text_span(ev_acao_a, a_urn, a_sid, item_id, "acao_norma_a")
    _validate_colisao_text_span(ev_vig_a, a_urn, a_sid, item_id, "clausula_vigencia_a")
    _validate_colisao_text_span(ev_acao_b, b_urn, b_sid, item_id, "acao_norma_b")
    _validate_colisao_text_span(ev_vig_b, b_urn, b_sid, item_id, "clausula_vigencia_b")
    if (
        ev_acao_a["sha256"] != ev_vig_a["sha256"]
        or ev_acao_b["sha256"] != ev_vig_b["sha256"]
    ):
        raise ValueError(
            f"Verified claim {item_id} action and commencement clauses must share text sha256 per norm"
        )
    if not (
        (
            int(ev_acao_a["fim"]) <= int(ev_vig_a["inicio"])
            or int(ev_vig_a["fim"]) <= int(ev_acao_a["inicio"])
        )
        and (
            int(ev_acao_b["fim"]) <= int(ev_vig_b["inicio"])
            or int(ev_vig_b["fim"]) <= int(ev_acao_b["inicio"])
        )
    ):
        raise ValueError(
            f"Verified claim {item_id} action and commencement spans overlap"
        )
    op_a = str(a.get("op") or "")
    op_b = str(b.get("op") or "")
    if (
        op_a not in ("altera", "revoga")
        or op_b not in ("altera", "revoga")
        or (op_a != "altera" and op_b != "altera")
    ):
        raise ValueError(
            f"Verified claim {item_id} has invalid collision operations: {op_a!r}, {op_b!r}"
        )
    d_vig = int(a.get("data_vigencia") or 0)
    if d_vig <= 0 or d_vig != int(b.get("data_vigencia") or 0):
        raise ValueError(
            f"Verified claim {item_id} must share positive data_vigencia across A and B"
        )
    dec_a = decode_collision_action_clause_strict(str(ev_acao_a["trecho_exato"]))
    dec_b = decode_collision_action_clause_strict(str(ev_acao_b["trecho_exato"]))
    vig_a = decode_collision_vigencia_clause_strict(str(ev_vig_a["trecho_exato"]))
    vig_b = decode_collision_vigencia_clause_strict(str(ev_vig_b["trecho_exato"]))
    if (
        dec_a is None
        or dec_b is None
        or dec_a["operacao"] != op_a
        or dec_b["operacao"] != op_b
        or dec_a["dispositivo"] != disp
        or dec_b["dispositivo"] != disp
        or vig_a is None
        or vig_b is None
    ):
        raise ValueError(
            f"Verified claim {item_id} collision clauses do not decode to expected target/commencement"
        )
    pub_a = _catalog_field_str_value(by_papel, "cat_norma_a", "data_publicacao")
    pub_b = _catalog_field_str_value(by_papel, "cat_norma_b", "data_publicacao")
    eff_a = resolve_collision_effective_date_strict(vig_a, pub_a)
    eff_b = resolve_collision_effective_date_strict(vig_b, pub_b)
    if eff_a != d_vig or eff_b != d_vig:
        raise ValueError(
            f"Verified claim {item_id} resolved effective dates ({eff_a}, {eff_b}) != {d_vig}"
        )


def _render_verified_colisao_normativa_simultanea(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    modo = str(payload["modo"])
    a = payload["a"]
    b = payload["b"]
    disp = _escape_lean_str(str(a["dispositivo"]))
    if modo == "mesmo_ato":
        lines.append(
            f"def {thm}_altera : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['acao_altera'])}"
        )
        lines.append(
            f"def {thm}_revoga : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['acao_revoga'])}"
        )
        lines.append(
            f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
        )
        lines.append(
            f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
        )
        lines.append(
            f"theorem {thm} : BrLaw.Evidencia.AutocontradicaoMesmoAtoConfere "
            f'{thm}_altera {thm}_revoga {thm}_cat_orig {thm}_cat_alvo "{disp}" := by decide +kernel'
        )
        return

    lines.append(
        f"def {thm}_acao_a : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['acao_norma_a'])}"
    )
    lines.append(
        f"def {thm}_vig_a : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['clausula_vigencia_a'])}"
    )
    lines.append(
        f"def {thm}_cat_a : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_norma_a')}"
    )
    lines.append(
        f"def {thm}_acao_b : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['acao_norma_b'])}"
    )
    lines.append(
        f"def {thm}_vig_b : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['clausula_vigencia_b'])}"
    )
    lines.append(
        f"def {thm}_cat_b : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_norma_b')}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.ColisaoMesmaDataConfere "
        f"{thm}_acao_a {thm}_vig_a {thm}_cat_a "
        f"{thm}_acao_b {thm}_vig_b {thm}_cat_b "
        f'{thm}_cat_alvo .{a["op"]} .{b["op"]} "{disp}" {int(a["data_vigencia"])} := by decide +kernel'
    )


def _render_unverified_colisao_normativa_simultanea(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    a = payload["a"]
    b = payload["b"]
    a_rev = _lean_bool(bool(a["revoga_outra"]))
    b_rev = _lean_bool(bool(b["revoga_outra"]))
    a_disp = _escape_lean_str(str(a["dispositivo"]))
    b_disp = _escape_lean_str(str(b["dispositivo"]))
    a_lit = (
        f"⟨{int(a['norma_id'])}, {int(a['data_vigencia'])}, {int(a['alvo_id'])}, "
        f'"{a_disp}", .{a["op"]}, {a_rev}⟩'
    )
    b_lit = (
        f"⟨{int(b['norma_id'])}, {int(b['data_vigencia'])}, {int(b['alvo_id'])}, "
        f'"{b_disp}", .{b["op"]}, {b_rev}⟩'
    )
    pred = (
        "BrLaw.Regras.autocontradicaoMesmoAto"
        if payload.get("modo") == "mesmo_ato"
        else "BrLaw.Regras.colisaoMesmaData"
    )
    return f"{pred} {a_lit} {b_lit} = true"


def _is_strict_int(val: object) -> bool:
    return type(val) is int


def _decode_catalog_iso_date(raw: str | None) -> int | None:
    if not raw or len(raw) != 10 or raw[4] != "-" or raw[7] != "-":
        return None
    ys, ms, ds = raw[:4], raw[5:7], raw[8:10]
    if not (
        ys.isascii()
        and ys.isdigit()
        and ms.isascii()
        and ms.isdigit()
        and ds.isascii()
        and ds.isdigit()
    ):
        return None
    y, m, d = int(ys), int(ms), int(ds)
    if not (1800 <= y <= 2999 and is_valid_ymd(y, m, d)):
        return None
    return y * 10000 + m * 100 + d


def _validate_catalog_record_strict(
    by_papel: dict[str, dict], prefix: str, item_id: str
) -> dict[str, object]:
    _require_catalog_group(by_papel, prefix, item_id)
    base = by_papel[f"{prefix}_source_id"]
    sid = base.get("source_id")
    urn = base.get("urn")
    snap = base.get("snapshot")
    sha = base.get("sha256")
    if (
        not _is_strict_int(sid)
        or sid <= 0
        or not isinstance(urn, str)
        or not urn
        or not isinstance(snap, str)
        or snap != f"catalog.json?source_id={sid}"
        or not isinstance(sha, str)
        or not sha
    ):
        raise ValueError(
            f"Verified claim {item_id} has invalid {prefix} base catalog identity"
        )

    fields_to_check = [
        "source_id",
        "urn",
        "tipo_sigla",
        "numero",
        "ano",
        "data",
    ]
    for opt in ("data_publicacao", "materia_id"):
        if f"{prefix}_{opt}" in by_papel:
            fields_to_check.append(opt)

    parsed_vals: dict[str, object] = {}
    for field_name in fields_to_check:
        ev = by_papel[f"{prefix}_{field_name}"]
        if (
            ev.get("tipo_fonte") != "catalogo_sapl"
            or ev.get("source_id") != sid
            or not _is_strict_int(ev.get("source_id"))
            or ev.get("urn") != urn
            or ev.get("snapshot") != snap
            or ev.get("sha256") != sha
            or ev.get("ponteiro_json") != f"/{field_name}"
        ):
            raise ValueError(
                f"Verified claim {item_id} has inconsistent catalog metadata on {prefix}_{field_name}"
            )
        raw = str(ev.get("trecho_exato") or "")
        try:
            pairs = json.loads("{" + raw + "}", object_pairs_hook=list)
        except json.JSONDecodeError as exc:
            raise ValueError(
                f"Verified claim {item_id} has invalid JSON field on {prefix}_{field_name}"
            ) from exc
        if not isinstance(pairs, list) or len(pairs) != 1 or pairs[0][0] != field_name:
            raise ValueError(
                f"Verified claim {item_id} has mismatched JSON key on {prefix}_{field_name}"
            )
        parsed_vals[field_name] = pairs[0][1]

    if parsed_vals["source_id"] != sid or not _is_strict_int(parsed_vals["source_id"]):
        raise ValueError(f"Verified claim {item_id} {prefix}_source_id value mismatch")
    if parsed_vals["urn"] != urn:
        raise ValueError(f"Verified claim {item_id} {prefix}_urn value mismatch")
    tipo = parsed_vals["tipo_sigla"]
    if tipo not in SUPPORTED_TIPO_SIGLA:
        raise ValueError(
            f"Verified claim {item_id} {prefix}_tipo_sigla invalid: {tipo!r}"
        )
    num_raw = parsed_vals["numero"]
    num_val = _parse_positive_norm_num(num_raw) if isinstance(num_raw, str) else None
    if num_val is None:
        raise ValueError(
            f"Verified claim {item_id} {prefix}_numero invalid: {num_raw!r}"
        )
    ano = parsed_vals["ano"]
    if not _is_strict_int(ano) or ano <= 0:
        raise ValueError(f"Verified claim {item_id} {prefix}_ano invalid: {ano!r}")
    data_raw = parsed_vals["data"]
    data_int = _decode_catalog_iso_date(data_raw) if isinstance(data_raw, str) else None
    if data_int is None:
        raise ValueError(
            f"Verified claim {item_id} {prefix}_data ISO date invalid: {data_raw!r}"
        )
    if "data_publicacao" in parsed_vals and parsed_vals["data_publicacao"] is not None:
        pub_raw = parsed_vals["data_publicacao"]
        if not isinstance(pub_raw, str) or _decode_catalog_iso_date(pub_raw) is None:
            raise ValueError(
                f"Verified claim {item_id} {prefix}_data_publicacao invalid: {pub_raw!r}"
            )
    if "materia_id" in parsed_vals and parsed_vals["materia_id"] is not None:
        mat_val = parsed_vals["materia_id"]
        if not _is_strict_int(mat_val) or mat_val <= 0:
            raise ValueError(
                f"Verified claim {item_id} {prefix}_materia_id invalid: {mat_val!r}"
            )
    return {
        "source_id": sid,
        "urn": urn,
        "tipo_sigla": tipo,
        "numero": num_val,
        "ano": ano,
        "data_int": data_int,
    }


def _validate_remissao_artigo_inexistente(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    cat_fields = (
        "source_id",
        "urn",
        "tipo_sigla",
        "numero",
        "ano",
        "data",
        "data_publicacao",
        "materia_id",
    )
    allowed = {
        "remissao_origem",
        "texto_completo_alvo",
        *(f"{p}_{f}" for p in ("cat_origem", "cat_alvo") for f in cat_fields),
    }
    extra = set(by_papel) - allowed
    if extra:
        raise ValueError(
            f"Verified claim {item_id} has unexpected evidence roles: {sorted(extra)}"
        )
    cit_ev = _require_role(by_papel, "remissao_origem", item_id)
    alvo_ev = _require_role(by_papel, "texto_completo_alvo", item_id)
    orig_cat = _validate_catalog_record_strict(by_papel, "cat_origem", item_id)
    alvo_cat = _validate_catalog_record_strict(by_papel, "cat_alvo", item_id)

    orig_urn = str(orig_cat["urn"])
    orig_sid = int(orig_cat["source_id"])
    alvo_urn = str(alvo_cat["urn"])
    alvo_sid = int(alvo_cat["source_id"])
    if orig_urn == alvo_urn or orig_sid == alvo_sid:
        raise ValueError(
            f"Verified claim {item_id} origin and target catalog records must be distinct"
        )

    _validate_colisao_text_span(cit_ev, orig_urn, orig_sid, item_id, "remissao_origem")
    _validate_colisao_text_span(
        alvo_ev, alvo_urn, alvo_sid, item_id, "texto_completo_alvo"
    )
    if (
        not _is_strict_int(alvo_ev.get("inicio"))
        or alvo_ev["inicio"] != 0
        or not _is_strict_int(alvo_ev.get("linha_inicio"))
        or alvo_ev["linha_inicio"] != 1
    ):
        raise ValueError(
            f"Verified claim {item_id} texto_completo_alvo must start at offset 0, line 1"
        )
    alvo_quote = str(alvo_ev["trecho_exato"])
    if hashlib.sha256(alvo_quote.encode("utf-8")).hexdigest() != str(alvo_ev["sha256"]):
        raise ValueError(
            f"Verified claim {item_id} texto_completo_alvo sha256 does not match full text"
        )

    rem = payload.get("remissao")
    if not isinstance(rem, dict):
        raise ValueError(f"Verified claim {item_id} is missing payload.remissao")
    art_exp = rem.get("artigo")
    par_exp = rem.get("paragrafo")
    inc_exp = rem.get("inciso")
    if (
        not _is_strict_int(art_exp)
        or art_exp <= 0
        or not _is_strict_int(par_exp)
        or par_exp < 0
        or not _is_strict_int(inc_exp)
        or inc_exp != 0
    ):
        raise ValueError(
            f"Verified claim {item_id} must cite a positive int article with int inciso 0"
        )
    if (
        payload.get("revogada") is not False
        or payload.get("verificavel") is not True
        or payload.get("anexos_opacos") is not False
        or payload.get("esperado") != "artigoInexistente"
    ):
        raise ValueError(
            f"Verified claim {item_id} payload flags disagree with verified absence claim"
        )
    if (
        str(item.get("urn_origem") or "") != orig_urn
        or str(item.get("urn_alvo") or "") != alvo_urn
        or not _is_strict_int(item.get("artigo"))
        or item["artigo"] != art_exp
        or not _is_strict_int(item.get("paragrafo"))
        or item["paragrafo"] != par_exp
    ):
        raise ValueError(
            f"Verified claim {item_id} metadata disagrees with payload/evidence"
        )

    dec_cit = decode_citation_strict(str(cit_ev["trecho_exato"]))
    if (
        dec_cit is None
        or dec_cit["artigo"] != art_exp
        or dec_cit["paragrafo"] != par_exp
    ):
        raise ValueError(
            f"Verified claim {item_id} citation quote does not decode to expected target"
        )
    if (
        dec_cit["tipo"] != alvo_cat["tipo_sigla"]
        or dec_cit["numero"] != alvo_cat["numero"]
        or dec_cit["ano"] != alvo_cat["ano"]
        or (
            dec_cit["data_escrita"] is not None
            and dec_cit["data_escrita"] != alvo_cat["data_int"]
        )
    ):
        raise ValueError(
            f"Verified claim {item_id} citation target does not match cat_alvo"
        )
    if not verify_remissao_artigo_inexistente_alvo_strict(
        alvo_quote, art_exp, int(alvo_ev["linha_fim"])
    ):
        raise ValueError(
            f"Verified claim {item_id} target full text failed strict completeness/absence verification"
        )


def _render_verified_remissao_artigo_inexistente(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    rem = payload["remissao"]
    art_val = int(rem["artigo"])
    par_val = int(rem["paragrafo"])
    lines.append(
        f"def {thm}_citacao : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(by_papel['remissao_origem'])}"
    )
    lines.append(
        f"def {thm}_cat_orig : BrLaw.Evidencia.EvidenciaCatalogo := "
        f"{_evidencia_catalogo_lit(by_papel, 'cat_origem')}"
    )
    lines.append(
        f"def {thm}_cat_alvo : BrLaw.Evidencia.EvidenciaCatalogo := "
        f"{_evidencia_catalogo_lit(by_papel, 'cat_alvo')}"
    )
    _emit_norma_alvo_theorem(
        lines,
        thm,
        by_papel["texto_completo_alvo"],
        f"BrLaw.Evidencia.RemissaoArtigoInexistenteConfere "
        f"{thm}_citacao {thm}_cat_orig {thm}_cat_alvo {thm}_alvo {art_val} {par_val}",
        "remissaoArtigoInexistenteConfere_of_partes",
        extra_proof_args="(by decide +kernel) ",
    )


HANDLERS: dict[str, CategoryHandler] = {
    "remissao_norma_revogada": CategoryHandler(
        validate_verified=_validate_remissao_norma_revogada,
        render_verified=_render_verified_remissao_norma_revogada,
        render_unverified=_render_unverified_avaliar_remissao,
    ),
    "remissao_futura": CategoryHandler(
        validate_verified=_validate_remissao_futura,
        render_verified=_render_verified_remissao_futura,
        render_unverified=_render_unverified_remissao_futura,
    ),
    "revogacao_duplicada": CategoryHandler(
        validate_verified=_validate_revogacao_duplicada,
        render_verified=_render_verified_revogacao_duplicada,
        render_unverified=_render_unverified_revogacao_duplicada,
    ),
    "remissao_artigo_revogado": CategoryHandler(
        validate_verified=_validate_remissao_artigo_revogado,
        render_verified=_render_verified_remissao_artigo_revogado,
        render_unverified=_render_unverified_avaliar_remissao,
    ),
    "remissao_artigo_inexistente": CategoryHandler(
        validate_verified=_validate_remissao_artigo_inexistente,
        render_verified=_render_verified_remissao_artigo_inexistente,
        render_unverified=_render_unverified_avaliar_remissao,
    ),
    "remissao_dispositivo_duplicado": CategoryHandler(
        validate_verified=_validate_remissao_dispositivo_duplicado,
        render_verified=_render_verified_remissao_dispositivo_duplicado,
    ),
    "hierarquia_normativa": CategoryHandler(
        validate_verified=_validate_hierarquia_normativa,
        render_verified=_render_verified_hierarquia_normativa,
        render_unverified=_render_unverified_hierarquia_normativa,
    ),
    "colisao_normativa_simultanea": CategoryHandler(
        validate_verified=_validate_colisao_normativa_simultanea,
        render_verified=_render_verified_colisao_normativa_simultanea,
        render_unverified=_render_unverified_colisao_normativa_simultanea,
    ),
}
