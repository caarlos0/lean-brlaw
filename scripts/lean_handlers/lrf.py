"""Lean category handlers for the Lrf family (BrLaw.Evidencia.Lrf)."""

from __future__ import annotations

from scripts.analyze import (
    LC224_EFFECTIVE_DATE,
    LRF_EFFECTIVE_DATE,
    decode_brl_value_strict,
    decode_catalog_date_field_strict,
    decode_sanction_date_strict,
    decode_written_date_dia_strict,
    evaluate_lrf_art21,
    is_sanction_formula_strict,
    municipal_executive_mandate,
    violates_lrf_art21,
)
from scripts.analyzers.lrf import (
    CareerPayIdentity,
    decode_lrf_art14_benefit_clause,
    decode_lrf_art14_compensation_date_clause,
    decode_lrf_art14_route_clause,
    decode_lrf_art14_schedule_clause,
    decode_lrf_art14_start_date_clause,
    decode_lrf_art14_waiver_clause,
    decode_lrf_art14a_beneficiary_clause,
    decode_lrf_art14a_duration_clause,
    decode_lrf_art26_budget_earmark,
    decode_lrf_art26_budget_key,
    decode_lrf_art26_budget_year,
    decode_lrf_art26_cited_municipal_law,
    decode_lrf_art26_grant_clause,
    decode_lrf_art26_ldo_cap,
    decode_lrf_art26_ldo_prohibition,
    decode_lrf_art26_ldo_year,
    decode_lrf_art26_urn_year_number,
    decode_lrf_art44_clauses,
    decode_lrf_career_pay_entry,
    decode_lrf_enacting_formula_actor,
    decode_lrf_installment_date_clause,
    decode_lrf_stated_cost_increase,
    is_complete_lrf26_clause,
    is_lrf_art14_publication_effective_clause,
    is_lrf_career_plan_clause,
    lrf_art14_schedule_compatible,
    lrf_art14a_clause_links_article,
    lrf_art26_budget_clause_links_grant,
    lrf_art26_nature_compatible_with_ldo,
)
from scripts.lean_handlers.common import (
    CategoryHandler,
    _check_ev_kind,
    _check_same_source,
    _escape_lean_str,
    _find_unique_ev,
    _fonte_trecho_lit,
    _validate_text_source_locator,
)

_LRF21_AGENTE_LEAN: dict[str, str] = {
    "chefe_executivo": ".chefeExecutivo",
    "mesa_legislativo": ".mesaLegislativo",
    "presidente_tribunal": ".presidenteTribunal",
    "chefe_ministerio_publico": ".chefeMinisterioPublico",
    "outro_orgao_art20": ".outroOrgaoArt20",
    "nao_qualificado": ".naoQualificado",
}
_LRF21_PAPEL_DATA_LEAN: dict[str, str] = {
    "sancao": ".sancao",
    "promulgacao": ".promulgacao",
    "edicao": ".edicao",
    "aprovacao": ".aprovacao",
    "publicacao": ".publicacao",
    "nao_comprovado": ".naoComprovado",
}


def _check_lrf_body_text_ev(
    ev: dict, anchor: dict, ctx: dict, item_id: str, label: str
) -> None:
    _check_ev_kind(ev, "texto_extraido", "", item_id)
    _validate_text_source_locator(ev, ctx, item_id, label)
    _check_same_source(anchor, ev, True, item_id)
    if int(anchor["fim"]) > int(ev["inicio"]):
        raise ValueError(
            f"Verified claim {item_id} {label} precedes {anchor.get('papel', 'formula_sancao')}"
        )


def _validate_plano_carreira_lrf(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    ev_sancao = _find_unique_ev(evidencias, "formula_sancao", item_id)
    ev_data = _find_unique_ev(evidencias, "data_norma", item_id)
    ev_clausula = _find_unique_ev(evidencias, "clausula_plano_carreira", item_id)
    parcela_evs = [ev for ev in evidencias if ev.get("papel") == "data_parcela"]

    base_tipo = payload.get("base_aumento_tipo")
    if base_tipo == "custo_declarado":
        ev_custo = _find_unique_ev(evidencias, "custo_declarado", item_id)
        expected_count = 4 + len(parcela_evs)
        if len(evidencias) != expected_count:
            raise ValueError(f"Verified claim {item_id} has unexpected evidence roles")
    elif base_tipo == "comparacao_predecessor":
        ev_nova = _find_unique_ev(evidencias, "remuneracao_nova", item_id)
        ev_ant = _find_unique_ev(evidencias, "remuneracao_anterior", item_id)
        ev_sancao_ant = _find_unique_ev(evidencias, "formula_sancao_anterior", item_id)
        ev_data_ant = _find_unique_ev(evidencias, "data_norma_anterior", item_id)
        expected_count = 7 + len(parcela_evs)
        if len(evidencias) != expected_count:
            raise ValueError(f"Verified claim {item_id} has unexpected evidence roles")
    else:
        raise ValueError(
            f"Verified claim {item_id} unsupported base_aumento_tipo {base_tipo!r}"
        )

    _check_ev_kind(ev_sancao, "texto_extraido", "", item_id)
    _check_ev_kind(ev_data, "catalogo_sapl", "/data", item_id)
    _validate_text_source_locator(ev_sancao, item, item_id, "formula_sancao")
    _check_same_source(ev_sancao, ev_data, False, item_id)
    _check_lrf_body_text_ev(
        ev_clausula, ev_sancao, item, item_id, "clausula_plano_carreira"
    )

    actor_role = decode_lrf_enacting_formula_actor(str(ev_sancao["trecho_exato"]))
    if actor_role is None:
        raise ValueError(
            f"Verified claim {item_id} formula_sancao {ev_sancao['trecho_exato']!r} lacks strict actor"
        )
    agente, papel_data = actor_role
    if payload.get("agente") != agente or payload.get("papel_data") != papel_data:
        raise ValueError(
            f"Verified claim {item_id} actor/date-role ({agente}, {papel_data}) mismatches payload"
        )

    data_ato = decode_sanction_date_strict(str(ev_data["trecho_exato"]))
    if data_ato is None or payload.get("data_ato") != data_ato:
        raise ValueError(
            f"Verified claim {item_id} data_ato={data_ato} mismatches payload {payload.get('data_ato')!r}"
        )
    if not is_lrf_career_plan_clause(str(ev_clausula["trecho_exato"])):
        raise ValueError(
            f"Verified claim {item_id} clausula_plano_carreira is not a valid career-plan clause"
        )

    m_exec = municipal_executive_mandate(data_ato // 10000)
    if (
        payload.get("mandato_executivo_inicio") != m_exec[0]
        or payload.get("mandato_executivo_fim") != m_exec[1]
    ):
        raise ValueError(
            f"Verified claim {item_id} mandato_executivo mismatches {m_exec}"
        )

    if agente == "chefe_executivo":
        m_titular: tuple[int, int] | None = m_exec
        if (
            payload.get("mandato_titular_inicio") != m_exec[0]
            or payload.get("mandato_titular_fim") != m_exec[1]
        ):
            raise ValueError(
                f"Verified claim {item_id} mandato_titular mismatches {m_exec}"
            )
    elif agente == "mesa_legislativo":
        m_titular = None
        if (
            payload.get("mandato_titular_inicio") is not None
            or payload.get("mandato_titular_fim") is not None
        ):
            raise ValueError(
                f"Verified claim {item_id} mesa_legislativo cannot assert unproved mandato_titular"
            )
    else:
        raise ValueError(f"Verified claim {item_id} unsupported agente {agente!r}")

    datas_parcelas: list[int] = []
    for ev_p in parcela_evs:
        _check_lrf_body_text_ev(ev_p, ev_sancao, item, item_id, "data_parcela")
        d_p = decode_lrf_installment_date_clause(str(ev_p["trecho_exato"]))
        if d_p is None:
            raise ValueError(
                f"Verified claim {item_id} invalid data_parcela {ev_p['trecho_exato']!r}"
            )
        datas_parcelas.append(d_p)
    if payload.get("datas_parcelas") != datas_parcelas:
        raise ValueError(
            f"Verified claim {item_id} datas_parcelas={datas_parcelas} mismatches payload {payload.get('datas_parcelas')!r}"
        )

    if base_tipo == "custo_declarado":
        _check_lrf_body_text_ev(ev_custo, ev_sancao, item, item_id, "custo_declarado")
        v_custo = decode_lrf_stated_cost_increase(str(ev_custo["trecho_exato"]))
        if v_custo is None or payload.get("valor_aumento") != v_custo:
            raise ValueError(
                f"Verified claim {item_id} custo_declarado={v_custo} mismatches payload {payload.get('valor_aumento')!r}"
            )
        comprova_aumento = v_custo > 0
    else:
        urn_alvo = str(item.get("urn_alvo") or "")
        if not urn_alvo or urn_alvo != str(payload.get("norma_anterior_urn") or ""):
            raise ValueError(
                f"Verified claim {item_id} predecessor urn_alvo={urn_alvo!r} mismatches payload {payload.get('norma_anterior_urn')!r}"
            )
        pred_ctx = {"urn_origem": urn_alvo}
        _check_ev_kind(ev_sancao_ant, "texto_extraido", "", item_id)
        _check_ev_kind(ev_data_ant, "catalogo_sapl", "/data", item_id)
        _validate_text_source_locator(
            ev_sancao_ant, pred_ctx, item_id, "formula_sancao_anterior"
        )
        _check_same_source(ev_sancao_ant, ev_data_ant, False, item_id)
        _check_lrf_body_text_ev(ev_nova, ev_sancao, item, item_id, "remuneracao_nova")
        _check_lrf_body_text_ev(
            ev_ant, ev_sancao_ant, pred_ctx, item_id, "remuneracao_anterior"
        )
        if str(ev_ant.get("urn") or "") == str(ev_nova.get("urn") or ""):
            raise ValueError(
                f"Verified claim {item_id} predecessor norm must differ from target norm"
            )
        if (
            decode_lrf_enacting_formula_actor(str(ev_sancao_ant["trecho_exato"]))
            is None
        ):
            raise ValueError(
                f"Verified claim {item_id} formula_sancao_anterior is not a strict enacting formula"
            )
        d_ant = decode_sanction_date_strict(str(ev_data_ant["trecho_exato"]))
        if (
            d_ant is None
            or d_ant >= data_ato
            or payload.get("data_norma_anterior") != d_ant
        ):
            raise ValueError(
                f"Verified claim {item_id} invalid predecessor date ({d_ant}, {data_ato})"
            )
        row_nova = decode_lrf_career_pay_entry(str(ev_nova["trecho_exato"]))
        row_ant = decode_lrf_career_pay_entry(str(ev_ant["trecho_exato"]))
        if row_nova is None or row_ant is None:
            raise ValueError(
                f"Verified claim {item_id} invalid career remuneration row ({row_ant}, {row_nova})"
            )
        id_nova, v_novo = row_nova
        id_ant, v_ant = row_ant
        expected_id = CareerPayIdentity(
            cargo=str(payload.get("cargo") or ""),
            nivel=str(payload.get("nivel") or ""),
            carga_horaria_semanal=int(payload.get("carga_horaria_semanal") or 0),
        )
        if id_nova != id_ant or id_nova != expected_id:
            raise ValueError(
                f"Verified claim {item_id} remuneration identity mismatch ({id_ant}, {id_nova}, {expected_id})"
            )
        if (
            payload.get("valor_anterior") != v_ant
            or payload.get("valor_novo") != v_novo
        ):
            raise ValueError(
                f"Verified claim {item_id} remuneration values ({v_ant}, {v_novo}) mismatch payload"
            )
        comprova_aumento = v_novo > v_ant

    verdict = evaluate_lrf_art21(
        data_ato=data_ato,
        papel_data=papel_data,
        agente=agente,
        escopo="plano_carreira",
        mandato_titular=m_titular,
        mandato_executivo=m_exec,
        datas_parcelas=datas_parcelas,
        comprova_aumento=comprova_aumento,
        titular_reeleito=bool(payload.get("titular_reeleito", False)),
    )
    if not verdict.any_violation:
        raise ValueError(
            f"Verified claim {item_id} does not violate LRF art. 21 ({data_ato}, {datas_parcelas})"
        )
    for key, actual in (
        ("viola_inciso_ii", verdict.viola_ii),
        ("viola_inciso_iii", verdict.viola_iii),
        ("viola_inciso_iv_a", verdict.viola_iv_a),
        ("viola_inciso_iv_b", verdict.viola_iv_b),
    ):
        if payload.get(key) is not actual:
            raise ValueError(
                f"Verified claim {item_id} {key}={payload.get(key)!r} mismatches verdict {actual!r}"
            )


def _validate_despesa_pessoal_lrf(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    escopo = payload.get("escopo")
    if escopo == "plano_carreira":
        _validate_plano_carreira_lrf(item, payload, evidencias, item_id)
        return
    if escopo not in (None, "subsidio_agente_politico"):
        raise ValueError(f"Verified claim {item_id} unsupported escopo {escopo!r}")

    ev_sancao = _find_unique_ev(evidencias, "formula_sancao", item_id)
    ev_data = _find_unique_ev(evidencias, "data_norma", item_id)
    ev_valor_novo = _find_unique_ev(evidencias, "valor_novo", item_id)
    ev_valor_ant = _find_unique_ev(evidencias, "valor_anterior", item_id)
    ev_data_ant = _find_unique_ev(evidencias, "data_norma_anterior", item_id)
    eff_evs = [ev for ev in evidencias if ev.get("papel") == "data_eficacia"]
    if len(eff_evs) > 1 or len(evidencias) != 5 + len(eff_evs):
        raise ValueError(f"Verified claim {item_id} has unexpected evidence roles")
    ev_eff = eff_evs[0] if eff_evs else None
    _check_ev_kind(ev_sancao, "texto_extraido", "", item_id)
    _check_ev_kind(ev_data, "catalogo_sapl", "/data", item_id)
    _check_ev_kind(ev_valor_novo, "texto_extraido", "", item_id)
    _check_ev_kind(ev_valor_ant, "texto_extraido", "", item_id)
    _check_ev_kind(ev_data_ant, "catalogo_sapl", "/data", item_id)
    _check_same_source(ev_sancao, ev_data, False, item_id)
    _check_same_source(ev_sancao, ev_valor_novo, True, item_id)
    _check_same_source(ev_valor_ant, ev_data_ant, False, item_id)
    if str(ev_valor_ant.get("urn") or "") == str(ev_valor_novo.get("urn") or ""):
        raise ValueError(
            f"Verified claim {item_id} baseline norm must differ from target norm"
        )
    if not is_sanction_formula_strict(str(ev_sancao["trecho_exato"])):
        raise ValueError(
            f"Verified claim {item_id} formula_sancao {ev_sancao['trecho_exato']!r} is not a strict sanction formula"
        )
    d_sancao = decode_sanction_date_strict(str(ev_data["trecho_exato"]))
    d_ant = decode_sanction_date_strict(str(ev_data_ant["trecho_exato"]))
    v_novo = decode_brl_value_strict(str(ev_valor_novo["trecho_exato"]))
    v_ant = decode_brl_value_strict(str(ev_valor_ant["trecho_exato"]))
    if d_sancao is None or d_ant is None or d_ant >= d_sancao:
        raise ValueError(
            f"Verified claim {item_id} invalid/non-earlier baseline date ({d_ant}, {d_sancao})"
        )
    if v_novo is None or v_ant is None:
        raise ValueError(
            f"Verified claim {item_id} invalid BRL value ({v_ant}, {v_novo})"
        )
    if ev_eff is not None:
        _check_ev_kind(ev_eff, "texto_extraido", "", item_id)
        _check_same_source(ev_sancao, ev_eff, True, item_id)
        d_eff = decode_written_date_dia_strict(str(ev_eff["trecho_exato"]))
        if d_eff is None:
            raise ValueError(
                f"Verified claim {item_id} invalid data_eficacia {ev_eff['trecho_exato']!r}"
            )
    else:
        d_eff = 0
    for key, actual in (
        ("data_sancao", d_sancao),
        ("data_norma_anterior", d_ant),
        ("data_eficacia", d_eff),
        ("valor_anterior", v_ant),
        ("valor_novo", v_novo),
    ):
        expected = payload.get(key)
        if type(expected) is not int or expected != actual:
            raise ValueError(
                f"Verified claim {item_id} {key}={actual} does not match payload {expected!r}"
            )
    viola_ii, viola_iii = violates_lrf_art21(d_sancao, d_eff, v_ant, v_novo)
    if not (viola_ii or viola_iii):
        raise ValueError(
            f"Verified claim {item_id} does not violate LRF art. 21 ({d_sancao}, {d_eff}, {v_ant}, {v_novo})"
        )


def _render_verified_plano_carreira_lrf(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
) -> None:
    item_id = item["id"]
    ev_sancao = _find_unique_ev(evidencias, "formula_sancao", item_id)
    ev_data = _find_unique_ev(evidencias, "data_norma", item_id)
    ev_clausula = _find_unique_ev(evidencias, "clausula_plano_carreira", item_id)
    parcela_evs = [ev for ev in evidencias if ev.get("papel") == "data_parcela"]

    lines.append(
        f"def {thm}_sancao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_sancao)}"
    )
    lines.append(
        f"def {thm}_data : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_data)}"
    )
    lines.append(
        f"def {thm}_clausula : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_clausula)}"
    )
    parcela_names: list[str] = []
    for idx, ev_p in enumerate(parcela_evs, start=1):
        pname = f"{thm}_parcela_{idx}"
        parcela_names.append(pname)
        lines.append(
            f"def {pname} : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_p)}"
        )
    parcelas_ev_lit = f"[{', '.join(parcela_names)}]"
    datas_parcelas_lit = (
        f"[{', '.join(str(int(d)) for d in payload['datas_parcelas'])}]"
    )

    if payload["base_aumento_tipo"] == "custo_declarado":
        ev_custo = _find_unique_ev(evidencias, "custo_declarado", item_id)
        lines.append(
            f"def {thm}_custo : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_custo)}"
        )
        aumento_arg = f"(.custoDeclarado {thm}_custo {int(payload['valor_aumento'])})"
    else:
        ev_nova = _find_unique_ev(evidencias, "remuneracao_nova", item_id)
        ev_ant = _find_unique_ev(evidencias, "remuneracao_anterior", item_id)
        ev_sancao_ant = _find_unique_ev(evidencias, "formula_sancao_anterior", item_id)
        ev_data_ant = _find_unique_ev(evidencias, "data_norma_anterior", item_id)
        lines.append(
            f"def {thm}_remun_nova : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_nova)}"
        )
        lines.append(
            f"def {thm}_remun_ant : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_ant)}"
        )
        lines.append(
            f"def {thm}_sancao_ant : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_sancao_ant)}"
        )
        lines.append(
            f"def {thm}_data_ant : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_data_ant)}"
        )
        ident_lit = (
            f'{{ cargoOuCarreira := "{_escape_lean_str(str(payload["cargo"]))}", '
            f'nivelOuReferencia := "{_escape_lean_str(str(payload["nivel"]))}", '
            f"cargaHorariaSemanal := {int(payload['carga_horaria_semanal'])} }}"
        )
        aumento_arg = (
            f"(.comparacaoPredecessor {thm}_remun_nova {thm}_remun_ant "
            f"{thm}_sancao_ant {thm}_data_ant {int(payload['data_norma_anterior'])} "
            f"{ident_lit} {int(payload['valor_anterior'])} {int(payload['valor_novo'])})"
        )

    reeleito_lit = "true" if payload.get("titular_reeleito", False) else "false"
    m_exec_lit = (
        f"{{ inicioMandato := {int(payload['mandato_executivo_inicio'])}, "
        f"fimMandato := {int(payload['mandato_executivo_fim'])}, "
        f"titularReeleito := {reeleito_lit} }}"
    )
    if payload.get("mandato_titular_inicio") is not None:
        m_tit_lit = (
            f"(some {{ inicioMandato := {int(payload['mandato_titular_inicio'])}, "
            f"fimMandato := {int(payload['mandato_titular_fim'])}, "
            f"titularReeleito := {reeleito_lit} }})"
        )
    else:
        m_tit_lit = "none"

    agente_lit = _LRF21_AGENTE_LEAN[str(payload["agente"])]
    papel_lit = _LRF21_PAPEL_DATA_LEAN[str(payload["papel_data"])]
    v_ii_lit = "true" if payload.get("viola_inciso_ii") else "false"
    v_iii_lit = "true" if payload.get("viola_inciso_iii") else "false"
    v_iva_lit = "true" if payload.get("viola_inciso_iv_a") else "false"
    v_ivb_lit = "true" if payload.get("viola_inciso_iv_b") else "false"
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.PlanoCarreiraPeriodoEleitoralLrfConfere "
        f"{thm}_sancao {thm}_data {thm}_clausula {parcelas_ev_lit} {aumento_arg} "
        f"{agente_lit} {papel_lit} {int(payload['data_ato'])} "
        f"{m_tit_lit} {m_exec_lit} {datas_parcelas_lit} "
        f"{v_ii_lit} {v_iii_lit} {v_iva_lit} {v_ivb_lit} := by decide +kernel"
    )


def _render_verified_despesa_pessoal_lrf(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    if payload.get("escopo") == "plano_carreira":
        _render_verified_plano_carreira_lrf(lines, item, thm, payload, evidencias)
        return
    ev_sancao = _find_unique_ev(evidencias, "formula_sancao", item["id"])
    ev_data = _find_unique_ev(evidencias, "data_norma", item["id"])
    ev_valor_novo = _find_unique_ev(evidencias, "valor_novo", item["id"])
    ev_valor_ant = _find_unique_ev(evidencias, "valor_anterior", item["id"])
    ev_data_ant = _find_unique_ev(evidencias, "data_norma_anterior", item["id"])
    eff_evs = [ev for ev in evidencias if ev.get("papel") == "data_eficacia"]
    lines.append(
        f"def {thm}_sancao : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_sancao)}"
    )
    lines.append(
        f"def {thm}_data : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_data)}"
    )
    lines.append(
        f"def {thm}_valor_novo : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_valor_novo)}"
    )
    lines.append(
        f"def {thm}_valor_ant : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_valor_ant)}"
    )
    lines.append(
        f"def {thm}_data_ant : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(ev_data_ant)}"
    )
    if eff_evs:
        lines.append(
            f"def {thm}_eficacia : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(eff_evs[0])}"
        )
        eff_arg = f"(some {thm}_eficacia)"
    else:
        eff_arg = "none"
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.DespesaPessoalPeriodoEleitoralLrfConfere "
        f"{thm}_sancao {thm}_data {thm}_valor_novo {thm}_valor_ant {thm}_data_ant {eff_arg} "
        f"{int(payload['data_sancao'])} {int(payload['data_norma_anterior'])} "
        f"{int(payload['data_eficacia'])} "
        f"{int(payload['valor_anterior'])} {int(payload['valor_novo'])} := by decide +kernel"
    )


def _render_unverified_despesa_pessoal_lrf(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    if payload.get("escopo") == "plano_carreira":
        reeleito_lit = "true" if payload.get("titular_reeleito", False) else "false"
        m_exec_lit = (
            f"(some {{ inicioMandato := {int(payload['mandato_executivo_inicio'])}, "
            f"fimMandato := {int(payload['mandato_executivo_fim'])}, "
            f"titularReeleito := {reeleito_lit} }})"
        )
        m_tit_lit = (
            f"(some {{ inicioMandato := {int(payload['mandato_titular_inicio'])}, "
            f"fimMandato := {int(payload['mandato_titular_fim'])}, "
            f"titularReeleito := {reeleito_lit} }})"
            if payload.get("mandato_titular_inicio") is not None
            else "none"
        )
        parcelas_lit = (
            f"[{', '.join(str(int(d)) for d in payload.get('datas_parcelas', []))}]"
        )
        if payload.get("base_aumento_tipo") == "custo_declarado":
            base_lit = f"(.custoDeclarado {int(payload['valor_aumento'])})"
        else:
            ident_lit = (
                f'{{ cargoOuCarreira := "{_escape_lean_str(str(payload["cargo"]))}", '
                f'nivelOuReferencia := "{_escape_lean_str(str(payload["nivel"]))}", '
                f"cargaHorariaSemanal := {int(payload['carga_horaria_semanal'])} }}"
            )
            base_lit = (
                f"(.comparacaoRemuneratoria {ident_lit} {ident_lit} true "
                f"{int(payload['valor_anterior'])} {int(payload['valor_novo'])})"
            )
        agente_lit = _LRF21_AGENTE_LEAN[str(payload["agente"])]
        papel_lit = _LRF21_PAPEL_DATA_LEAN[str(payload["papel_data"])]
        return (
            f"BrLaw.Regras.violaLrfArt21 "
            f"{{ dataAto := {int(payload['data_ato'])}, "
            f"papelData := {papel_lit}, "
            f"agente := {agente_lit}, "
            f"escopo := .planoCarreira, "
            f"mandatoTitular := {m_tit_lit}, "
            f"mandatoExecutivo := {m_exec_lit}, "
            f"datasParcelas := {parcelas_lit}, "
            f"baseAumento := {base_lit} }} = true"
        )

    data_sancao = int(payload["data_sancao"])
    data_eficacia = int(payload["data_eficacia"])
    m_ini, m_fim = municipal_executive_mandate(data_sancao // 10000)
    m_lit = f"(some {{ inicioMandato := {m_ini}, fimMandato := {m_fim} }})"
    parcelas_lit = f"[{data_eficacia}]" if data_eficacia > 0 else "[]"
    cargo_lit = _escape_lean_str(str(payload.get("cargo") or "agente_politico"))
    return (
        f"BrLaw.Regras.violaLrfArt21 "
        f"{{ dataAto := {data_sancao}, "
        f"papelData := .sancao, "
        f"agente := .chefeExecutivo, "
        f"escopo := .subsidioAgentePolitico, "
        f"mandatoTitular := {m_lit}, "
        f"mandatoExecutivo := {m_lit}, "
        f"datasParcelas := {parcelas_lit}, "
        f'baseAumento := .comparacaoSubsidioPolitico "{cargo_lit}" "{cargo_lit}" true '
        f"{int(payload['valor_anterior'])} {int(payload['valor_novo'])} }} = true"
    )


_ART44_ROLES = (
    "formula_sancao",
    "data_norma",
    "receita_alienacao",
    "destino_despesa_corrente",
)


def _validate_receita_alienacao_lrf(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != len(_ART44_ROLES):
        raise ValueError(f"Verified claim {item_id} has unexpected evidence roles")
    sancao, data, receita, destino = (
        _find_unique_ev(evidencias, role, item_id) for role in _ART44_ROLES
    )
    _check_ev_kind(data, "catalogo_sapl", "/data", item_id)
    _check_same_source(sancao, data, False, item_id)
    if data["snapshot"] != f"catalog.json?source_id={data['source_id']}":
        raise ValueError(f"Verified claim {item_id} has a noncanonical catalog locator")
    for ev in (sancao, receita, destino):
        _check_ev_kind(ev, "texto_extraido", "", item_id)
        _validate_text_source_locator(ev, item, item_id, ev["papel"])
        _check_same_source(sancao, ev, True, item_id)
    if (
        sancao["fim"] > receita["inicio"]
        or receita["fim"] != destino["inicio"]
        or receita["linha_fim"] != destino["linha_inicio"]
        or destino["fim"] - receita["inicio"] > 512
        or destino["trecho_exato"][0] not in " \t\r\n\xa0"
    ):
        raise ValueError(f"Verified claim {item_id} has disconnected art. 44 quotes")
    date = decode_sanction_date_strict(data["trecho_exato"])
    decoded = decode_lrf_art44_clauses(receita["trecho_exato"], destino["trecho_exato"])
    if (
        not is_sanction_formula_strict(sancao["trecho_exato"])
        or date is None
        or date < LRF_EFFECTIVE_DATE
        or decoded is None
    ):
        raise ValueError(
            f"Verified claim {item_id} does not establish an art. 44 earmark"
        )
    article, link, value = decoded
    if type(item.get("artigo")) is not int or item["artigo"] != article:
        raise ValueError(f"Verified claim {item_id} has the wrong art. 44 article")
    expected = {"data_sancao": date, "vinculo": link, "valor_vinculo": value}
    if payload.keys() != expected.keys() or any(
        type(payload[key]) is not type(actual) or payload[key] != actual
        for key, actual in expected.items()
    ):
        raise ValueError(
            f"Verified claim {item_id} art. 44 payload must match {expected!r}"
        )


def _render_verified_receita_alienacao_lrf(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    args = []
    for role in _ART44_ROLES:
        name = f"{thm}_{role}"
        lines.append(
            f"def {name} : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel[role])}"
        )
        args.append(name)
    value = payload["valor_vinculo"]
    link = {
        "direto": ".direto",
        "valor": f"(.valor {value})",
        "fonte": f'(.fonte "{value}")',
    }
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.ReceitaAlienacaoDespesaCorrenteLrfConfere "
        f"{' '.join(args)} {payload['data_sancao']} {item['artigo']} "
        f"{link[payload['vinculo']]} := by decide +kernel"
    )


def _render_unverified_receita_alienacao_lrf(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    return (
        f"BrLaw.Regras.violaLrfArt44 ⟨{int(payload['data_sancao'])}, "
        "true, .despesaCorrente⟩ = true"
    )


_ART14_VIA_LEAN = {
    "inciso_i": ".incisoI",
    "inciso_ii": ".incisoII",
    "incisos_i_e_ii": ".incisosIeII",
    "nao_especificada": ".naoEspecificada",
}

_ART14A_TIPO_PRAZO_LEAN = {
    "vigencia_beneficio": ".vigenciaBeneficio",
    "diferimento_tributario": ".diferimentoTributario",
    "parcelamento_pagamento": ".parcelamentoPagamento",
}


def _validate_beneficio_fiscal_lrf_art14(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    sancao = _find_unique_ev(evidencias, "formula_sancao", item_id)
    data = _find_unique_ev(evidencias, "data_norma", item_id)
    beneficio = _find_unique_ev(evidencias, "beneficio_tributario", item_id)
    contradicao_ev = _find_unique_ev(evidencias, "contradicao_art14", item_id)

    ini_evs = [ev for ev in evidencias if ev.get("papel") == "data_inicio_beneficio"]
    pub_evs = [ev for ev in evidencias if ev.get("papel") == "data_publicacao"]
    comp_evs = [ev for ev in evidencias if ev.get("papel") == "data_compensacao"]
    if (
        len(ini_evs) > 1
        or len(pub_evs) > 1
        or len(comp_evs) > 1
        or len(evidencias) != 4 + len(ini_evs) + len(pub_evs) + len(comp_evs)
    ):
        raise ValueError(
            f"Verified claim {item_id} has unexpected art. 14 evidence roles"
        )

    ev_ini = ini_evs[0] if ini_evs else None
    ev_pub = pub_evs[0] if pub_evs else None
    ev_comp = comp_evs[0] if comp_evs else None

    _check_ev_kind(data, "catalogo_sapl", "/data", item_id)
    _check_same_source(sancao, data, False, item_id)
    if data["snapshot"] != f"catalog.json?source_id={data['source_id']}":
        raise ValueError(f"Verified claim {item_id} has a noncanonical catalog locator")

    for ev in (sancao, beneficio, contradicao_ev, ev_ini, ev_comp):
        if ev is None:
            continue
        _check_ev_kind(ev, "texto_extraido", "", item_id)
        _validate_text_source_locator(ev, item, item_id, ev["papel"])
        _check_same_source(sancao, ev, True, item_id)
        if ev is not sancao and int(sancao["fim"]) > int(ev["inicio"]):
            raise ValueError(
                f"Verified claim {item_id} {ev['papel']} precedes sanction formula"
            )

    if ev_pub is not None:
        _check_ev_kind(ev_pub, "catalogo_sapl", "/data_publicacao", item_id)
        if (
            ev_pub["sha256"] != data["sha256"]
            or ev_pub["urn"] != data["urn"]
            or ev_pub["snapshot"] != data["snapshot"]
            or ev_pub["source_id"] != data["source_id"]
        ):
            raise ValueError(
                f"Verified claim {item_id} data_publicacao does not share catalog source with data_norma"
            )

    date = decode_sanction_date_strict(str(data["trecho_exato"]))
    article = decode_lrf_art14_benefit_clause(str(beneficio["trecho_exato"]))
    if (
        not is_sanction_formula_strict(str(sancao["trecho_exato"]))
        or date is None
        or date < LRF_EFFECTIVE_DATE
        or article is None
    ):
        raise ValueError(
            f"Verified claim {item_id} does not establish an LRF art. 14 tax benefit"
        )
    if type(item.get("artigo")) is not int or item["artigo"] != article:
        raise ValueError(f"Verified claim {item_id} has the wrong art. 14 article")

    kind = payload.get("contradicao")
    via = payload.get("via")
    if kind == "dispensa_expressa_art14":
        if (
            via != "nao_especificada"
            or ev_ini is not None
            or ev_pub is not None
            or ev_comp is not None
            or not decode_lrf_art14_waiver_clause(str(contradicao_ev["trecho_exato"]))
        ):
            raise ValueError(
                f"Verified claim {item_id} does not establish an explicit art. 14 waiver"
            )
        expected = {
            "data_sancao": date,
            "via": "nao_especificada",
            "contradicao": "dispensa_expressa_art14",
        }
    elif kind == "vigencia_anterior_compensacao_inciso_ii":
        decoded_via = decode_lrf_art14_route_clause(str(contradicao_ev["trecho_exato"]))
        if (
            via != "inciso_ii"
            or decoded_via != "inciso_ii"
            or ev_ini is None
            or ev_comp is None
            or ev_pub is not None
        ):
            raise ValueError(
                f"Verified claim {item_id} does not establish exclusive route II timing contradiction"
            )
        start_date = decode_lrf_art14_start_date_clause(str(ev_ini["trecho_exato"]))
        comp_date = decode_lrf_art14_compensation_date_clause(
            str(ev_comp["trecho_exato"])
        )
        if start_date is None or comp_date is None or not (start_date < comp_date):
            raise ValueError(
                f"Verified claim {item_id} start_date={start_date} is not earlier than comp_date={comp_date}"
            )
        expected = {
            "data_sancao": date,
            "via": "inciso_ii",
            "contradicao": "vigencia_anterior_compensacao_inciso_ii",
            "data_inicio": start_date,
            "data_compensacao": comp_date,
        }
    elif kind == "cronograma_exercicios_incorreto":
        sched = decode_lrf_art14_schedule_clause(str(contradicao_ev["trecho_exato"]))
        if (
            via != "nao_especificada"
            or ev_comp is not None
            or ev_ini is None
            or sched is None
        ):
            raise ValueError(
                f"Verified claim {item_id} does not establish an art. 14 impact schedule"
            )
        if ev_pub is None:
            start_date = decode_lrf_art14_start_date_clause(str(ev_ini["trecho_exato"]))
        else:
            if not is_lrf_art14_publication_effective_clause(
                str(ev_ini["trecho_exato"])
            ):
                raise ValueError(
                    f"Verified claim {item_id} data_inicio_beneficio is not a publication-effective clause"
                )
            start_date = decode_catalog_date_field_strict(
                "data_publicacao", str(ev_pub["trecho_exato"])
            )
        y1, y2, y3 = sched
        if start_date is None or lrf_art14_schedule_compatible(start_date, y1, y2, y3):
            raise ValueError(
                f"Verified claim {item_id} schedule {(y1, y2, y3)} is compatible with {start_date}"
            )
        expected = {
            "data_sancao": date,
            "via": "nao_especificada",
            "contradicao": "cronograma_exercicios_incorreto",
            "data_inicio": start_date,
            "ano1": y1,
            "ano2": y2,
            "ano3": y3,
        }
    else:
        raise ValueError(
            f"Verified claim {item_id} has unknown art. 14 contradicao {kind!r}"
        )

    if payload.keys() != expected.keys() or any(
        type(payload[key]) is not type(actual) or payload[key] != actual
        for key, actual in expected.items()
    ):
        raise ValueError(
            f"Verified claim {item_id} art. 14 payload must match {expected!r}"
        )


def _art14_contradicao_lean(payload: dict) -> str:
    kind = payload["contradicao"]
    if kind == "dispensa_expressa_art14":
        return ".dispensaExpressaArt14"
    if kind == "vigencia_anterior_compensacao_inciso_ii":
        return (
            f"(.vigenciaAnteriorCompensacaoIncisoII "
            f"{int(payload['data_inicio'])} {int(payload['data_compensacao'])})"
        )
    if kind == "cronograma_exercicios_incorreto":
        return (
            f"(.cronogramaExerciciosIncorreto {int(payload['data_inicio'])} "
            f"{int(payload['ano1'])} {int(payload['ano2'])} {int(payload['ano3'])})"
        )
    raise ValueError(f"Unsupported art. 14 contradicao: {kind!r}")


def _render_verified_beneficio_fiscal_lrf_art14(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    req_roles = (
        "formula_sancao",
        "data_norma",
        "beneficio_tributario",
        "contradicao_art14",
    )
    req_args = []
    for role in req_roles:
        name = f"{thm}_{role}"
        lines.append(
            f"def {name} : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel[role])}"
        )
        req_args.append(name)
    opt_args = []
    for role in ("data_inicio_beneficio", "data_publicacao", "data_compensacao"):
        if role in by_papel:
            name = f"{thm}_{role}"
            lines.append(
                f"def {name} : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel[role])}"
            )
            opt_args.append(f"(some {name})")
        else:
            opt_args.append("none")
    via_lean = _ART14_VIA_LEAN[payload["via"]]
    contr_lean = _art14_contradicao_lean(payload)
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.BeneficioFiscalLrfArt14Confere "
        f"{' '.join(req_args)} {' '.join(opt_args)} "
        f"{int(payload['data_sancao'])} {int(item['artigo'])} "
        f"{via_lean} {contr_lean} := by decide +kernel"
    )


def _render_unverified_beneficio_fiscal_lrf_art14(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    via_lean = _ART14_VIA_LEAN[payload["via"]]
    contr_lean = _art14_contradicao_lean(payload)
    return (
        f"BrLaw.Regras.violaLrfArt14 "
        f"⟨{int(payload['data_sancao'])}, .beneficioTributarioComRenuncia, .nenhuma, "
        f"{via_lean}, {contr_lean}⟩ = true"
    )


_ART14A_ROLES = (
    "formula_sancao",
    "data_norma",
    "beneficio_tributario",
    "beneficiario_pj",
    "prazo_beneficio",
)


def _validate_beneficio_pj_longo_prazo_lrf_art14a(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    if len(evidencias) != len(_ART14A_ROLES):
        raise ValueError(
            f"Verified claim {item_id} has unexpected art. 14-A evidence roles"
        )
    sancao, data, beneficio, beneficiario, prazo = (
        _find_unique_ev(evidencias, role, item_id) for role in _ART14A_ROLES
    )
    _check_ev_kind(data, "catalogo_sapl", "/data", item_id)
    _check_same_source(sancao, data, False, item_id)
    if data["snapshot"] != f"catalog.json?source_id={data['source_id']}":
        raise ValueError(f"Verified claim {item_id} has a noncanonical catalog locator")
    for ev in (sancao, beneficio, beneficiario, prazo):
        _check_ev_kind(ev, "texto_extraido", "", item_id)
        _validate_text_source_locator(ev, item, item_id, ev["papel"])
        _check_same_source(sancao, ev, True, item_id)
        if ev is not sancao and int(sancao["fim"]) > int(ev["inicio"]):
            raise ValueError(
                f"Verified claim {item_id} {ev['papel']} precedes sanction formula"
            )
    date = decode_sanction_date_strict(str(data["trecho_exato"]))
    article = decode_lrf_art14_benefit_clause(str(beneficio["trecho_exato"]))
    benef = decode_lrf_art14a_beneficiary_clause(str(beneficiario["trecho_exato"]))
    dur = decode_lrf_art14a_duration_clause(str(prazo["trecho_exato"]))
    if (
        not is_sanction_formula_strict(str(sancao["trecho_exato"]))
        or date is None
        or date < LC224_EFFECTIVE_DATE
        or article is None
        or benef != "pessoa_juridica"
        or dur is None
    ):
        raise ValueError(
            f"Verified claim {item_id} does not establish an LRF art. 14-A corporate benefit"
        )
    if not lrf_art14a_clause_links_article(article, beneficio, beneficiario):
        raise ValueError(
            f"Verified claim {item_id} beneficiario_pj is not linked to benefit article {article}"
        )
    if not lrf_art14a_clause_links_article(article, beneficio, prazo):
        raise ValueError(
            f"Verified claim {item_id} prazo_beneficio is not linked to benefit article {article}"
        )
    tipo_prazo, prazo_meses = dur
    if (
        tipo_prazo not in ("vigencia_beneficio", "diferimento_tributario")
        or prazo_meses <= 60
    ):
        raise ValueError(
            f"Verified claim {item_id} duration {(tipo_prazo, prazo_meses)} does not exceed 60 months"
        )
    if type(item.get("artigo")) is not int or item["artigo"] != article:
        raise ValueError(f"Verified claim {item_id} has the wrong art. 14-A article")
    expected = {
        "data_sancao": date,
        "tipo_prazo": tipo_prazo,
        "prazo_meses": prazo_meses,
    }
    if payload.keys() != expected.keys() or any(
        type(payload[key]) is not type(actual) or payload[key] != actual
        for key, actual in expected.items()
    ):
        raise ValueError(
            f"Verified claim {item_id} art. 14-A payload must match {expected!r}"
        )


def _render_verified_beneficio_pj_longo_prazo_lrf_art14a(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    args = []
    for role in _ART14A_ROLES:
        name = f"{thm}_{role}"
        lines.append(
            f"def {name} : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel[role])}"
        )
        args.append(name)
    tipo_lean = _ART14A_TIPO_PRAZO_LEAN[payload["tipo_prazo"]]
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.BeneficioPjLongoPrazoLrfArt14AConfere "
        f"{' '.join(args)} {int(payload['data_sancao'])} {int(item['artigo'])} "
        f"{tipo_lean} {int(payload['prazo_meses'])} := by decide +kernel"
    )


def _render_unverified_beneficio_pj_longo_prazo_lrf_art14a(
    lines: list[str], item: dict, thm: str, payload: dict
) -> str:
    tipo_lean = _ART14A_TIPO_PRAZO_LEAN[payload["tipo_prazo"]]
    return (
        f"BrLaw.Regras.violaLrfArt14A "
        f"⟨{int(payload['data_sancao'])}, .beneficioTributarioComRenuncia, .nenhuma, "
        f".pessoaJuridica, {tipo_lean}, {int(payload['prazo_meses'])}, .nenhuma⟩ = true"
    )


_ART26_NATUREZA_LEAN: dict[str, str] = {
    "subvencao_ou_auxilio_privado": ".subvencaoOuAuxilioPrivado",
    "cobertura_deficit_ou_necessidade": ".coberturaDeficitOuNecessidade",
    "emprestimo_ou_financiamento": ".emprestimoOuFinanciamento",
    "participacao_capital": ".participacaoCapital",
}
_ART26_BENEFICIARIO_LEAN: dict[str, str] = {
    "entidade_privada": ".entidadePrivada",
    "pessoa_fisica": ".pessoaFisica",
}
_ART26_FINALIDADE_LEAN: dict[str, str] = {
    "saude": ".saude",
    "educacao": ".educacao",
    "assistencia_social": ".assistenciaSocial",
    "esporte": ".esporte",
    "cultura": ".cultura",
    "agricultura": ".agricultura",
    "habitacao": ".habitacao",
    "saneamento": ".saneamento",
    "eventos_festivos": ".eventosFestivos",
    "infraestrutura_viaria": ".infraestruturaViaria",
}
_ART26_COMMON_ROLES = (
    "formula_sancao",
    "data_norma",
    "concessao_subvencao",
    "formula_sancao_referencia",
    "data_norma_referencia",
    "exercicio_referencia",
)


def _art26_alvo_lean(alvo: str) -> str:
    if alvo == "entidade_com_fins_lucrativos":
        return ".entidadeComFinsLucrativos"
    if alvo.startswith("finalidade:"):
        fin = alvo.split(":", 1)[1]
        if fin in _ART26_FINALIDADE_LEAN:
            return f"(.finalidadeVedada {_ART26_FINALIDADE_LEAN[fin]})"
    raise ValueError(f"Unsupported art. 26 LDO alvo: {alvo!r}")


def _art26_contradicao_lean(payload: dict) -> str:
    kind = payload["contradicao"]
    ex_ref = int(payload["exercicio_referencia"])
    if kind == "teto_valor_ldo_excedido":
        return f"(.tetoValorLdoExcedido {ex_ref} {int(payload['teto_ldo_centavos'])})"
    if kind == "vedacao_expressa_ldo":
        return (
            f"(.vedacaoExpressaLdo {ex_ref} "
            f"{_art26_alvo_lean(str(payload['alvo_ato']))} "
            f"{_art26_alvo_lean(str(payload['alvo_vedado_ldo']))})"
        )
    if kind == "dotacao_beneficiario_divergente":
        chave_ato = _escape_lean_str(str(payload["chave_dotacao_ato"]))
        chave_orc = _escape_lean_str(str(payload["chave_dotacao_orcamento"]))
        raiz_ato = _escape_lean_str(str(payload["raiz_cnpj_ato"]))
        raiz_orc = _escape_lean_str(str(payload["raiz_cnpj_orcamento"]))
        excl = "true" if payload["vinculacao_exclusiva"] else "false"
        return (
            f'(.dotacaoBeneficiarioDivergente {ex_ref} "{chave_ato}" "{chave_orc}" '
            f'"{raiz_ato}" "{raiz_orc}" {excl})'
        )
    if kind == "dotacao_finalidade_divergente":
        chave_ato = _escape_lean_str(str(payload["chave_dotacao_ato"]))
        chave_orc = _escape_lean_str(str(payload["chave_dotacao_orcamento"]))
        fin_ato = _ART26_FINALIDADE_LEAN[str(payload["finalidade_ato"])]
        fin_orc = _ART26_FINALIDADE_LEAN[str(payload["finalidade_orcamento"])]
        excl = "true" if payload["vinculacao_exclusiva"] else "false"
        return (
            f'(.dotacaoFinalidadeDivergente {ex_ref} "{chave_ato}" "{chave_orc}" '
            f"{fin_ato} {fin_orc} {excl})"
        )
    raise ValueError(f"Unsupported art. 26 contradicao: {kind!r}")


def _validate_subvencao_lrf_art26(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
    kind = payload.get("contradicao")
    is_ldo = kind in ("vedacao_expressa_ldo", "teto_valor_ldo_excedido")
    is_budget = kind in (
        "dotacao_beneficiario_divergente",
        "dotacao_finalidade_divergente",
    )
    if not (is_ldo or is_budget):
        raise ValueError(
            f"Verified claim {item_id} has unknown art. 26 contradicao {kind!r}"
        )
    expected_roles = (
        (*_ART26_COMMON_ROLES, "clausula_ldo")
        if is_ldo
        else (*_ART26_COMMON_ROLES, "dotacao_citada_ato", "dotacao_orcamento")
    )
    if len(evidencias) != len(expected_roles):
        raise ValueError(
            f"Verified claim {item_id} has unexpected art. 26 evidence roles"
        )
    by_role = {
        role: _find_unique_ev(evidencias, role, item_id) for role in expected_roles
    }

    sancao = by_role["formula_sancao"]
    data = by_role["data_norma"]
    concessao = by_role["concessao_subvencao"]
    sancao_ref = by_role["formula_sancao_referencia"]
    data_ref = by_role["data_norma_referencia"]
    ex_ref_ev = by_role["exercicio_referencia"]
    norma_ref = by_role["clausula_ldo"] if is_ldo else by_role["dotacao_orcamento"]
    dot_ato = None if is_ldo else by_role["dotacao_citada_ato"]

    _check_ev_kind(data, "catalogo_sapl", "/data", item_id)
    _check_same_source(sancao, data, False, item_id)
    if data["snapshot"] != f"catalog.json?source_id={data['source_id']}":
        raise ValueError(f"Verified claim {item_id} has a noncanonical catalog locator")

    _check_ev_kind(sancao, "texto_extraido", "", item_id)
    _validate_text_source_locator(sancao, item, item_id, "formula_sancao")
    _check_lrf_body_text_ev(concessao, sancao, item, item_id, "concessao_subvencao")
    if dot_ato is not None:
        _check_lrf_body_text_ev(dot_ato, sancao, item, item_id, "dotacao_citada_ato")

    urn_alvo = str(item.get("urn_alvo") or "")
    if not urn_alvo or urn_alvo == str(item.get("urn_origem") or ""):
        raise ValueError(f"Verified claim {item_id} missing distinct urn_alvo")
    ref_ctx = {"urn_origem": urn_alvo}
    _check_ev_kind(data_ref, "catalogo_sapl", "/data", item_id)
    _check_same_source(sancao_ref, data_ref, False, item_id)
    if data_ref["snapshot"] != f"catalog.json?source_id={data_ref['source_id']}":
        raise ValueError(
            f"Verified claim {item_id} has a noncanonical reference catalog locator"
        )
    if data_ref["urn"] == data["urn"]:
        raise ValueError(
            f"Verified claim {item_id} reference norm matches granting norm"
        )
    _check_ev_kind(sancao_ref, "texto_extraido", "", item_id)
    _validate_text_source_locator(
        sancao_ref, ref_ctx, item_id, "formula_sancao_referencia"
    )
    _check_ev_kind(ex_ref_ev, "texto_extraido", "", item_id)
    _validate_text_source_locator(ex_ref_ev, ref_ctx, item_id, "exercicio_referencia")
    _check_same_source(sancao_ref, ex_ref_ev, True, item_id)
    _check_lrf_body_text_ev(norma_ref, sancao_ref, ref_ctx, item_id, norma_ref["papel"])

    date_ato = decode_sanction_date_strict(str(data["trecho_exato"]))
    date_ref = decode_sanction_date_strict(str(data_ref["trecho_exato"]))
    conc = decode_lrf_art26_grant_clause(str(concessao["trecho_exato"]))
    if (
        not is_sanction_formula_strict(str(sancao["trecho_exato"]))
        or not is_sanction_formula_strict(str(sancao_ref["trecho_exato"]))
        or date_ato is None
        or date_ato < LRF_EFFECTIVE_DATE
        or date_ref is None
        or date_ref > date_ato
        or conc is None
        or conc.natureza not in _ART26_NATUREZA_LEAN
        or conc.beneficiario not in _ART26_BENEFICIARIO_LEAN
    ):
        raise ValueError(
            f"Verified claim {item_id} does not establish an LRF art. 26 subsidy grant"
        )
    if type(item.get("artigo")) is not int or item["artigo"] != conc.artigo:
        raise ValueError(f"Verified claim {item_id} has the wrong art. 26 article")

    exercicio_ato = conc.exercicio_explicito or (date_ato // 10000)
    common_expected = {
        "data_sancao": date_ato,
        "data_referencia": date_ref,
        "exercicio": exercicio_ato,
        "natureza_destinacao": conc.natureza,
        "natureza_beneficiario": conc.beneficiario,
        "valor_centavos": conc.valor_centavos,
        "contradicao": kind,
    }

    if kind == "vedacao_expressa_ldo":
        ex_ldo = decode_lrf_art26_ldo_year(str(ex_ref_ev["trecho_exato"]))
        alvo_vedado = decode_lrf_art26_ldo_prohibition(str(norma_ref["trecho_exato"]))
        if (
            ex_ldo != exercicio_ato
            or alvo_vedado is None
            or not lrf_art26_nature_compatible_with_ldo(
                conc.natureza, str(norma_ref["trecho_exato"])
            )
        ):
            raise ValueError(
                f"Verified claim {item_id} LDO prohibition does not match fiscal year {exercicio_ato}"
            )
        if alvo_vedado == "entidade_com_fins_lucrativos":
            if not conc.eh_com_fins_lucrativos:
                raise ValueError(
                    f"Verified claim {item_id} grant is not a for-profit private entity"
                )
            alvo_ato = "entidade_com_fins_lucrativos"
        elif alvo_vedado.startswith("finalidade:"):
            if (
                conc.finalidade is None
                or f"finalidade:{conc.finalidade}" != alvo_vedado
            ):
                raise ValueError(
                    f"Verified claim {item_id} grant purpose does not match LDO prohibition {alvo_vedado!r}"
                )
            alvo_ato = alvo_vedado
        else:
            raise ValueError(
                f"Verified claim {item_id} has invalid LDO prohibition {alvo_vedado!r}"
            )
        expected = {
            **common_expected,
            "exercicio_referencia": ex_ldo,
            "alvo_ato": alvo_ato,
            "alvo_vedado_ldo": alvo_vedado,
        }
    elif kind == "teto_valor_ldo_excedido":
        if conc.eh_valor_periodico:
            raise ValueError(
                f"Verified claim {item_id} cannot compare periodic award against LDO cap"
            )
        ex_ldo = decode_lrf_art26_ldo_year(str(ex_ref_ev["trecho_exato"]))
        teto = decode_lrf_art26_ldo_cap(str(norma_ref["trecho_exato"]))
        if (
            ex_ldo != exercicio_ato
            or teto is None
            or teto <= 0
            or conc.valor_centavos <= teto
            or not lrf_art26_nature_compatible_with_ldo(
                conc.natureza, str(norma_ref["trecho_exato"])
            )
        ):
            raise ValueError(
                f"Verified claim {item_id} grant value does not exceed same-year LDO cap"
            )
        expected = {
            **common_expected,
            "exercicio_referencia": ex_ldo,
            "teto_ldo_centavos": teto,
        }
    else:
        assert dot_ato is not None
        if not is_complete_lrf26_clause(str(dot_ato["trecho_exato"])):
            raise ValueError(
                f"Verified claim {item_id} dotacao_citada_ato is not a complete clause"
            )
        if not lrf_art26_budget_clause_links_grant(conc.artigo, concessao, dot_ato):
            raise ValueError(
                f"Verified claim {item_id} dotacao_citada_ato is not linked to grant article {conc.artigo}"
            )
        cit_status, cit_pair = decode_lrf_art26_cited_municipal_law(
            str(dot_ato["trecho_exato"])
        )
        if cit_status == "ambiguous":
            raise ValueError(
                f"Verified claim {item_id} dotacao_citada_ato cites multiple municipal laws"
            )
        bud_year = decode_lrf_art26_budget_year(
            str(ex_ref_ev["trecho_exato"]), date_ref
        )
        if bud_year is None:
            raise ValueError(
                f"Verified claim {item_id} reference norm is not a valid LOA or additional credit"
            )
        ex_orc, eh_loa = bud_year
        if cit_pair is None:
            if not eh_loa:
                raise ValueError(
                    f"Verified claim {item_id} uncited budget line requires a LOA reference"
                )
        elif decode_lrf_art26_urn_year_number(str(data_ref["urn"])) != cit_pair:
            raise ValueError(
                f"Verified claim {item_id} dotacao_citada_ato cites {cit_pair!r}, not {data_ref['urn']!r}"
            )
        chave_ato = decode_lrf_art26_budget_key(str(dot_ato["trecho_exato"]))
        earmark = decode_lrf_art26_budget_earmark(str(norma_ref["trecho_exato"]))
        if (
            ex_orc != exercicio_ato
            or chave_ato is None
            or earmark is None
            or earmark[0] != chave_ato
        ):
            raise ValueError(
                f"Verified claim {item_id} budget key or fiscal year does not match reference norm"
            )
        chave_orc, raiz_orc, fin_orc = earmark
        if kind == "dotacao_beneficiario_divergente":
            if conc.raiz_cnpj is None or raiz_orc is None or conc.raiz_cnpj == raiz_orc:
                raise ValueError(
                    f"Verified claim {item_id} CNPJ roots do not establish exclusive beneficiary mismatch"
                )
            expected = {
                **common_expected,
                "exercicio_referencia": ex_orc,
                "chave_dotacao_ato": chave_ato,
                "chave_dotacao_orcamento": chave_orc,
                "raiz_cnpj_ato": conc.raiz_cnpj,
                "raiz_cnpj_orcamento": raiz_orc,
                "vinculacao_exclusiva": True,
            }
        else:
            if conc.finalidade is None or fin_orc is None or conc.finalidade == fin_orc:
                raise ValueError(
                    f"Verified claim {item_id} purposes do not establish exclusive purpose mismatch"
                )
            expected = {
                **common_expected,
                "exercicio_referencia": ex_orc,
                "chave_dotacao_ato": chave_ato,
                "chave_dotacao_orcamento": chave_orc,
                "finalidade_ato": conc.finalidade,
                "finalidade_orcamento": fin_orc,
                "vinculacao_exclusiva": True,
            }

    if payload.keys() != expected.keys() or any(
        type(payload[key]) is not type(actual) or payload[key] != actual
        for key, actual in expected.items()
    ):
        raise ValueError(
            f"Verified claim {item_id} art. 26 payload must match {expected!r}"
        )


def _render_verified_subvencao_lrf_art26(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
    def _emit_ev(role: str) -> str:
        name = f"{thm}_{role}"
        lines.append(
            f"def {name} : BrLaw.Evidencia.FonteTrecho := {_fonte_trecho_lit(by_papel[role])}"
        )
        return name

    sancao_arg = _emit_ev("formula_sancao")
    data_arg = _emit_ev("data_norma")
    conc_arg = _emit_ev("concessao_subvencao")
    if "dotacao_citada_ato" in by_papel:
        dot_arg = f"(some {_emit_ev('dotacao_citada_ato')})"
    else:
        dot_arg = "none"
    sancao_ref_arg = _emit_ev("formula_sancao_referencia")
    data_ref_arg = _emit_ev("data_norma_referencia")
    ex_ref_arg = _emit_ev("exercicio_referencia")
    norma_ref_role = (
        "clausula_ldo" if "clausula_ldo" in by_papel else "dotacao_orcamento"
    )
    norma_ref_arg = _emit_ev(norma_ref_role)

    nat_lean = _ART26_NATUREZA_LEAN[str(payload["natureza_destinacao"])]
    benef_lean = _ART26_BENEFICIARIO_LEAN[str(payload["natureza_beneficiario"])]
    contr_lean = _art26_contradicao_lean(payload)
    lines.append(
        f"theorem {thm} : BrLaw.Evidencia.SubvencaoLrfArt26Confere "
        f"{sancao_arg} {data_arg} {conc_arg} {dot_arg} "
        f"{sancao_ref_arg} {data_ref_arg} {ex_ref_arg} {norma_ref_arg} "
        f"{int(payload['data_sancao'])} {int(payload['data_referencia'])} "
        f"{int(item['artigo'])} {nat_lean} {benef_lean} "
        f"{int(payload['valor_centavos'])} {contr_lean} := by decide +kernel"
    )


HANDLERS: dict[str, CategoryHandler] = {
    "despesa_pessoal_periodo_eleitoral_lrf": CategoryHandler(
        validate_verified=_validate_despesa_pessoal_lrf,
        render_verified=_render_verified_despesa_pessoal_lrf,
        render_unverified=_render_unverified_despesa_pessoal_lrf,
    ),
    "receita_alienacao_despesa_corrente_lrf": CategoryHandler(
        validate_verified=_validate_receita_alienacao_lrf,
        render_verified=_render_verified_receita_alienacao_lrf,
        render_unverified=_render_unverified_receita_alienacao_lrf,
    ),
    "beneficio_fiscal_lrf_art14": CategoryHandler(
        validate_verified=_validate_beneficio_fiscal_lrf_art14,
        render_verified=_render_verified_beneficio_fiscal_lrf_art14,
        render_unverified=_render_unverified_beneficio_fiscal_lrf_art14,
    ),
    "beneficio_pj_longo_prazo_lrf_art14a": CategoryHandler(
        validate_verified=_validate_beneficio_pj_longo_prazo_lrf_art14a,
        render_verified=_render_verified_beneficio_pj_longo_prazo_lrf_art14a,
        render_unverified=_render_unverified_beneficio_pj_longo_prazo_lrf_art14a,
    ),
    "subvencao_lrf_art26": CategoryHandler(
        validate_verified=_validate_subvencao_lrf_art26,
        render_verified=_render_verified_subvencao_lrf_art26,
    ),
}
