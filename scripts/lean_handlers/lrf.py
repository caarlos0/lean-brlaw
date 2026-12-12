"""Lean category handlers for the Lrf family (BrLaw.Evidencia.Lrf)."""

from __future__ import annotations

from scripts.analyze import (
    LC224_EFFECTIVE_DATE,
    LRF_EFFECTIVE_DATE,
    decode_brl_value_strict,
    decode_catalog_date_field_strict,
    decode_sanction_date_strict,
    decode_written_date_dia_strict,
    is_sanction_formula_strict,
    violates_lrf_art21,
)
from scripts.analyzers.lrf import (
    decode_lrf_art14_benefit_clause,
    decode_lrf_art14_compensation_date_clause,
    decode_lrf_art14_route_clause,
    decode_lrf_art14_schedule_clause,
    decode_lrf_art14_start_date_clause,
    decode_lrf_art14_waiver_clause,
    decode_lrf_art14a_beneficiary_clause,
    decode_lrf_art14a_duration_clause,
    decode_lrf_art44_clauses,
    is_lrf_art14_publication_effective_clause,
    lrf_art14_schedule_compatible,
    lrf_art14a_clause_links_article,
)
from scripts.lean_handlers.common import (
    CategoryHandler,
    _check_ev_kind,
    _check_same_source,
    _find_unique_ev,
    _fonte_trecho_lit,
    _validate_text_source_locator,
)


def _validate_despesa_pessoal_lrf(
    item: dict, payload: dict, evidencias: list[dict], item_id: str
) -> None:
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
    viola_ii, viola_iii_iv = violates_lrf_art21(d_sancao, d_eff, v_ant, v_novo)
    if not (viola_ii or viola_iii_iv):
        raise ValueError(
            f"Verified claim {item_id} does not violate LRF art. 21 ({d_sancao}, {d_eff}, {v_ant}, {v_novo})"
        )


def _render_verified_despesa_pessoal_lrf(
    lines: list[str],
    item: dict,
    thm: str,
    payload: dict,
    evidencias: list[dict],
    by_papel: dict[str, dict],
) -> None:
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
    return (
        f"BrLaw.Regras.violaLrfArt21 "
        f"{{ dataSancao := {int(payload['data_sancao'])}, "
        f"dataEficacia := {int(payload['data_eficacia'])}, "
        f"valorAnterior := {int(payload['valor_anterior'])}, "
        f"valorNovo := {int(payload['valor_novo'])} }} = true"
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
}
