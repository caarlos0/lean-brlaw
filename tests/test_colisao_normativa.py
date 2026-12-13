"""Unit tests for the BrLaw Python pipeline."""

from __future__ import annotations

import unittest

from scripts.analyze import (
    decode_collision_action_clause_strict,
    decode_collision_vigencia_clause_strict,
    resolve_collision_effective_date_strict,
)
from scripts.gen_lean import _render_module
from tests._fixtures import (
    _make_meta,
    _run_fixture,
)


class TestColisaoNormativaSimultanea(unittest.TestCase):
    def test_mcr_chapter_collision_out_of_catalog_and_ocr_normalization(self) -> None:
        m_lo = _make_meta(
            10352, "LO", "5251", "2021-06-29", data_publicacao="2021-06-29"
        )
        m_lc = _make_meta(
            10353, "LC", "129", "2021-06-29", data_publicacao="2021-06-29"
        )
        txt_lo = (
            "LEI nº 5.251, DE 29 DE JUNHO DE 2021\n"
            "Art. 1º Fica alterado o Livro Segundo, Título Il, Capítulo Ill, da Lei\n"
            "Complementar nº 026/2002, que passa a vigorar com a seguinte redação:\n"
            "Art. 2º Fica acrescido o inciso V, ao art. 117, da Lei Complementar\n"
            "Municipal nº 026/2002, com a seguinte redação:\n"
            "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        txt_lc = (
            "LEI COMPLEMENTAR nº 129, DE 29 DE JUNHO DE 2021\n"
            "Art. 1º Fica alterado o Livro Segundo, Título II, Capítulo III, da Lei\n"
            "Complementar nº 026/2002, que passa a vigorar com a seguinte redação:\n"
            "Art. 2º Fica acrescido o inciso V, ao art. 117, da Lei Complementar\n"
            "Municipal nº 026/2002, com a seguinte redação:\n"
            "Art. 3º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture([(m_lo, txt_lo), (m_lc, txt_lc)])
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits), 1)
        hit = hits[0]
        self.assertEqual(hit.norma_origem, "LO 5251/2021")
        self.assertEqual(hit.norma_alvo, "LC 26/2002")
        self.assertEqual(hit.payload["modo"], "mesma_data")
        self.assertEqual(hit.payload["a"]["data_vigencia"], 20210629)
        self.assertEqual(hit.payload["b"]["data_vigencia"], 20210629)
        self.assertEqual(
            hit.payload["a"]["dispositivo"], "livro.2:titulo.II:capitulo.III"
        )
        self.assertIn("art.117:inc.V", hit.detalhe)
        self.assertEqual(hit.extracao, "nao_verificada")
        self.assertEqual(hit.extracao_motivo, "alvo_fora_do_catalogo")

    def test_same_sanction_different_publication_dates_is_sequential_not_collision(
        self,
    ) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m_a = _make_meta(
            10352, "LO", "5251", "2021-06-29", data_publicacao="2021-06-29"
        )
        m_b = _make_meta(10353, "LC", "129", "2021-06-29", data_publicacao="2021-06-30")
        txt_a = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        txt_b = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_a), (m_b, txt_b)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(hits, [])

    def test_unestablished_commencement_is_skipped(self) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m_a = _make_meta(200, "LC", "200", "2021-06-29", data_publicacao="2021-06-29")
        m_b = _make_meta(201, "LC", "201", "2021-06-29", data_publicacao="2021-06-29")
        # No commencement clause -> cannot establish effective date -> must skip
        txt = "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
        achados, _ = _run_fixture([(base, "Art. 10. Base.\n"), (m_a, txt), (m_b, txt)])
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(hits, [])

    def test_semicolon_exception_in_commencement_clause_is_rejected(self) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m_a = _make_meta(210, "LC", "210", "2021-06-29", data_publicacao="2021-06-29")
        m_b = _make_meta(211, "LC", "211", "2021-06-29", data_publicacao="2021-06-29")
        txt_a = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação; "
            "exceto o art. 1º, que entra em vigor em 1º de julho de 2021.\n"
        )
        txt_b = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_a), (m_b, txt_b)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(hits, [])

    def test_disjoint_plural_child_lists_do_not_collapse_to_parent(self) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m_a = _make_meta(300, "LC", "300", "2021-06-29", data_publicacao="2021-06-29")
        m_b = _make_meta(301, "LC", "301", "2021-06-29", data_publicacao="2021-06-29")
        txt_a = (
            "Art. 1º Ficam alteradas as alíneas a e b do inciso III do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Ficam alterados os incisos I e II do § 1º do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 3º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        txt_b = (
            "Art. 1º Ficam alteradas as alíneas c e d do inciso III do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Ficam alterados os incisos III e IV do § 1º do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 3º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_a), (m_b, txt_b)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(hits, [])

    def test_guardrails_passive_notes_generic_clauses_and_distinct_levels(self) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m1 = _make_meta(100, "LO", "100", "2021-06-29", data_publicacao="2021-06-29")
        m2 = _make_meta(101, "LO", "101", "2021-06-29", data_publicacao="2021-06-29")
        txt1 = (
            "Art. 1º Conforme redação alterada pela Lei Complementar nº 10/2010.\n"
            "Art. 2º Fica autorizado a alterar, no que couber, a Lei Complementar nº 10/2010.\n"
            "Art. 3º Fica alterado o caput do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 4º Fica revogado o inciso III do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 5º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        txt2 = (
            "Art. 1º Conforme redação alterada pela Lei Complementar nº 10/2010.\n"
            "Art. 2º Fica autorizado a alterar, no que couber, a Lei Complementar nº 10/2010.\n"
            "Art. 3º Fica alterado o art. 11 da Lei Complementar nº 10/2010.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\nArt. 11. Base.\n"), (m1, txt1), (m2, txt2)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(hits, [])

    def test_verified_same_day_commencement_modes_and_single_device_detail(
        self,
    ) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        # Leap-year publication + 45 days (2024-02-01 + 45d = 2024-03-17) vs explicit date 17/03/2024
        m_a = _make_meta(400, "LO", "400", "2024-01-30", data_publicacao="2024-02-01")
        m_b = _make_meta(401, "LC", "401", "2024-02-10", data_publicacao="2024-02-12")
        txt_a = (
            "Art. 1º Fica alterado o inciso II do § 1º do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Fica alterado o art. 11 da Lei Complementar nº 10/2010.\n"
            "Art. 3º Esta Lei entra em vigor decorridos 45 (quarenta e cinco) dias após a sua publicação.\n"
        )
        txt_b = (
            "Art. 1º Fica revogado o inciso II do § 1º do art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Fica alterado o art. 11 da Lei Complementar nº 10/2010.\n"
            "Art. 3º Esta Lei Complementar entra em vigor em 17/03/2024.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\nArt. 11. Base.\n"), (m_a, txt_a), (m_b, txt_b)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits), 1)
        hit = hits[0]
        self.assertEqual(hit.extracao, "verificada_no_kernel")
        self.assertEqual(hit.extracao_motivo, "")
        self.assertEqual(hit.payload["a"]["data_vigencia"], 20240317)
        self.assertEqual(hit.payload["b"]["data_vigencia"], 20240317)
        # Ranked primary certified device is art.11 (rank 1 < rank 3 for art.10:par.1:inc.II)
        self.assertEqual(hit.payload["a"]["dispositivo"], "art.11")
        # Verified detail cites ONLY the single certified device, never uncertified sibling devices
        self.assertIn("art.11", hit.detalhe)
        self.assertNotIn("art.10:par.1:inc.II", hit.detalhe)
        roles = {ev.papel for ev in hit.evidencias}
        self.assertIn("cat_norma_a_data_publicacao", roles)
        self.assertNotIn("cat_norma_b_data_publicacao", roles)

    def test_verified_same_act_self_contradiction(self) -> None:
        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m_a = _make_meta(410, "LC", "410", "2023-05-01", data_publicacao="2023-05-02")
        txt = (
            "Art. 1º Dá nova redação ao art. 10, parágrafo único, da Lei Complementar nº 10/2010:\n"
            "«Parágrafo único. Novo texto.»\n"
            "Art. 2º Fica revogado o parágrafo único do art. 10 da Lei Complementar nº 10/2010.\n"
        )
        achados, _ = _run_fixture([(base, "Art. 10. Base.\n"), (m_a, txt)])
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits), 1)
        hit = hits[0]
        self.assertEqual(hit.extracao_motivo, "")
        self.assertEqual(hit.extracao, "verificada_no_kernel")
        self.assertEqual(hit.payload["modo"], "mesmo_ato")
        self.assertEqual(hit.payload["a"]["dispositivo"], "art.10:par.unico")

        # Preceding ambiguous curly quotes fail closed (clausula_incompleta)
        txt_ambig_quote = txt.replace("«", "“").replace("»", "”")
        achados_q, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_ambig_quote)]
        )
        hits_q = [a for a in achados_q if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits_q), 1)
        self.assertEqual(hits_q[0].extracao, "nao_verificada")
        self.assertEqual(hits_q[0].extracao_motivo, "clausula_incompleta")

    def test_adversarial_fail_closed_written_date_ocr_and_ambiguous_catalog(
        self,
    ) -> None:
        # 1) Written date conflict -> fails closed to nao_verificada
        base = _make_meta(10, "LC", "10", "2010-05-10", data_publicacao="2010-05-11")
        m_a = _make_meta(420, "LC", "420", "2021-06-29", data_publicacao="2021-06-29")
        m_b = _make_meta(421, "LC", "421", "2021-06-29", data_publicacao="2021-06-29")
        txt_wrong_date = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10, de 15 de maio de 2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        txt_ok = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_wrong_date), (m_b, txt_ok)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].extracao, "nao_verificada")
        self.assertEqual(hits[0].extracao_motivo, "clausula_acao_nao_decodificavel")

        # 2) OCR Roman noise (`Il` / `Ill`) with catalogued target -> fails closed to nao_verificada
        txt_ocr = (
            "Art. 1º Fica alterado o Capítulo Ill da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        txt_clean_cap = (
            "Art. 1º Fica alterado o Capítulo III da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados_ocr, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_ocr), (m_b, txt_clean_cap)]
        )
        hits_ocr = [
            a for a in achados_ocr if a.categoria == "colisao_normativa_simultanea"
        ]
        self.assertEqual(len(hits_ocr), 1)
        self.assertEqual(hits_ocr[0].extracao, "nao_verificada")
        self.assertEqual(hits_ocr[0].extracao_motivo, "clausula_acao_nao_decodificavel")

        # 3) Ambiguous catalog key for target -> fails closed to chave_catalogo_ambigua
        base_dup = _make_meta(
            11, "LC", "10", "2010-05-10", data_publicacao="2010-05-11"
        )
        achados_amb, _ = _run_fixture(
            [
                (base, "Art. 10. Base.\n"),
                (base_dup, "Art. 10. Dup.\n"),
                (m_a, txt_ok),
                (m_b, txt_ok),
            ]
        )
        hits_amb = [
            a for a in achados_amb if a.categoria == "colisao_normativa_simultanea"
        ]
        self.assertEqual(len(hits_amb), 1)
        self.assertEqual(hits_amb[0].extracao, "nao_verificada")
        self.assertEqual(hits_amb[0].extracao_motivo, "chave_catalogo_ambigua")

    def test_strict_decoders_reject_adversarial_inputs(self) -> None:
        # Non-operative, passive, negated, quoted, qualified, truncated, OCR Roman
        for bad_action in (
            "nos termos do art. 10 da Lei Complementar nº 10/2010.",
            "Não fica alterado o art. 10 da Lei Complementar nº 10/2010.",
            "“Fica alterado o art. 10 da Lei Complementar nº 10/2010.”",
            "Fica alterado o art. 10 da Lei Complementar nº 10/2010 no que couber.",
            "Fica alterado o art. 10 da Lei Complementar nº 10/2010",
            "Fica alterado o inciso Ill do art. 10 da Lei Complementar nº 10/2010.",
            "Ficam alteradas as alíneas a e b do inciso III do art. 10 da Lei Complementar nº 10/2010.",
        ):
            self.assertIsNone(
                decode_collision_action_clause_strict(bad_action), bad_action
            )

        for bad_vig in (
            "Esta Lei entra em vigor na data de sua publicação, salvo o art. 1º.",
            "Esta Lei entra em vigor na data de sua publicação",
            "Esta Lei entra em vigor em 30 (quarenta) dias após a sua publicação.",
            "Esta Lei entra em vigor em 31/02/2024.",
        ):
            self.assertIsNone(decode_collision_vigencia_clause_strict(bad_vig), bad_vig)

        vig_leap = decode_collision_vigencia_clause_strict(
            "Esta Lei entra em vigor decorridos 45 (quarenta e cinco) dias após a sua publicação."
        )
        self.assertEqual(vig_leap, {"modo": "dias_pos_publicacao", "dias": 45})
        self.assertEqual(
            resolve_collision_effective_date_strict(vig_leap, "2024-02-01"), 20240317
        )
        self.assertEqual(
            resolve_collision_effective_date_strict(vig_leap, "2023-02-01"), 20230318
        )

    def test_lean_validator_rejects_tampered_verified_claim(self) -> None:
        from dataclasses import asdict

        base = _make_meta(10, "LC", "10", "2010-01-01", data_publicacao="2010-01-02")
        m_a = _make_meta(430, "LO", "430", "2021-06-29", data_publicacao="2021-06-29")
        m_b = _make_meta(431, "LC", "431", "2021-06-29", data_publicacao="2021-06-29")
        txt_a = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        txt_b = (
            "Art. 1º Fica alterado o art. 10 da Lei Complementar nº 10/2010.\n"
            "Art. 2º Esta Lei Complementar entra em vigor na data de sua publicação.\n"
        )
        achados, _ = _run_fixture(
            [(base, "Art. 10. Base.\n"), (m_a, txt_a), (m_b, txt_b)]
        )
        hits = [a for a in achados if a.categoria == "colisao_normativa_simultanea"]
        self.assertEqual(len(hits), 1)
        item = asdict(hits[0])
        item["id"] = "COL-00001"
        item["teorema"] = "col_tamper"

        # Tamper effective date mismatch -> validator must reject
        bad_date = {
            **item,
            "payload": {
                **item["payload"],
                "a": {**item["payload"]["a"], "data_vigencia": 20210630},
                "b": {**item["payload"]["b"], "data_vigencia": 20210630},
            },
        }
        with self.assertRaises(ValueError):
            _render_module("BadColDate", [bad_date])

        # Tamper overlapping span -> validator must reject
        evs_overlap = [dict(ev) for ev in item["evidencias"]]
        for ev in evs_overlap:
            if ev["papel"] == "clausula_vigencia_a":
                ev["inicio"] = 0
                ev["fim"] = len(ev["trecho_exato"])
        bad_overlap = {**item, "evidencias": evs_overlap}
        with self.assertRaises(ValueError):
            _render_module("BadColOverlap", [bad_overlap])


if __name__ == "__main__":
    unittest.main()
