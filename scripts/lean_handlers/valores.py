"""Lean category handlers for the Valores family (BrLaw.Evidencia.Valores / BrLaw.Regras.Valores)."""

from __future__ import annotations

import hashlib
import json

from scripts.analyze import (
    AuthAusenciaResumo,
    CursorAusencia,
    decode_catalog_date_field_strict,
    decode_credito_ausencia_strict,
    decode_credito_positivo_strict,
    decode_deadline_strict,
    decode_fine_incompat_clause_strict,
    decode_fixed_vigencia_clause_strict,
    decode_repeated_word_pair_strict,
    decode_signature_date_strict,
    decode_written_date_strict,
    is_supported_credit_block_strict,
    is_supported_fine_range_strict,
    is_supported_numeral_quote_strict,
    trace_credito_ausencia_partes_strict,
)
from scripts.lean_handlers.common import (
    _MOEDA_LEAN,
    _TIPO_SIGLA_LEAN,
    _UNIDADE_MULTA_LEAN,
    _VALID_UNIDADES_NUMERAL,
    CategoryHandler,
    _check_ev_kind,
    _check_same_source,
    _chunk_lean_text,
    _escape_lean_str,
    _evidencia_catalogo_lit,
    _find_unique_ev,
    _fonte_trecho_lit,
    _index_verified_evidences,
    _lean_bool,
    _lean_char_list_lit,
    _require_catalog_group,
    _require_role,
    _validate_text_source_locator,
)

_SUJEITO_MULTA_LEAN = {
    "pessoa_fisica_ou_juridica": ".pessoaFisicaOuJuridica",
    "pessoa_fisica": ".pessoaFisica",
    "pessoa_juridica": ".pessoaJuridica",
    "responsavel_tecnico": ".responsavelTecnico",
    "prestador_servicos": ".prestadorServicos",
    "estabelecimento": ".estabelecimento",
    "proprietario": ".proprietario",
    "contribuinte": ".contribuinte",
    "infrator": ".infrator",
    "empregador": ".empregador",
    "fornecedor": ".fornecedor",
    "comerciante": ".comerciante",
    "concessionaria": ".concessionaria",
    "permissionaria": ".permissionaria",
    "condutor": ".condutor",
    "transportador": ".transportador",
    "construtor": ".construtor",
    "loteador": ".loteador",
    "organizador": ".organizador",
    "responsavel": ".responsavel",
}

_QUALIFICADOR_MULTA_LEAN = {
    "diaria": ".diaria",
    "diurno": ".diurno",
    "grande_porte": ".grandePorte",
    "grave": ".grave",
    "gravissima": ".gravissima",
    "leve": ".leve",
    "media": ".media",
    "mensal": ".mensal",
    "microempresa": ".microempresa",
    "noturno": ".noturno",
    "pequeno_porte": ".pequenoPorte",
    "por_animal": ".porAnimal",
    "por_arvore": ".porArvore",
    "por_evento": ".porEvento",
    "por_exemplar": ".porExemplar",
    "por_item": ".porItem",
    "por_m2": ".porM2",
    "por_unidade": ".porUnidade",
    "por_veiculo": ".porVeiculo",
    "primaria": ".primaria",
    "reincidencia": ".reincidencia",
    "zona_rural": ".zonaRural",
    "zona_urbana": ".zonaUrbana",
}


def _validate_data_impossivel(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != 1:
        raise ValueError(
            f"Verified claim {item_id} expected 1 evidence, got {len(evidencias)}"
        )
    ev0 = _find_unique_ev(evidencias, "data_citada", item_id)
    _check_ev_kind(ev0, "texto_extraido", "", item_id)
    quote = str(ev0.get("trecho_exato") or "")
    expected = (int(payload["dia"]), int(payload["mes"]), int(payload["ano"]))
    decoded = decode_written_date_strict(quote)
    if decoded != expected:
        raise ValueError(
            f"Verified claim {item_id} source quote {quote!r} decodes to {decoded}, expected {expected}"
        )


def _render_verified_data_impossivel(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_lit = _fonte_trecho_lit(evidencias[0])
    lines.append(f"def {thm}_evidencia : BrLaw.Evidencia.FonteTrecho := {ev_lit}")
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.DataExtraidaConfere {thm}_evidencia "
        f"{payload['dia']} {payload['mes']} {payload['ano']} := by decide +kernel"
    )


def _render_unverified_data_impossivel(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"BrLaw.Texto.dataValida {payload['dia']} {payload['mes']} {payload['ano']} = false"


def _validate_publicacao_anterior_sancao(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != 2:
        raise ValueError(
            f"Verified claim {item_id} expected 2 evidences, got {len(evidencias)}"
        )
    ev_sancao = _find_unique_ev(evidencias, "metadado_sancao", item_id)
    ev_pub = _find_unique_ev(evidencias, "metadado_publicacao", item_id)
    _check_ev_kind(ev_sancao, "catalogo_sapl", "/data", item_id)
    _check_ev_kind(ev_pub, "catalogo_sapl", "/data_publicacao", item_id)
    _check_same_source(ev_sancao, ev_pub, True, item_id)
    d_sancao = decode_catalog_date_field_strict("data", str(ev_sancao["trecho_exato"]))
    d_pub = decode_catalog_date_field_strict(
        "data_publicacao", str(ev_pub["trecho_exato"])
    )
    if d_sancao != int(payload["data_sancao"]) or d_pub != int(
        payload["data_publicacao"]
    ):
        raise ValueError(
            f"Verified claim {item_id} catalog dates ({d_sancao}, {d_pub}) do not match payload"
        )


def _render_verified_publicacao_anterior_sancao(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_sancao = by_papel["metadado_sancao"]
    ev_pub = by_papel["metadado_publicacao"]
    lines.append(
        f"def {thm}_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_sancao)}"
    )
    lines.append(
        f"def {thm}_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_pub)}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere "
        f"{thm}_evidencia_sancao {thm}_evidencia_publicacao "
        f"{payload['data_sancao']} {payload['data_publicacao']} := by decide +kernel"
    )


def _render_unverified_publicacao_anterior_sancao(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return (
        f"BrLaw.Regras.publicacaoAnteriorSancao "
        f"{payload['data_sancao']} {payload['data_publicacao']} = true"
    )


def _validate_vigencia_anterior_sancao(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != 3:
        raise ValueError(
            f"Verified claim {item_id} expected 3 evidences, got {len(evidencias)}"
        )
    ev_vig = _find_unique_ev(evidencias, "clausula_vigencia", item_id)
    ev_ass = _find_unique_ev(evidencias, "data_assinatura_texto", item_id)
    ev_san = _find_unique_ev(evidencias, "data_sancao_catalogo", item_id)
    _check_ev_kind(ev_vig, "texto_extraido", "", item_id)
    _check_ev_kind(ev_ass, "texto_extraido", "", item_id)
    _check_ev_kind(ev_san, "catalogo_sapl", "/data", item_id)
    _check_same_source(ev_vig, ev_ass, True, item_id)
    _check_same_source(ev_vig, ev_san, False, item_id)
    decoded_vig = decode_fixed_vigencia_clause_strict(str(ev_vig["trecho_exato"]))
    d_ass = decode_signature_date_strict(str(ev_ass["trecho_exato"]))
    d_san = decode_catalog_date_field_strict("data", str(ev_san["trecho_exato"]))
    expected_vig = payload.get("data_vigencia")
    expected_san = payload.get("data_sancao_catalogo")
    expected_ass = payload.get("data_assinatura_texto")
    expected_retro = payload.get("declara_retroatividade")
    if (
        type(expected_vig) is not int
        or type(expected_san) is not int
        or type(expected_ass) is not int
        or type(expected_retro) is not bool
        or decoded_vig != (expected_vig, expected_retro)
        or d_ass != expected_ass
        or d_san != expected_san
    ):
        raise ValueError(
            f"Verified claim {item_id} vigência/assinatura/sanção ({decoded_vig}, {d_ass}, {d_san}) do not match payload"
        )
    if expected_retro or not (
        expected_vig < expected_san and expected_vig < expected_ass
    ):
        raise ValueError(
            f"Verified claim {item_id} does not satisfy vigenciaAnteriorSancao"
        )


def _render_verified_vigencia_anterior_sancao(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_vig = by_papel["clausula_vigencia"]
    ev_ass = by_papel["data_assinatura_texto"]
    ev_san = by_papel["data_sancao_catalogo"]
    retro = _lean_bool(bool(payload["declara_retroatividade"]))
    lines.append(
        f"def {thm}_evidencia_vigencia : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_vig)}"
    )
    lines.append(
        f"def {thm}_evidencia_assinatura : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_ass)}"
    )
    lines.append(
        f"def {thm}_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_san)}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere "
        f"{thm}_evidencia_vigencia {thm}_evidencia_assinatura {thm}_evidencia_sancao "
        f"⟨{payload['data_vigencia']}, {payload['data_sancao_catalogo']}, "
        f"{payload['data_assinatura_texto']}, {retro}⟩ := by decide +kernel"
    )


def _render_unverified_vigencia_anterior_sancao(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    retro = _lean_bool(bool(payload["declara_retroatividade"]))
    return (
        f"BrLaw.Regras.vigenciaAnteriorSancao "
        f"⟨{payload['data_vigencia']}, {payload['data_sancao_catalogo']}, "
        f"{payload['data_assinatura_texto']}, {retro}⟩ = true"
    )


def _validate_prazo_vencido_na_publicacao(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != 2:
        raise ValueError(
            f"Verified claim {item_id} expected 2 evidences, got {len(evidencias)}"
        )
    ev_prazo = _find_unique_ev(evidencias, "prazo_citado", item_id)
    ev_pub = _find_unique_ev(evidencias, "data_publicacao", item_id)
    _check_ev_kind(ev_prazo, "texto_extraido", "", item_id)
    _check_ev_kind(ev_pub, "catalogo_sapl", "/data_publicacao", item_id)
    _check_same_source(ev_prazo, ev_pub, False, item_id)
    d_prazo = decode_deadline_strict(str(ev_prazo["trecho_exato"]))
    d_pub = decode_catalog_date_field_strict(
        "data_publicacao", str(ev_pub["trecho_exato"])
    )
    if d_prazo != int(payload["prazo"]) or d_pub != int(payload["publicacao"]):
        raise ValueError(
            f"Verified claim {item_id} deadline/pub ({d_prazo}, {d_pub}) do not match payload"
        )


def _render_verified_prazo_vencido_na_publicacao(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_prazo = by_papel["prazo_citado"]
    ev_pub = by_papel["data_publicacao"]
    lines.append(
        f"def {thm}_evidencia_prazo : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_prazo)}"
    )
    lines.append(
        f"def {thm}_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_pub)}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.PrazoVencidoExtraidoConfere "
        f"{thm}_evidencia_prazo {thm}_evidencia_publicacao "
        f"{payload['prazo']} {payload['publicacao']} := by decide +kernel"
    )


def _render_unverified_prazo_vencido_na_publicacao(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"BrLaw.Texto.prazoVencidoNaPublicacao {payload['prazo']} {payload['publicacao']} = true"


def _validate_numeral_extenso_divergente(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    ev_num = _find_unique_ev(evidencias, "numeral_extenso", item_id)
    _check_ev_kind(ev_num, "texto_extraido", "", item_id)
    data_evs = [ev for ev in evidencias if ev.get("papel") == "data_norma"]
    if len(data_evs) > 1 or len(evidencias) != 1 + len(data_evs):
        raise ValueError(f"Verified claim {item_id} has unexpected evidence roles")
    ev_data = data_evs[0] if data_evs else None
    if ev_data is not None:
        _check_ev_kind(ev_data, "catalogo_sapl", "/data", item_id)
        _check_same_source(ev_num, ev_data, False, item_id)
        if (
            decode_catalog_date_field_strict("data", str(ev_data["trecho_exato"]))
            is None
        ):
            raise ValueError(
                f"Verified claim {item_id} has invalid data_norma catalog date"
            )
    unidade = payload.get("unidade")
    if unidade not in _VALID_UNIDADES_NUMERAL:
        raise ValueError(
            f"Verified claim {item_id} has unsupported unidade {unidade!r}"
        )
    quote = str(ev_num["trecho_exato"])
    if not is_supported_numeral_quote_strict(quote):
        raise ValueError(
            f"Verified claim {item_id} quote is not kernel-decodable: {quote!r}"
        )
    if unidade == "centavos":
        if payload.get("moeda") not in _MOEDA_LEAN:
            raise ValueError(
                f"Verified claim {item_id} has unsupported moeda {payload.get('moeda')!r}"
            )
        if quote.startswith(("Cr$", "CR$")) and ev_data is None:
            raise ValueError(
                f"Verified claim {item_id} contextual currency requires data_norma evidence"
            )
    else:
        if payload.get("moeda") is not None or ev_data is not None:
            raise ValueError(
                f"Verified claim {item_id} percent claim cannot carry moeda/data_norma"
            )


def _render_verified_numeral_extenso_divergente(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_num = by_papel["numeral_extenso"]
    ev_data = by_papel.get("data_norma")
    lines.append(
        f"def {thm}_evidencia : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_num)}"
    )
    if ev_data is not None:
        lines.append(
            f"def {thm}_evidencia_data : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_data)}"
        )
        ev_data_arg = f"(some {thm}_evidencia_data)"
    else:
        ev_data_arg = "none"
    if payload["unidade"] == "centavos":
        unidade_arg = f"(.centavos {_MOEDA_LEAN[payload.get('moeda')]})"
    else:
        unidade_arg = ".centesimosPercentuais"
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere "
        f"{thm}_evidencia {ev_data_arg} {unidade_arg} "
        f"{payload['numerico']} {payload['por_extenso']} := by decide +kernel"
    )


def _render_unverified_numeral_extenso_divergente(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"({payload['numerico']} : Nat) ≠ {payload['por_extenso']}"


def _validate_credito_adicional_soma_incorreta(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    ev_bloco = _find_unique_ev(evidencias, "bloco_credito", item_id)
    _check_ev_kind(ev_bloco, "texto_extraido", "", item_id)
    declarado = int(payload["declarado"])
    parcelas = [int(x) for x in payload["parcelas"]]
    if not is_supported_credit_block_strict(
        str(ev_bloco["trecho_exato"]), declarado, parcelas
    ):
        raise ValueError(
            f"Verified claim {item_id} bloco_credito does not match declared/parcelas"
        )


def _render_verified_credito_adicional_soma_incorreta(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_bloco = by_papel["bloco_credito"]
    ps = ", ".join(str(x) for x in payload["parcelas"])
    lines.append(
        f"def {thm}_evidencia : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_bloco)}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.CreditoAdicionalSomaIncorretaExtraidaConfere "
        f"{thm}_evidencia {payload['declarado']} [{ps}] := by decide +kernel"
    )


def _render_unverified_credito_adicional_soma_incorreta(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    ps = ", ".join(str(x) for x in payload["parcelas"])
    return f"BrLaw.Regras.somaConfere {payload['declarado']} [{ps}] = false"


def _decode_verified_credito_positivo(
    item: dict, by_papel: dict[str, dict], payload: dict, item_id: str
) -> dict[str, object]:
    _require_catalog_group(by_papel, "cat_norma", item_id)
    ev_ementa = _require_role(by_papel, "cat_norma_ementa", item_id)
    ev_auth = _require_role(by_papel, "credito_autorizacao", item_id)
    ev_fonte = _require_role(by_papel, "credito_fonte", item_id)

    allowed_roles = {
        "cat_norma_ementa",
        "credito_autorizacao",
        "credito_fonte",
        *(
            f"cat_norma_{field}"
            for field in ("source_id", "urn", "tipo_sigla", "numero", "ano", "data")
        ),
    }
    extra_roles = sorted(set(by_papel) - allowed_roles)
    if extra_roles:
        raise ValueError(
            f"Verified claim {item_id} has unexpected evidence roles: {extra_roles}"
        )

    _check_ev_kind(ev_ementa, "catalogo_sapl", "/ementa", item_id)
    _check_same_source(by_papel["cat_norma_source_id"], ev_ementa, True, item_id)
    _check_ev_kind(ev_auth, "texto_extraido", "", item_id)
    _check_ev_kind(ev_fonte, "texto_extraido", "", item_id)
    _validate_text_source_locator(ev_auth, item, item_id, "credito_autorizacao")
    _validate_text_source_locator(ev_fonte, item, item_id, "credito_fonte")
    _check_same_source(ev_auth, ev_fonte, True, item_id)

    if bool(payload.get("eh_loa")) or bool(payload.get("eh_extraordinario")):
        raise ValueError(
            f"Verified claim {item_id} must not be LOA or extraordinary credit"
        )

    try:
        tipo_obj = json.loads(
            "{" + str(by_papel["cat_norma_tipo_sigla"]["trecho_exato"]) + "}"
        )
        ementa_obj = json.loads("{" + str(ev_ementa["trecho_exato"]) + "}")
    except json.JSONDecodeError as exc:
        raise ValueError(
            f"Verified claim {item_id} has malformed catalog JSON: {exc}"
        ) from exc
    if not isinstance(tipo_obj, dict) or not isinstance(
        tipo_obj.get("tipo_sigla"), str
    ):
        raise ValueError(f"Verified claim {item_id} missing catalog tipo_sigla")
    if not isinstance(ementa_obj, dict) or not isinstance(
        ementa_obj.get("ementa"), str
    ):
        raise ValueError(f"Verified claim {item_id} missing catalog ementa")

    data_sancao = decode_catalog_date_field_strict(
        "data", str(by_papel["cat_norma_data"]["trecho_exato"])
    )
    fonte = str(payload.get("fonte") or "")
    teto_raw = payload.get("teto_centavos")
    cob_raw = payload.get("cobertura_centavos")
    if teto_raw is not None and (
        not isinstance(teto_raw, int) or isinstance(teto_raw, bool)
    ):
        raise ValueError(f"Verified claim {item_id} has non-integer teto_centavos")
    if cob_raw is not None and (
        not isinstance(cob_raw, int) or isinstance(cob_raw, bool)
    ):
        raise ValueError(f"Verified claim {item_id} has non-integer cobertura_centavos")
    for field_name, ev_obj in (
        ("credito_autorizacao", ev_auth),
        ("credito_fonte", ev_fonte),
    ):
        for bound_key in ("inicio", "fim"):
            bval = ev_obj.get(bound_key)
            if not isinstance(bval, int) or isinstance(bval, bool):
                raise ValueError(
                    f"Verified claim {item_id} has non-integer {field_name}.{bound_key}"
                )
    teto_val = teto_raw
    cob_val = cob_raw

    decoded = decode_credito_positivo_strict(
        tipo_sigla=tipo_obj["tipo_sigla"],
        ementa=ementa_obj["ementa"],
        data_sancao_yyyymmdd=data_sancao,
        auth_text=str(ev_auth["trecho_exato"]),
        fonte_text=str(ev_fonte["trecho_exato"]),
        auth_snapshot=str(ev_auth.get("snapshot") or ""),
        auth_sha256=str(ev_auth.get("sha256") or ""),
        auth_inicio=ev_auth["inicio"],
        auth_fim=ev_auth["fim"],
        fonte_snapshot=str(ev_fonte.get("snapshot") or ""),
        fonte_sha256=str(ev_fonte.get("sha256") or ""),
        fonte_inicio=ev_fonte["inicio"],
        fonte_fim=ev_fonte["fim"],
        expected_fonte=fonte,
        expected_teto_centavos=teto_val,
        expected_cobertura_centavos=cob_val,
    )
    if decoded is None:
        raise ValueError(
            f"Verified claim {item_id} failed strict positive credit observation decoder"
        )
    return decoded


def _lean_secao_ausencia(secao: str) -> str:
    if secao == "preambulo":
        return ".preambulo"
    if secao == "operativo":
        return ".operativo"
    if secao == "posVigencia":
        return ".posVigencia"
    raise ValueError(f"Unknown SecaoNormaAusencia: {secao!r}")


def _lean_auth_ausencia_lit(auth: AuthAusenciaResumo) -> str:
    tipo_lean = ".especial" if auth.tipo == "especial" else ".suplementar"
    if auth.teto_kind == "monetario":
        if auth.moeda is None or auth.teto_centavos is None:
            raise ValueError("Monetary AuthAusenciaResumo missing moeda/teto_centavos")
        teto_lean = f".monetario {_MOEDA_LEAN[auth.moeda]} {auth.teto_centavos}"
    elif auth.teto_kind == "indefinidoFormula":
        teto_lean = ".indefinidoFormula"
    elif auth.teto_kind == "ausenteConfirmado":
        teto_lean = ".ausenteConfirmado"
    else:
        raise ValueError(f"Unknown TetoCreditoAusencia kind: {auth.teto_kind!r}")
    return f"{{ tipo := {tipo_lean}, teto := {teto_lean} }}"


def _lean_cursor_ausencia_lit(st: CursorAusencia) -> str:
    auths_lit = "[" + ", ".join(_lean_auth_ausencia_lit(a) for a in st.auths_rev) + "]"
    return (
        f"{{ charCount := {st.char_count}, newlineCount := {st.newline_count}, "
        f"lastCharWasNewline := {_lean_bool(st.last_char_was_newline)}, "
        f"curLineRev := {_lean_char_list_lit(st.cur_line_rev)}, "
        f"pendingClauseRev := {_lean_char_list_lit(st.pending_clause_rev)}, "
        f"secao := {_lean_secao_ausencia(st.secao)}, "
        f"enactingFound := {_lean_bool(st.enacting_found)}, "
        f"vigenciaFound := {_lean_bool(st.vigencia_found)}, "
        f"assinaturaFound := {_lean_bool(st.assinatura_found)}, "
        f"temTruncamento := {_lean_bool(st.tem_truncamento)}, "
        f"temLoaNoTexto := {_lean_bool(st.tem_loa_no_texto)}, "
        f"temExtraordinario := {_lean_bool(st.tem_extraordinario)}, "
        f"temAnexoNoOperativo := {_lean_bool(st.tem_anexo_no_operativo)}, "
        f"temFonteNoOperativo := {_lean_bool(st.tem_fonte_no_operativo)}, "
        f"temInativoOuAspasNoOperativo := {_lean_bool(st.tem_inativo_ou_aspas_no_operativo)}, "
        f"temClausulaPosVigencia := {_lean_bool(st.tem_clausula_pos_vigencia)}, "
        f"authInvalida := {_lean_bool(st.auth_invalida)}, "
        f"authsRev := {auths_lit} }}"
    )


def _decode_verified_credito_ausencia(
    item: dict, by_papel: dict[str, dict], payload: dict, item_id: str
) -> dict[str, object]:
    _require_catalog_group(by_papel, "cat_norma", item_id)
    ev_ementa = _require_role(by_papel, "cat_norma_ementa", item_id)
    ev_norma = _require_role(by_papel, "credito_norma_completa", item_id)

    allowed_roles = {
        "cat_norma_ementa",
        "credito_norma_completa",
        *(
            f"cat_norma_{field}"
            for field in ("source_id", "urn", "tipo_sigla", "numero", "ano", "data")
        ),
    }
    extra_roles = sorted(set(by_papel) - allowed_roles)
    if extra_roles:
        raise ValueError(
            f"Verified claim {item_id} has unexpected evidence roles: {extra_roles}"
        )

    _check_ev_kind(ev_ementa, "catalogo_sapl", "/ementa", item_id)
    _check_same_source(by_papel["cat_norma_source_id"], ev_ementa, True, item_id)
    _check_ev_kind(ev_norma, "texto_extraido", "", item_id)
    _validate_text_source_locator(ev_norma, item, item_id, "credito_norma_completa")
    norma_quote = str(ev_norma["trecho_exato"])
    if hashlib.sha256(norma_quote.encode("utf-8")).hexdigest() != str(
        ev_norma.get("sha256") or ""
    ):
        raise ValueError(
            f"Verified claim {item_id} credito_norma_completa sha256 does not match full text"
        )

    if bool(payload.get("eh_loa")) or bool(payload.get("eh_extraordinario")):
        raise ValueError(
            f"Verified claim {item_id} must not be LOA or extraordinary credit"
        )
    if str(payload.get("fonte") or "") != "ausente":
        raise ValueError(
            f"Verified claim {item_id} with credito_norma_completa must have fonte='ausente'"
        )
    if payload.get("cobertura_centavos") is not None:
        raise ValueError(
            f"Verified claim {item_id} with credito_norma_completa must have cobertura_centavos=None"
        )

    try:
        tipo_obj = json.loads(
            "{" + str(by_papel["cat_norma_tipo_sigla"]["trecho_exato"]) + "}"
        )
        ementa_obj = json.loads("{" + str(ev_ementa["trecho_exato"]) + "}")
    except json.JSONDecodeError as exc:
        raise ValueError(
            f"Verified claim {item_id} has malformed catalog JSON: {exc}"
        ) from exc
    if not isinstance(tipo_obj, dict) or not isinstance(
        tipo_obj.get("tipo_sigla"), str
    ):
        raise ValueError(f"Verified claim {item_id} missing catalog tipo_sigla")
    if not isinstance(ementa_obj, dict) or not isinstance(
        ementa_obj.get("ementa"), str
    ):
        raise ValueError(f"Verified claim {item_id} missing catalog ementa")

    data_sancao = decode_catalog_date_field_strict(
        "data", str(by_papel["cat_norma_data"]["trecho_exato"])
    )
    teto_raw = payload.get("teto_centavos")
    if teto_raw is not None and (
        not isinstance(teto_raw, int) or isinstance(teto_raw, bool)
    ):
        raise ValueError(f"Verified claim {item_id} has non-integer teto_centavos")
    for bound_key in ("inicio", "fim", "linha_inicio", "linha_fim"):
        bval = ev_norma.get(bound_key)
        if not isinstance(bval, int) or isinstance(bval, bool):
            raise ValueError(
                f"Verified claim {item_id} has non-integer credito_norma_completa.{bound_key}"
            )

    decoded = decode_credito_ausencia_strict(
        tipo_sigla=tipo_obj["tipo_sigla"],
        ementa=ementa_obj["ementa"],
        data_sancao_yyyymmdd=data_sancao,
        full_text=str(ev_norma["trecho_exato"]),
        norma_snapshot=str(ev_norma.get("snapshot") or ""),
        norma_sha256=str(ev_norma.get("sha256") or ""),
        norma_inicio=ev_norma["inicio"],
        norma_fim=ev_norma["fim"],
        norma_linha_inicio=ev_norma["linha_inicio"],
        norma_linha_fim=ev_norma["linha_fim"],
        expected_fonte="ausente",
        expected_teto_centavos=teto_raw,
    )
    if decoded is None:
        raise ValueError(
            f"Verified claim {item_id} failed strict bounded-absence credit decoder"
        )
    if decoded["teto_centavos"] != teto_raw:
        raise ValueError(
            f"Verified claim {item_id} teto_centavos mismatch: "
            f"payload={teto_raw!r}, decoded={decoded['teto_centavos']!r}"
        )
    return decoded


def _validate_credito_adicional_sem_fonte_ou_ilimitado(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    if "credito_norma_completa" in by_papel:
        _decode_verified_credito_ausencia(item, by_papel, payload, item_id)
    else:
        _decode_verified_credito_positivo(item, by_papel, payload, item_id)


def _render_verified_credito_ausencia(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    by_papel: dict[str, dict],
) -> None:
    item_id = str(item.get("id") or thm)
    decoded = _decode_verified_credito_ausencia(item, by_papel, payload, item_id)
    obs_kind = str(decoded["obs_kind"])
    moeda = decoded["moeda"]
    teto = decoded["teto_centavos"]
    data_sancao = int(decoded["data_sancao"])

    if obs_kind == "fonteAusenteComTeto":
        obs_lean = f"(.fonteAusenteComTeto {_MOEDA_LEAN[moeda]} {teto})"
    elif obs_kind == "fonteAusenteTetoIndefinido":
        obs_lean = ".fonteAusenteTetoIndefinido"
    elif obs_kind == "fonteETetoAusentes":
        obs_lean = ".fonteETetoAusentes"
    else:
        raise ValueError(f"Unsupported absence obs_kind {obs_kind!r} for {item_id}")

    ev_norma = by_papel["credito_norma_completa"]
    trecho = str(ev_norma["trecho_exato"])
    partes = _chunk_lean_text(trecho)
    steps = trace_credito_ausencia_partes_strict(data_sancao, partes)
    if steps is None:
        raise ValueError(
            f"Verified claim {item_id} failed chunked absence trace for credito_norma_completa"
        )

    lines.append(
        f"def {thm}_cat : BrLaw.Evidencia.EvidenciaCatalogo := "
        f"{_evidencia_catalogo_lit(by_papel, 'cat_norma')}"
    )
    lines.append(
        f"def {thm}_ementa : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(by_papel['cat_norma_ementa'])}"
    )

    chunk_refs: list[str] = []
    for idx, chunk in enumerate(partes):
        ref = f"{thm}_c{idx}"
        chunk_refs.append(ref)
        lines.append(f'private def {ref} : String := "{_escape_lean_str(chunk)}"')

    lines.append(
        f"def {thm}_norma : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(ev_norma, partes_refs=chunk_refs)}"
    )

    prev_state_expr = "BrLaw.Evidencia.cursorAusenciaInicial"
    for idx, st in enumerate(steps):
        state_ref = f"{thm}_s{idx}"
        lines.append(
            f"private def {state_ref} : BrLaw.Evidencia.CursorAusencia := "
            f"{_lean_cursor_ausencia_lit(st)}"
        )
        lines.append(
            f"private theorem {thm}_p{idx} : "
            f"BrLaw.Evidencia.escanearParteAusencia (some {data_sancao}) "
            f"{prev_state_expr} {chunk_refs[idx]} = {state_ref} := by decide +kernel"
        )
        prev_state_expr = state_ref

    scan_chain = f"(BrLaw.Evidencia.escanearPartesAusencia_nil (some {data_sancao}) {prev_state_expr})"
    for idx in range(len(steps) - 1, -1, -1):
        scan_chain = (
            f"(BrLaw.Evidencia.escanearPartesAusencia_cons {thm}_p{idx} "
            f"(by decide +kernel) {scan_chain})"
        )

    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.CreditoAdicionalAusenciaExtraidoConfere "
        f"{thm}_cat {thm}_ementa {thm}_norma {obs_lean} := by\n"
        f"  have hScan := {scan_chain}\n"
        f"  exact BrLaw.Evidencia.creditoAdicionalAusencia_of_partes "
        f"(by decide +kernel) rfl rfl rfl hScan (by decide +kernel)"
    )


def _render_verified_credito_adicional_sem_fonte_ou_ilimitado(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    if "credito_norma_completa" in by_papel:
        _render_verified_credito_ausencia(lines, item, thm, payload, by_papel)
        return
    item_id = str(item.get("id") or thm)
    decoded = _decode_verified_credito_positivo(item, by_papel, payload, item_id)
    obs_kind = str(decoded["obs_kind"])
    moeda = decoded["moeda"]
    teto = decoded["teto_centavos"]
    cob = decoded["cobertura_centavos"]

    if obs_kind == "coberturaInsuficiente":
        obs_lean = f"(.coberturaInsuficiente {_MOEDA_LEAN[moeda]} {teto} {cob})"
    elif obs_kind == "delegacaoDecretoComTeto":
        obs_lean = f"(.delegacaoDecretoComTeto {_MOEDA_LEAN[moeda]} {teto})"
    elif obs_kind == "dotacaoGenericaObservada":
        if teto is None:
            obs_lean = "(.dotacaoGenericaObservada none)"
        else:
            obs_lean = (
                f"(.dotacaoGenericaObservada (some ({_MOEDA_LEAN[moeda]}, {teto})))"
            )
    else:
        raise ValueError(f"Unsupported obs_kind {obs_kind!r} for {item_id}")

    lines.append(
        f"def {thm}_cat : BrLaw.Evidencia.EvidenciaCatalogo := "
        f"{_evidencia_catalogo_lit(by_papel, 'cat_norma')}"
    )
    lines.append(
        f"def {thm}_ementa : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(by_papel['cat_norma_ementa'])}"
    )
    lines.append(
        f"def {thm}_autorizacao : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(by_papel['credito_autorizacao'])}"
    )
    lines.append(
        f"def {thm}_fonte : BrLaw.Evidencia.FonteTrecho := "
        f"{_fonte_trecho_lit(by_papel['credito_fonte'])}"
    )
    auth_bytes = len(
        str(by_papel["credito_autorizacao"]["trecho_exato"]).encode("utf-8")
    )
    fonte_bytes = len(str(by_papel["credito_fonte"]["trecho_exato"]).encode("utf-8"))
    if auth_bytes + fonte_bytes > 600:
        data_sancao = decoded["data_sancao"]
        data_lean = "none" if data_sancao is None else f"(some {int(data_sancao)})"
        tipo_lean = (
            ".especial" if decoded["tipo_credito"] == "especial" else ".suplementar"
        )
        if decoded["limite_kind"] == "monetario":
            lim_lean = f".monetario {_MOEDA_LEAN[moeda]} {teto}"
        elif decoded["limite_kind"] == "referencia_cruzada":
            lim_lean = ".referenciaCruzada"
        else:
            lim_lean = ".desconhecido"
        auth_dec_lean = (
            f"{{ artNum := {int(decoded['art_num'])}, tipo := {tipo_lean}, "
            f"limite := {lim_lean} }}"
        )
        lines.append(
            f"private theorem {thm}_hcat : "
            f"BrLaw.Evidencia.checkCreditoPrecondicoesEData "
            f"{thm}_cat {thm}_ementa {thm}_autorizacao {thm}_fonte {obs_lean} = "
            f"some {data_lean} := by decide +kernel"
        )
        lines.append(
            f"private theorem {thm}_hauth : "
            f"BrLaw.Evidencia.decodificarAutorizacaoEvidencia "
            f"{thm}_autorizacao {data_lean} = "
            f"some {auth_dec_lean} := by decide +kernel"
        )
        lines.append(
            f"private theorem {thm}_hfonte : "
            f"BrLaw.Evidencia.checkFonteCreditoEvidencia "
            f"{thm}_fonte {auth_dec_lean} {data_lean} {obs_lean} = true := by decide +kernel"
        )
        lines.append(
            f"theorem {thm} : BrLaw.Evidencia.CreditoAdicionalPositivoExtraidoConfere "
            f"{thm}_cat {thm}_ementa {thm}_autorizacao {thm}_fonte {obs_lean} := "
            f"BrLaw.Evidencia.creditoAdicionalPositivo_of_steps "
            f"{thm}_hcat {thm}_hauth {thm}_hfonte"
        )
    else:
        lines.append(
            f"theorem {thm} : BrLaw.Evidencia.CreditoAdicionalPositivoExtraidoConfere "
            f"{thm}_cat {thm}_ementa {thm}_autorizacao {thm}_fonte {obs_lean} := by decide +kernel"
        )


def _render_unverified_credito_adicional_sem_fonte_ou_ilimitado(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    eh_loa = _lean_bool(bool(payload.get("eh_loa")))
    eh_ext = _lean_bool(bool(payload.get("eh_extraordinario")))
    teto = payload.get("teto_centavos")
    teto_lean = "none" if teto is None else f"(some {int(teto)})"
    fonte = payload.get("fonte")
    if fonte == "ausente":
        fonte_lean = ".ausente"
    elif fonte == "delegadaDecreto":
        fonte_lean = ".delegadaDecreto"
    elif fonte == "dotacaoGenerica":
        fonte_lean = ".dotacaoGenerica"
    elif fonte == "art43Especificada":
        cob_raw = payload.get("cobertura_centavos")
        cob = 0 if cob_raw is None else int(cob_raw)
        fonte_lean = f"(.art43Especificada {cob})"
    else:
        raise ValueError(
            f"FonteCredito desconhecida: {fonte!r} (achado {item.get('id', '?')})"
        )
    return (
        f"BrLaw.Regras.creditoIlegal "
        f"{{ ehLoa := {eh_loa}, ehExtraordinario := {eh_ext}, "
        f"tetoCentavos := {teto_lean}, fonte := {fonte_lean} }}"
    )


def _validate_multa_faixa_invertida(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != 1:
        raise ValueError(
            f"Verified claim {item_id} expected 1 evidence, got {len(evidencias)}"
        )
    ev_faixa = _find_unique_ev(evidencias, "faixa_multa", item_id)
    _check_ev_kind(ev_faixa, "texto_extraido", "", item_id)
    if payload.get("unit") not in _UNIDADE_MULTA_LEAN:
        raise ValueError(
            f"Verified claim {item_id} has unsupported fine unit {payload.get('unit')!r}"
        )
    if not is_supported_fine_range_strict(str(ev_faixa["trecho_exato"])):
        raise ValueError(
            f"Verified claim {item_id} faixa_multa is not kernel-decodable"
        )


def _render_verified_multa_faixa_invertida(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_faixa = by_papel["faixa_multa"]
    unit_lean = _UNIDADE_MULTA_LEAN[payload["unit"]]
    lines.append(
        f"def {thm}_evidencia : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_faixa)}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.FaixaMultaInvertidaExtraidaConfere "
        f"{thm}_evidencia {payload['min_value']} {payload['max_value']} {unit_lean} "
        f":= by decide +kernel"
    )


def _render_unverified_multa_faixa_invertida(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return f"BrLaw.Regras.faixaOrdenada {payload['min_value']} {payload['max_value']} = false"


def _decode_cat_key_from_evidences(
    by_papel: dict[str, dict], prefix: str, item_id: str
) -> tuple[str, str, int]:
    try:
        tipo_obj = json.loads(
            "{" + str(by_papel[f"{prefix}_tipo_sigla"]["trecho_exato"]) + "}"
        )
        num_obj = json.loads(
            "{" + str(by_papel[f"{prefix}_numero"]["trecho_exato"]) + "}"
        )
        ano_obj = json.loads("{" + str(by_papel[f"{prefix}_ano"]["trecho_exato"]) + "}")
    except (ValueError, KeyError) as exc:
        raise ValueError(
            f"Verified claim {item_id} has invalid catalog JSON for {prefix}"
        ) from exc
    tipo_val = tipo_obj.get("tipo_sigla")
    num_val = num_obj.get("numero")
    ano_val = ano_obj.get("ano")
    if (
        not isinstance(tipo_val, str)
        or not isinstance(num_val, str)
        or type(ano_val) is not int
    ):
        raise ValueError(
            f"Verified claim {item_id} has malformed catalog key fields for {prefix}"
        )
    return tipo_val, num_val, ano_val


def _validate_multa_faixas_incompativeis(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    by_papel = _index_verified_evidences(evidencias, item_id)
    _require_catalog_group(by_papel, "cat_norma_1", item_id)
    _require_catalog_group(by_papel, "cat_norma_2", item_id)
    ev_faixa1 = _require_role(by_papel, "faixa_multa_1", item_id)
    ev_clausula1 = _require_role(by_papel, "clausula_multa_1", item_id)
    ev_faixa2 = _require_role(by_papel, "faixa_multa_2", item_id)
    ev_clausula2 = _require_role(by_papel, "clausula_multa_2", item_id)

    allowed_roles = {
        "faixa_multa_1",
        "clausula_multa_1",
        "faixa_multa_2",
        "clausula_multa_2",
        *(
            f"{prefix}_{field}"
            for prefix in ("cat_norma_1", "cat_norma_2")
            for field in (
                "source_id",
                "urn",
                "tipo_sigla",
                "numero",
                "ano",
                "data",
                "data_publicacao",
                "materia_id",
            )
        ),
    }
    extra_roles = set(by_papel) - allowed_roles
    if extra_roles:
        raise ValueError(
            f"Verified claim {item_id} has unexpected evidence roles: {sorted(extra_roles)}"
        )

    for ev in (ev_faixa1, ev_clausula1, ev_faixa2, ev_clausula2):
        _check_ev_kind(ev, "texto_extraido", "", item_id)

    _check_same_source(ev_faixa1, ev_clausula1, True, item_id)
    _check_same_source(ev_faixa2, ev_clausula2, True, item_id)
    _check_same_source(ev_clausula1, by_papel["cat_norma_1_source_id"], False, item_id)
    _check_same_source(ev_clausula2, by_papel["cat_norma_2_source_id"], False, item_id)

    same_norm = ev_clausula1.get("urn") == ev_clausula2.get("urn") and ev_clausula1.get(
        "source_id"
    ) == ev_clausula2.get("source_id")
    if same_norm:
        _check_same_source(ev_clausula1, ev_clausula2, True, item_id)
        if not (
            int(ev_clausula1["fim"]) <= int(ev_clausula2["inicio"])
            or int(ev_clausula2["fim"]) <= int(ev_clausula1["inicio"])
        ):
            raise ValueError(
                f"Verified claim {item_id} clauses overlap in the same norm"
            )

    unit = payload.get("unit")
    liable_party = payload.get("liable_party")
    qualifiers = payload.get("qualifiers")
    offense = payload.get("offense")
    if unit not in _UNIDADE_MULTA_LEAN:
        raise ValueError(f"Verified claim {item_id} has unsupported fine unit {unit!r}")
    if liable_party not in _SUJEITO_MULTA_LEAN:
        raise ValueError(
            f"Verified claim {item_id} has unsupported liable_party {liable_party!r}"
        )
    if not isinstance(qualifiers, list) or any(
        q not in _QUALIFICADOR_MULTA_LEAN for q in qualifiers
    ):
        raise ValueError(
            f"Verified claim {item_id} has unsupported qualifiers {qualifiers!r}"
        )
    if not isinstance(offense, dict):
        raise ValueError(f"Verified claim {item_id} is missing offense descriptor")
    if offense.get("norma_tipo") not in _TIPO_SIGLA_LEAN:
        raise ValueError(
            f"Verified claim {item_id} has unsupported offense norma_tipo {offense.get('norma_tipo')!r}"
        )

    lo1, hi1 = int(payload["lo1"]), int(payload["hi1"])
    lo2, hi2 = int(payload["lo2"]), int(payload["hi2"])
    if not (lo1 <= hi1 and lo2 <= hi2 and max(lo1, lo2) > min(hi1, hi2)):
        raise ValueError(
            f"Verified claim {item_id} ranges ({lo1}..{hi1}, {lo2}..{hi2}) are not ordered disjoint"
        )

    t1, n1, a1 = _decode_cat_key_from_evidences(by_papel, "cat_norma_1", item_id)
    t2, n2, a2 = _decode_cat_key_from_evidences(by_papel, "cat_norma_2", item_id)
    dec1 = decode_fine_incompat_clause_strict(
        str(ev_faixa1["trecho_exato"]),
        str(ev_clausula1["trecho_exato"]),
        int(ev_faixa1["inicio"]),
        int(ev_faixa1["fim"]),
        int(ev_clausula1["inicio"]),
        int(ev_clausula1["fim"]),
        t1,
        n1,
        a1,
    )
    dec2 = decode_fine_incompat_clause_strict(
        str(ev_faixa2["trecho_exato"]),
        str(ev_clausula2["trecho_exato"]),
        int(ev_faixa2["inicio"]),
        int(ev_faixa2["fim"]),
        int(ev_clausula2["inicio"]),
        int(ev_clausula2["fim"]),
        t2,
        n2,
        a2,
    )
    sorted_quals = sorted(set(qualifiers))
    if (
        dec1 is None
        or dec2 is None
        or dec1["min_value"] != lo1
        or dec1["max_value"] != hi1
        or dec2["min_value"] != lo2
        or dec2["max_value"] != hi2
        or dec1["unit"] != unit
        or dec2["unit"] != unit
        or dec1["offense"] != offense
        or dec2["offense"] != offense
        or dec1["liable_party"] != liable_party
        or dec2["liable_party"] != liable_party
        or dec1["qualifiers"] != sorted_quals
        or dec2["qualifiers"] != sorted_quals
    ):
        raise ValueError(
            f"Verified claim {item_id} clauses do not strictly decode to payload descriptors"
        )


def _render_verified_multa_faixas_incompativeis(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    unit_lean = _UNIDADE_MULTA_LEAN[payload["unit"]]
    sujeito_lean = _SUJEITO_MULTA_LEAN[payload["liable_party"]]
    quals_lean = ", ".join(
        _QUALIFICADOR_MULTA_LEAN[q] for q in sorted(set(payload["qualifiers"]))
    )
    offense = payload["offense"]
    tipo_lean = _TIPO_SIGLA_LEAN[offense["norma_tipo"]]
    ofensa_lit = (
        f"{{ norma := {{ tipo := {tipo_lean}, numero := {int(offense['norma_numero'])}, "
        f"ano := {int(offense['norma_ano'])} }}, "
        f"artigo := {int(offense['artigo'])}, paragrafo := {int(offense['paragrafo'])}, "
        f"inciso := {int(offense['inciso'])} }}"
    )
    lines.append(
        f"def {thm}_faixa1 : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['faixa_multa_1'])}"
    )
    lines.append(
        f"def {thm}_clausula1 : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['clausula_multa_1'])}"
    )
    lines.append(
        f"def {thm}_cat1 : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_norma_1')}"
    )
    lines.append(
        f"def {thm}_faixa2 : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['faixa_multa_2'])}"
    )
    lines.append(
        f"def {thm}_clausula2 : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel['clausula_multa_2'])}"
    )
    lines.append(
        f"def {thm}_cat2 : BrLaw.Evidencia.EvidenciaCatalogo := {_evidencia_catalogo_lit(by_papel, 'cat_norma_2')}"
    )
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere "
        f"{thm}_faixa1 {thm}_clausula1 {thm}_cat1 "
        f"{thm}_faixa2 {thm}_clausula2 {thm}_cat2 "
        f"{payload['lo1']} {payload['hi1']} {payload['lo2']} {payload['hi2']} "
        f"{unit_lean} {ofensa_lit} {sujeito_lean} [{quals_lean}] := by decide +kernel"
    )


def _render_unverified_multa_faixas_incompativeis(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return (
        f"BrLaw.Regras.faixasCompativeis "
        f"{payload['lo1']} {payload['hi1']} {payload['lo2']} {payload['hi2']} = false"
    )


def _validate_palavra_repetida(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    ev0 = evidencias[0]
    if (
        ev0.get("tipo_fonte") != "texto_extraido"
        or ev0.get("papel") != "palavra_repetida"
    ):
        raise ValueError(
            f"Verified claim {item_id} has invalid palavra_repetida evidence"
        )
    _validate_text_source_locator(ev0, item, item_id, "palavra_repetida")
    quote = str(ev0.get("trecho_exato") or "")
    palavras = payload.get("palavras") or []
    if len(palavras) != 2 or not palavras[0] or palavras[0] != palavras[1]:
        raise ValueError(
            f"Verified claim {item_id} has invalid palavras payload: {palavras!r}"
        )
    decoded_pair = decode_repeated_word_pair_strict(quote)
    if decoded_pair != (str(palavras[0]), str(palavras[1])):
        raise ValueError(
            f"Verified claim {item_id} quote {quote!r} decodes to {decoded_pair}, expected {(palavras[0], palavras[1])}"
        )


def _render_verified_palavra_repetida(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    ev_lit = _fonte_trecho_lit(evidencias[0])
    p1 = _escape_lean_str(str(payload["palavras"][0]))
    p2 = _escape_lean_str(str(payload["palavras"][1]))
    lines.append(f"def {thm}_evidencia : BrLaw.Evidencia.FonteTrecho := {ev_lit}")
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.PalavraRepetidaExtraidaConfere {thm}_evidencia "
        f'"{p1}" "{p2}" := by decide +kernel'
    )


def _render_unverified_palavra_repetida(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    ws = ", ".join(f'"{_escape_lean_str(w)}"' for w in payload["palavras"])
    return f"BrLaw.Texto.palavrasRepetidas [{ws}] = [0]"


HANDLERS: dict[str, CategoryHandler] = {
    "data_impossivel": CategoryHandler(
        validate_verified=_validate_data_impossivel,
        render_verified=_render_verified_data_impossivel,
        render_unverified=_render_unverified_data_impossivel,
    ),
    "publicacao_anterior_sancao": CategoryHandler(
        validate_verified=_validate_publicacao_anterior_sancao,
        render_verified=_render_verified_publicacao_anterior_sancao,
        render_unverified=_render_unverified_publicacao_anterior_sancao,
    ),
    "vigencia_anterior_sancao": CategoryHandler(
        validate_verified=_validate_vigencia_anterior_sancao,
        render_verified=_render_verified_vigencia_anterior_sancao,
        render_unverified=_render_unverified_vigencia_anterior_sancao,
    ),
    "prazo_vencido_na_publicacao": CategoryHandler(
        validate_verified=_validate_prazo_vencido_na_publicacao,
        render_verified=_render_verified_prazo_vencido_na_publicacao,
        render_unverified=_render_unverified_prazo_vencido_na_publicacao,
    ),
    "numeral_extenso_divergente": CategoryHandler(
        validate_verified=_validate_numeral_extenso_divergente,
        render_verified=_render_verified_numeral_extenso_divergente,
        render_unverified=_render_unverified_numeral_extenso_divergente,
    ),
    "credito_adicional_soma_incorreta": CategoryHandler(
        validate_verified=_validate_credito_adicional_soma_incorreta,
        render_verified=_render_verified_credito_adicional_soma_incorreta,
        render_unverified=_render_unverified_credito_adicional_soma_incorreta,
    ),
    "credito_adicional_sem_fonte_ou_ilimitado": CategoryHandler(
        validate_verified=_validate_credito_adicional_sem_fonte_ou_ilimitado,
        render_verified=_render_verified_credito_adicional_sem_fonte_ou_ilimitado,
        render_unverified=_render_unverified_credito_adicional_sem_fonte_ou_ilimitado,
    ),
    "multa_faixa_invertida": CategoryHandler(
        validate_verified=_validate_multa_faixa_invertida,
        render_verified=_render_verified_multa_faixa_invertida,
        render_unverified=_render_unverified_multa_faixa_invertida,
    ),
    "multa_faixas_incompativeis": CategoryHandler(
        validate_verified=_validate_multa_faixas_incompativeis,
        render_verified=_render_verified_multa_faixas_incompativeis,
        render_unverified=_render_unverified_multa_faixas_incompativeis,
    ),
    "palavra_repetida": CategoryHandler(
        validate_verified=_validate_palavra_repetida,
        render_verified=_render_verified_palavra_repetida,
        render_unverified=_render_unverified_palavra_repetida,
    ),
}
