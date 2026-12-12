"""Lean category handlers for the Lrf family (BrLaw.Evidencia.Lrf)."""

from __future__ import annotations

from scripts.analyze import (
    LRF_EFFECTIVE_DATE,
    decode_brl_value_strict,
    decode_sanction_date_strict,
    decode_written_date_dia_strict,
    is_sanction_formula_strict,
    violates_lrf_art21,
)
from scripts.analyzers.lrf import decode_lrf_art44_clauses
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
}
