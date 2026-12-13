"""Unit tests for the BrLaw Python pipeline."""

from __future__ import annotations

import json
import tempfile
import unittest
from pathlib import Path

from scripts.analyze import (
    analyze_corpus,
    write_results,
)
from scripts.gen_lean import generate_lean
from scripts.gen_site import (
    generate_site,
)
from scripts.parse_norma import parse_norma_text
from scripts.sources.sapl import NormaMeta
from scripts.urn import build_urn
from tests._fixtures import (
    _load_generated_site,
)


class TestFineRangeConflicts(unittest.TestCase):
    @staticmethod
    def _meta(
        source_id: int, tipo_sigla: str, numero: str, ano: int, data: str
    ) -> NormaMeta:
        tipo_id = 2 if tipo_sigla == "LC" else 1
        tipo_desc = "Lei Complementar" if tipo_sigla == "LC" else "Lei Ordinária"
        return NormaMeta(
            urn=build_urn(
                "M",
                tipo_sigla,
                data,
                numero,
                estado="Paraná",
                municipio="Marechal Cândido Rondon",
            ),
            source_id=source_id,
            tipo_id=tipo_id,
            tipo_sigla=tipo_sigla,
            tipo_descricao=tipo_desc,
            numero=numero,
            ano=ano,
            data=data,
            data_publicacao=data,
            ementa=f"Norma {tipo_sigla} {numero}/{ano}",
            url_norma=f"https://sapl.marechalcandidorondon.pr.leg.br/norma/{source_id}",
            url_pdf=None,
        )

    def test_parse_supported_forms_offsets_and_rejections(self) -> None:
        text = (
            "Art. 10. Pela infração ao art. 5º desta Lei, aplicável ao proprietário, "
            "multa de R$ 100,50 a R$ 1.500,00.\n"
            "§ 1º Pela infração ao art. 5º desta Lei, aplicável à pessoa jurídica:\n"
            "I - multa entre 10 e 50 UFMs;\n"
            "II - em caso de reincidência, multa com mínimo de 5,25 e máximo de 20,5 VR.\n"
            "Art. 11. Rejeições e não junção de subitens:\n"
            "I - disposições:\n"
            "a) multa de R$ 100,00\n"
            "b) a R$ 500,00.\n"
            "II - multa de R$ 100,00 a 50 UFM.\n"
            "III - multa de 10 a 50.\n"
            "IV - multa de 10% a 50%.\n"
            "V - multa de 10 a 50 por cento.\n"
            "VI - multa de R$ 500,00.\n"
            "VII - parcelamento de multa de R$ 100,00 a R$ 500,00 em 2 a 6 parcelas.\n"
            "VIII - multa de R$ 100.50 a R$ 500,00.\n"
            "IX - multa de 10,123 a 20 UFM.\n"
            "Art. 12. O art. 9º da Lei nº 10/2010 passa a vigorar com a seguinte redação:\n"
            '"Art. 9º Multa de R$ 900,00 a R$ 100,00."\n'
        )
        parsed = parse_norma_text(text)
        self.assertEqual(len(parsed.faixas_multa), 3)

        r0, r1, r2 = parsed.faixas_multa
        # Caput BRL range
        self.assertEqual((r0.artigo, r0.paragrafo, r0.inciso), (1000, 0, 0))
        self.assertEqual((r0.min_value, r0.max_value, r0.unit), (10050, 150000, "BRL"))
        self.assertEqual(text[r0.range_start : r0.range_end], r0.raw_range)
        self.assertEqual(r0.start_line, 1)
        self.assertEqual(r0.end_line, 1)
        self.assertIn(r0.raw_range, text[r0.clause_start : r0.clause_end])
        self.assertEqual(
            r0.offense_ref,
            {"scope": "self", "artigo": 500, "paragrafo": 0, "inciso": 0},
        )
        self.assertEqual(r0.liable_party, "proprietario")
        self.assertEqual(r0.qualifiers, [])

        # Paragraph 1, Inciso I (UFM)
        self.assertEqual((r1.artigo, r1.paragrafo, r1.inciso), (1000, 100, 100))
        self.assertEqual((r1.min_value, r1.max_value, r1.unit), (1000, 5000, "UFM"))
        self.assertEqual(text[r1.range_start : r1.range_end], r1.raw_range)
        self.assertEqual(r1.start_line, 3)
        self.assertEqual(r1.end_line, 3)

        # Paragraph 1, Inciso II (VR + min/max + qualifier)
        self.assertEqual((r2.artigo, r2.paragrafo, r2.inciso), (1000, 100, 200))
        self.assertEqual((r2.min_value, r2.max_value, r2.unit), (525, 2050, "VR"))
        self.assertEqual(text[r2.range_start : r2.range_end], r2.raw_range)
        self.assertEqual(r2.start_line, 4)
        self.assertEqual(r2.end_line, 4)
        self.assertEqual(r2.qualifiers, ["reincidencia"])

    def test_inverted_incompatible_compatible_controls_and_lean_gen(self) -> None:
        lc_base = self._meta(100, "LC", "100", 2020, "2020-05-10")
        lc_conflict = self._meta(101, "LC", "101", 2021, "2021-06-15")
        lc_touch_and_controls = self._meta(102, "LC", "102", 2022, "2022-07-20")
        lc_old_repealed = self._meta(103, "LC", "103", 2015, "2015-03-01")
        lc_superseded = self._meta(104, "LC", "104", 2018, "2018-04-01")
        lc_amender = self._meta(105, "LC", "105", 2023, "2023-01-10")

        # LC 100: defines base offense Art. 5 + inverted fine range in Art. 6 (not sorted, excluded from pair checks)
        text_base = (
            "Art. 5º Proibição de descarte irregular.\n"
            "Parágrafo único. Pela infração ao art. 5º desta Lei, aplicável ao proprietário, "
            "multa de 10 a 20 UFM.\n"
            "Art. 6º Pela infração ao art. 5º desta Lei, aplicável ao proprietário, "
            "multa de 80 a 30 UFM.\n"
        )
        # LC 101: disjoint fine range for same offense (Art. 5 of LC 100/2020), same unit (UFM), same liable party
        text_conflict = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, "
            "multa de 30 até 60 UFM.\n"
        )
        # LC 102: touching range (20..25 UFM -> compatible with 10..20 UFM; disjoint with 30..60 UFM)
        # + negative controls: different liable party, different unit, different qualifier, ambiguous offense
        text_controls = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, "
            "multa de 20 a 25 UFM.\n"
            "Art. 2º Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável à pessoa jurídica, "
            "multa de 200 a 300 UFM.\n"
            "Art. 3º Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, "
            "multa de R$ 500,00 a R$ 1.000,00.\n"
            "Art. 4º Em caso de reincidência na infração ao art. 5º da Lei Complementar nº 100/2020, "
            "aplicável ao proprietário, multa de 100 a 200 UFM.\n"
            "Art. 5º Pela infração às normas ambientais, aplicável ao proprietário, "
            "multa de 500 a 900 UFM.\n"
            "Art. 6º Pela infração aos arts. 5º e 6º da Lei Complementar nº 100/2020, aplicável ao proprietário, "
            "multa de 500 a 900 UFM.\n"
        )
        # LC 103: repealed norm (historical version control — must not conflict)
        text_old_repealed = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, "
            "multa de 400 a 500 UFM.\n"
        )
        # LC 104: Art. 1 superseded by LC 105 (historical version control — must not conflict)
        text_superseded = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 100/2020, aplicável ao proprietário, "
            "multa de 700 a 800 UFM.\n"
        )
        # LC 105: repeals LC 103 and supersedes Art. 1 of LC 104
        text_amender = (
            "Art. 1º Fica revogada, na íntegra, a Lei Complementar nº 103/2015.\n"
            "Art. 2º O art. 1º da Lei Complementar nº 104/2018 passa a vigorar com a seguinte redação:\n"
            '"Art. 1º Sem penalidade pecuniária."\n'
        )

        catalog = [
            lc_base,
            lc_conflict,
            lc_touch_and_controls,
            lc_old_repealed,
            lc_superseded,
            lc_amender,
        ]
        parsed = {
            lc_base.urn: parse_norma_text(text_base),
            lc_conflict.urn: parse_norma_text(text_conflict),
            lc_touch_and_controls.urn: parse_norma_text(text_controls),
            lc_old_repealed.urn: parse_norma_text(text_old_repealed),
            lc_superseded.urn: parse_norma_text(text_superseded),
            lc_amender.urn: parse_norma_text(text_amender),
        }

        achados, summary = analyze_corpus(catalog, parsed)
        inv = [a for a in achados if a.categoria == "multa_faixa_invertida"]
        inc = [a for a in achados if a.categoria == "multa_faixas_incompativeis"]

        # Exactly 1 inverted range (80..30 UFM)
        self.assertEqual(len(inv), 1)
        self.assertEqual(inv[0].grau, "certo")
        self.assertEqual(inv[0].payload["min_value"], 8000)
        self.assertEqual(inv[0].payload["max_value"], 3000)

        # Matched group has 3 operative ordered ranges: [10..20], [30..60], [20..25]
        # Pairs: (10..20, 30..60) disjoint, (10..20, 20..25) touching=compatible, (30..60, 20..25) disjoint
        # -> 2 incompatible findings, 1 compatible pair; controls & historical versions excluded!
        self.assertEqual(len(inc), 2)
        for a in inc:
            self.assertEqual(a.grau, "provavel")

        fine_audit = summary["faixas_multa"]
        self.assertEqual(fine_audit["inverted_ranges"], 1)
        self.assertEqual(fine_audit["checked_pairs"], 3)
        self.assertEqual(fine_audit["compatible_pairs"], 1)
        self.assertEqual(fine_audit["incompatible_pairs"], 2)

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(achados, summary, out_dir)
            self.assertTrue((out_dir / "faixas_multa.json").exists())

            n = generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            # Passing witnesses must NOT inflate finding theorem count
            self.assertEqual(n, len(achados))

            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn(
                "BrLaw.Evidencia.FaixaMultaInvertidaExtraidaConfere",
                lean_code,
            )
            self.assertIn("8000 3000 .ufm := by decide +kernel", lean_code)
            self.assertIn(
                "BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere",
                lean_code,
            )
            for item in inc:
                self.assertEqual(item.extracao, "verificada_no_kernel")
                self.assertIn("offense", item.payload)

            witness_file = root / "BrLaw" / "Achados" / "McrFaixas.lean"
            self.assertTrue(witness_file.exists())
            witness_code = witness_file.read_text(encoding="utf-8")
            self.assertNotIn("faixa_ok_00001", witness_code)
            self.assertNotIn("faixas_comp_ok_00001", witness_code)
            self.assertRegex(
                witness_code,
                r"theorem faixa_ok_[0-9a-f]{16} : "
                r"BrLaw\.Regras\.faixaOrdenada 1000 2000 = true := by decide \+kernel",
            )
            self.assertRegex(
                witness_code,
                r"theorem faixas_comp_ok_[0-9a-f]{16} : "
                r"BrLaw\.Regras\.faixasCompativeis 1000 2000 2000 2500 = true := by decide \+kernel",
            )

            achados_root = (root / "BrLaw" / "Achados.lean").read_text(encoding="utf-8")
            self.assertIn("import BrLaw.Achados.McrFaixas", achados_root)

            site_rows = generate_site(out_dir, root / "docs" / "index.html")
            # Dashboard findings stay problem-only
            self.assertEqual(site_rows, len(achados))
            site = _load_generated_site(root / "docs" / "index.html")
            payload_text = json.dumps(site["payload"], ensure_ascii=False)
            self.assertIn("multa_faixa_invertida", payload_text)
            self.assertIn("multa_faixas_incompativeis", payload_text)

    def test_charging_basis_qualifiers_not_collapsed(self) -> None:
        lc_animal = self._meta(200, "LC", "200", 2020, "2020-05-10")
        lc_evento = self._meta(201, "LC", "201", 2021, "2021-06-15")
        lc_animal_conflict = self._meta(202, "LC", "202", 2022, "2022-07-20")

        text_animal = (
            "Art. 5º Proibição de maus-tratos.\n"
            "Art. 6º Pela infração ao art. 5º desta Lei, aplicável ao proprietário, "
            "multa de 10 a 20 UFM por animal.\n"
        )
        text_evento = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 200/2020, aplicável ao proprietário, "
            "multa de 30 a 40 UFM por evento.\n"
        )
        text_animal_conflict = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 200/2020, aplicável ao proprietário, "
            "multa de 30 a 40 UFM por animal.\n"
        )

        p_animal = parse_norma_text(text_animal)
        p_evento = parse_norma_text(text_evento)
        p_animal_conflict = parse_norma_text(text_animal_conflict)
        p_unidade = parse_norma_text("Art. 1º Multa de 10 a 20 UFM por unidade.\n")

        self.assertEqual(p_animal.faixas_multa[0].qualifiers, ["por_animal"])
        self.assertEqual(p_evento.faixas_multa[0].qualifiers, ["por_evento"])
        self.assertEqual(p_unidade.faixas_multa[0].qualifiers, ["por_unidade"])

        achados_diff, summary_diff = analyze_corpus(
            [lc_animal, lc_evento],
            {lc_animal.urn: p_animal, lc_evento.urn: p_evento},
        )
        inc_diff = [
            a for a in achados_diff if a.categoria == "multa_faixas_incompativeis"
        ]
        self.assertEqual(inc_diff, [])
        diff_ranges = summary_diff["faixas_multa"]["ranges"]
        self.assertEqual(len(diff_ranges), 2)
        self.assertTrue(all(r["operative"] for r in diff_ranges))
        self.assertEqual(summary_diff["faixas_multa"]["checked_pairs"], 0)
        self.assertEqual(summary_diff["faixas_multa"]["incompatible_pairs"], 0)

        achados_same, summary_same = analyze_corpus(
            [lc_animal, lc_animal_conflict],
            {lc_animal.urn: p_animal, lc_animal_conflict.urn: p_animal_conflict},
        )
        inc_same = [
            a for a in achados_same if a.categoria == "multa_faixas_incompativeis"
        ]
        self.assertEqual(len(inc_same), 1)
        same_ranges = summary_same["faixas_multa"]["ranges"]
        self.assertEqual(len(same_ranges), 2)
        self.assertTrue(all(r["operative"] for r in same_ranges))
        self.assertEqual(summary_same["faixas_multa"]["checked_pairs"], 1)
        self.assertEqual(summary_same["faixas_multa"]["incompatible_pairs"], 1)

    def test_repealed_child_paragraph_does_not_suppress_caput_inversion(self) -> None:
        lc = self._meta(210, "LC", "210", 2020, "2020-05-10")
        text = "Art. 1º Multa de 80 a 30 UFM.\n§ 1º (Revogado).\n"
        parsed = parse_norma_text(text)

        self.assertFalse(parsed.artigos[0].revogado)
        self.assertFalse(parsed.artigo_ocorrencias[0].revogado)
        self.assertEqual(parsed.artigos[0].paragrafos_revogados, [100])

        achados, summary = analyze_corpus([lc], {lc.urn: parsed})
        inv = [a for a in achados if a.categoria == "multa_faixa_invertida"]
        self.assertEqual(len(inv), 1)
        self.assertEqual(inv[0].artigo, 100)
        self.assertEqual(inv[0].paragrafo, 0)
        self.assertEqual(inv[0].payload["inciso"], 0)
        self.assertEqual(summary["faixas_multa"]["inverted_ranges"], 1)

    def test_repealed_sibling_inciso_does_not_suppress_active_inciso(self) -> None:
        lc = self._meta(211, "LC", "211", 2020, "2020-05-10")
        text = (
            "Art. 1º Disposições gerais sobre a fiscalização municipal de posturas e "
            "aplicação de penalidades administrativas previstas nesta Lei Complementar.\n"
            "§ 1º Para fins de aplicação das penalidades administrativas previstas neste capítulo, "
            "observar-se-ão os seguintes valores de multa conforme a infração apurada pela fiscalização municipal:\n"
            "I - Multa de 80 a 30 UFM.\n"
            "II - Multa de 90 a 20 UFM (Revogado).\n"
        )
        parsed = parse_norma_text(text)

        self.assertEqual(len(parsed.faixas_multa), 2)
        self.assertFalse(parsed.faixas_multa[0].revogado)
        self.assertTrue(parsed.faixas_multa[1].revogado)

        achados, summary = analyze_corpus([lc], {lc.urn: parsed})
        inv = [a for a in achados if a.categoria == "multa_faixa_invertida"]
        self.assertEqual(len(inv), 1)
        self.assertEqual(inv[0].artigo, 100)
        self.assertEqual(inv[0].paragrafo, 100)
        self.assertEqual(inv[0].payload["inciso"], 100)
        ranges = summary["faixas_multa"]["ranges"]
        self.assertEqual(summary["faixas_multa"]["total_ranges"], 2)
        self.assertEqual([r["operative"] for r in ranges], [True, False])
        self.assertEqual(summary["faixas_multa"]["inverted_ranges"], 1)

    def test_wrapped_reference_does_not_hide_article_repeal(self) -> None:
        lc = self._meta(212, "LC", "212", 2020, "2020-05-10")
        text = (
            "Art. 1º Conforme disposto no\n"
            "§ 2º desta Lei. (Revogado).\n"
            "I - Multa de 80 a 30 UFM.\n"
        )
        parsed = parse_norma_text(text)

        self.assertTrue(parsed.artigos[0].revogado)
        self.assertTrue(parsed.artigo_ocorrencias[0].revogado)
        self.assertEqual(len(parsed.faixas_multa), 1)
        self.assertTrue(parsed.faixas_multa[0].revogado)

        achados, summary = analyze_corpus([lc], {lc.urn: parsed})
        inv = [a for a in achados if a.categoria == "multa_faixa_invertida"]
        self.assertEqual(inv, [])
        self.assertEqual(summary["faixas_multa"]["inverted_ranges"], 0)
        self.assertEqual(
            [r["operative"] for r in summary["faixas_multa"]["ranges"]], [False]
        )

    def test_incompatible_ranges_verified_brl_vr_qualifiers_and_chunked_clause(
        self,
    ) -> None:
        lc_brl_1 = self._meta(301, "LC", "301", 2020, "2020-04-10")
        lc_brl_2 = self._meta(302, "LO", "302", 2021, "2021-05-12")
        long_prefix = (
            "Art. 2º Em caso de constatação pela fiscalização sanitária e de obras "
            "municipais do descumprimento reiterado das normas urbanísticas, ambientais "
            "e edilícias vigentes no território municipal, "
        )
        text_brl_1 = (
            "Art. 5º-A Proibição.\n"
            "§ 1º-B Regra detalhada.\n"
            + long_prefix
            + "pela infração ao art. 5º-A, § 1º-B, inciso II-A desta Lei Complementar, "
            "aplicável ao proprietário, em caso de reincidência, multa de R$ 100,00 a R$ 200,00 por m².\n"
        )
        text_brl_2 = (
            "Art. 3º Pela infração ao art. 5º-A, § 1º-B, inciso II-A da Lei Complementar nº 301, de 10 de abril de 2020, "
            "aplicável ao proprietário, em caso de reincidência, multa de R$ 500,00 a R$ 900,00 por m2.\n"
        )
        # Same-norm disjoint VR ranges
        lo_vr = self._meta(303, "LO", "303", 2022, "2022-03-01")
        text_vr = (
            "Art. 10. Obrigação.\n"
            "§ 1º Pela infração ao art. 10 desta Lei, aplicável ao infrator, multa de 5 a 10 VR por animal.\n"
            "§ 2º Pela infração ao art. 10 desta Lei, aplicável ao infrator, multa de 20 a 40 VR por animal.\n"
        )
        achados, _ = analyze_corpus(
            [lc_brl_1, lc_brl_2, lo_vr],
            {
                lc_brl_1.urn: parse_norma_text(text_brl_1),
                lc_brl_2.urn: parse_norma_text(text_brl_2),
                lo_vr.urn: parse_norma_text(text_vr),
            },
        )
        incompat = [a for a in achados if a.categoria == "multa_faixas_incompativeis"]
        self.assertEqual(len(incompat), 2)
        for item in incompat:
            self.assertEqual(item.extracao, "verificada_no_kernel")
            self.assertIsNone(item.extracao_motivo)
            roles = {ev.papel for ev in item.evidencias}
            self.assertTrue(
                {
                    "faixa_multa_1",
                    "faixa_multa_2",
                    "clausula_multa_1",
                    "clausula_multa_2",
                    "cat_norma_1_source_id",
                    "cat_norma_1_tipo_sigla",
                    "cat_norma_1_numero",
                    "cat_norma_1_ano",
                    "cat_norma_1_data",
                    "cat_norma_1_urn",
                    "cat_norma_2_source_id",
                    "cat_norma_2_tipo_sigla",
                    "cat_norma_2_numero",
                    "cat_norma_2_ano",
                    "cat_norma_2_data",
                    "cat_norma_2_urn",
                }.issubset(roles)
            )

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(achados, {}, out_dir)
            generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn(
                "BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere",
                lean_code,
            )
            # Long >192-byte clause must use trechoPartes chunking
            self.assertIn("trechoPartes :=", lean_code)
            self.assertIn(".brl", lean_code)
            self.assertIn(".vr", lean_code)
            self.assertIn(".porM2", lean_code)
            self.assertIn(".reincidencia", lean_code)
            self.assertIn(".porAnimal", lean_code)

    def test_incompatible_ranges_adversarial_counterexamples_rejected(self) -> None:
        # 1) Mixed units (UFM vs BRL), 2) Unsupported units (% / UFIR), 3) Installments,
        # 4) Different liable party, 5) Multi-article offense, 6) Federal law ref
        lc1 = self._meta(401, "LC", "401", 2020, "2020-05-10")
        lc2 = self._meta(402, "LC", "402", 2021, "2021-05-10")
        text1 = (
            "Art. 5º Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM.\n"
            "Art. 6º Pela infração ao art. 6º desta Lei, aplicável ao proprietário, multa de 10% a 20%.\n"
            "Art. 7º Pela infração ao art. 7º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFIR.\n"
            "Art. 8º Pela infração ao art. 8º desta Lei, aplicável ao proprietário, parcelamento em 10 a 20 parcelas de multa de 10 a 20 UFM.\n"
            "Art. 9º Pela infração aos arts. 9º e 10 desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM.\n"
            "Art. 11. Pela infração ao art. 11 da Lei Federal nº 9.605/1998, aplicável ao proprietário, multa de 10 a 20 UFM.\n"
            "Art. 12. Pela infração ao art. 12 desta Lei, aplicável ao proprietário, prazo de 10 a 20 dias e prazo de 30 a 15 dias.\n"
        )
        text2 = (
            "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 401/2020, aplicável ao proprietário, multa de R$ 300,00 a R$ 600,00.\n"
            "Art. 2º Pela infração ao art. 5º da Lei Complementar nº 401/2020, aplicável ao infrator, multa de 30 a 60 UFM.\n"
            "Art. 3º Pela infração ao art. 6º da Lei Complementar nº 401/2020, aplicável ao proprietário, multa de 40% a 80%.\n"
            "Art. 4º Pela infração ao art. 7º da Lei Complementar nº 401/2020, aplicável ao proprietário, multa de 30 a 60 UFIR.\n"
            "Art. 5º Pela infração ao art. 8º da Lei Complementar nº 401/2020, aplicável ao proprietário, multa de 30 a 60 UFM.\n"
            "Art. 6º Pela infração aos arts. 9º e 10 da Lei Complementar nº 401/2020, aplicável ao proprietário, multa de 30 a 60 UFM.\n"
            "Art. 7º Pela infração ao art. 11 da Lei Federal nº 9.605/1998, aplicável ao proprietário, multa de 30 a 60 UFM.\n"
            "Art. 8º Pela infração ao art. 12 da Lei Complementar nº 401/2020, aplicável ao proprietário, prazo de 30 a 60 dias.\n"
        )
        achados, _ = analyze_corpus(
            [lc1, lc2],
            {lc1.urn: parse_norma_text(text1), lc2.urn: parse_norma_text(text2)},
        )
        incompat = [a for a in achados if a.categoria == "multa_faixas_incompativeis"]
        self.assertEqual(incompat, [])

    def test_incompatible_ranges_fail_closed_when_catalog_unverifiable(self) -> None:
        # Non-numeric norm numero cannot pass Lean catalog verification -> fail-closed nao_verificada
        lc_bad = self._meta(410, "LC", "410-A", 2020, "2020-05-10")
        text = (
            "Art. 5º Regra.\n"
            "§ 1º Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM.\n"
            "§ 2º Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 30 a 60 UFM.\n"
        )
        achados, _ = analyze_corpus([lc_bad], {lc_bad.urn: parse_norma_text(text)})
        incompat = [a for a in achados if a.categoria == "multa_faixas_incompativeis"]
        self.assertEqual(len(incompat), 1)
        self.assertEqual(incompat[0].extracao, "nao_verificada")
        self.assertEqual(incompat[0].extracao_motivo, "catalogo_incompleto")

        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            out_dir = root / "resultados"
            write_results(achados, {}, out_dir)
            generate_lean(out_dir / "achados.json", root, module_name="Mcr")
            lean_code = (root / "BrLaw" / "Achados" / "Mcr.lean").read_text(
                encoding="utf-8"
            )
            self.assertIn("BrLaw.Evidencia.RegraSobreDadosExtraidos", lean_code)
            self.assertNotIn(
                "BrLaw.Evidencia.FaixasMultaIncompativeisExtraidasConfere",
                lean_code,
            )

    def test_incompatible_ranges_validator_rejects_tampered_evidence(self) -> None:
        from dataclasses import asdict

        from scripts.gen_lean import _validate_item_evidence

        lc1 = self._meta(420, "LC", "420", 2020, "2020-05-10")
        lc2 = self._meta(421, "LC", "421", 2021, "2021-05-10")
        text1 = "Art. 5º Pela infração ao art. 5º desta Lei, aplicável ao proprietário, multa de 10 a 20 UFM.\n"
        text2 = "Art. 1º Pela infração ao art. 5º da Lei Complementar nº 420/2020, aplicável ao proprietário, multa de 30 a 60 UFM.\n"
        achados, _ = analyze_corpus(
            [lc1, lc2],
            {lc1.urn: parse_norma_text(text1), lc2.urn: parse_norma_text(text2)},
        )
        base_item = asdict(
            next(a for a in achados if a.categoria == "multa_faixas_incompativeis")
        )
        # Valid item passes
        _validate_item_evidence(base_item)

        # Tamper 1: inverted range
        bad_inv = json.loads(json.dumps(base_item))
        bad_inv["payload"]["lo1"] = 2000
        bad_inv["payload"]["hi1"] = 1000
        with self.assertRaises(ValueError):
            _validate_item_evidence(bad_inv)

        # Tamper 2: overlapping ranges
        bad_ov = json.loads(json.dumps(base_item))
        bad_ov["payload"]["lo2"] = 2000
        with self.assertRaises(ValueError):
            _validate_item_evidence(bad_ov)

        # Tamper 3: altered unit
        bad_unit = json.loads(json.dumps(base_item))
        bad_unit["payload"]["unit"] = "BRL"
        with self.assertRaises(ValueError):
            _validate_item_evidence(bad_unit)

        # Tamper 4: forged clause text (different liable party)
        bad_clause = json.loads(json.dumps(base_item))
        for ev in bad_clause["evidencias"]:
            if ev["papel"] == "clausula_multa_2":
                ev["trecho_exato"] = ev["trecho_exato"].replace(
                    "proprietário", "infrator"
                )
        with self.assertRaises(ValueError):
            _validate_item_evidence(bad_clause)

    def test_repealed_suffixed_alinea_does_not_suppress_active_inciso(self) -> None:
        lc = self._meta(213, "LC", "213", 2020, "2020-05-10")
        text = (
            "Art. 1º Das penalidades:\n"
            "I - Multa de 80 a 30 UFM.\n"
            "a-A) Multa de 90 a 20 UFM (Revogado).\n"
        )
        parsed = parse_norma_text(text)

        self.assertEqual(len(parsed.faixas_multa), 2)
        self.assertFalse(parsed.faixas_multa[0].revogado)
        self.assertTrue(parsed.faixas_multa[1].revogado)

        achados, summary = analyze_corpus([lc], {lc.urn: parsed})
        inv = [a for a in achados if a.categoria == "multa_faixa_invertida"]
        self.assertEqual(len(inv), 1)
        self.assertEqual(inv[0].artigo, 100)
        self.assertEqual(inv[0].paragrafo, 0)
        self.assertEqual(inv[0].payload["inciso"], 100)
        ranges = summary["faixas_multa"]["ranges"]
        self.assertEqual(summary["faixas_multa"]["total_ranges"], 2)
        self.assertEqual([r["operative"] for r in ranges], [True, False])
        self.assertEqual(summary["faixas_multa"]["inverted_ranges"], 1)

    def test_wrapped_alinea_reference_does_not_hide_parent_repeal(self) -> None:
        lc_art = self._meta(214, "LC", "214", 2020, "2020-05-10")
        text_art = (
            "Art. 1º Conforme disposto na alínea\n"
            "a) do inciso II desta Lei. (Revogado).\n"
            "I - Multa de 80 a 30 UFM.\n"
        )
        parsed_art = parse_norma_text(text_art)
        self.assertTrue(parsed_art.artigos[0].revogado)
        self.assertTrue(parsed_art.artigo_ocorrencias[0].revogado)
        self.assertEqual(len(parsed_art.faixas_multa), 1)
        self.assertTrue(parsed_art.faixas_multa[0].revogado)

        achados_art, summary_art = analyze_corpus([lc_art], {lc_art.urn: parsed_art})
        self.assertEqual(
            [a for a in achados_art if a.categoria == "multa_faixa_invertida"], []
        )
        self.assertEqual(summary_art["faixas_multa"]["inverted_ranges"], 0)
        self.assertEqual(
            [r["operative"] for r in summary_art["faixas_multa"]["ranges"]], [False]
        )

        lc_inc = self._meta(215, "LC", "215", 2020, "2020-05-10")
        text_inc = (
            "Art. 1º Das penalidades:\n"
            "I - Conforme disposto na alínea\n"
            "a) do inciso II desta Lei. (Revogado).\n"
            "b) Multa de 80 a 30 UFM.\n"
        )
        parsed_inc = parse_norma_text(text_inc)
        self.assertFalse(parsed_inc.artigos[0].revogado)
        self.assertEqual(len(parsed_inc.faixas_multa), 1)
        self.assertTrue(parsed_inc.faixas_multa[0].revogado)

        achados_inc, summary_inc = analyze_corpus([lc_inc], {lc_inc.urn: parsed_inc})
        self.assertEqual(
            [a for a in achados_inc if a.categoria == "multa_faixa_invertida"], []
        )
        self.assertEqual(summary_inc["faixas_multa"]["inverted_ranges"], 0)
        self.assertEqual(
            [r["operative"] for r in summary_inc["faixas_multa"]["ranges"]], [False]
        )

    def test_fine_witness_claim_names_dedup_order_and_collisions(self) -> None:
        import hashlib
        from unittest import mock

        from scripts.gen_lean import _collect_fine_witnesses

        def _range(
            urn: str,
            norma: str,
            artigo: int,
            range_start: int,
            range_end: int,
            lo: int,
            hi: int,
            *,
            paragrafo: int = 0,
            inciso: int = 0,
            unit: str = "VR",
        ) -> dict:
            return {
                "urn": urn,
                "norma": norma,
                "artigo": artigo,
                "paragrafo": paragrafo,
                "inciso": inciso,
                "range_start": range_start,
                "range_end": range_end,
                "min_value": lo,
                "max_value": hi,
                "unit": unit,
                "operative": True,
                "ordered": True,
            }

        def _pair(
            r1: dict,
            r2: dict,
            *,
            offense_key: str = "urn:base#art=500&par=0&inc=0",
            liable_party: str = "proprietario",
            qualifiers: list[str] | None = None,
        ) -> dict:
            return {
                "urn1": r1["urn"],
                "norma1": r1["norma"],
                "artigo1": r1["artigo"],
                "paragrafo1": r1["paragrafo"],
                "inciso1": r1["inciso"],
                "lo1": r1["min_value"],
                "hi1": r1["max_value"],
                "range_start1": r1["range_start"],
                "range_end1": r1["range_end"],
                "urn2": r2["urn"],
                "norma2": r2["norma"],
                "artigo2": r2["artigo"],
                "paragrafo2": r2["paragrafo"],
                "inciso2": r2["inciso"],
                "lo2": r2["min_value"],
                "hi2": r2["max_value"],
                "range_start2": r2["range_start"],
                "range_end2": r2["range_end"],
                "unit": r1["unit"],
                "offense_key": offense_key,
                "liable_party": liable_party,
                "qualifiers": list(qualifiers or []),
                "compatible": True,
            }

        # Equal numeric bounds (100..20000 VR) in separate laws stay distinct.
        r_a = _range("urn:law:2025;5595", "LO 5595/2025", 1200, 100, 140, 100, 20000)
        r_b = _range(
            "urn:law:2015;4819",
            "LO 4819/2015",
            4600,
            200,
            240,
            100,
            20000,
            inciso=200,
        )
        r_c = _range("urn:law:2020;100", "LO 100/2020", 500, 10, 30, 1000, 2000)
        r_d = _range("urn:law:2022;777", "LO 777/2022", 800, 50, 90, 500, 3000)
        p_ad = _pair(r_a, r_d, qualifiers=["reincidencia", "por_evento"])
        p_da_reordered = _pair(
            r_d, r_a, qualifiers=["por_evento", "reincidencia", "por_evento"]
        )
        p_ad_other_offense = _pair(
            r_a,
            r_d,
            offense_key="obra_irregular",
            qualifiers=["reincidencia", "por_evento"],
        )

        # Verify exact canonical SHA-256 keys for both range and pair.
        side_a = ["urn:law:2025;5595", 1200, 0, 0, 100, 140, 100, 20000]
        side_d = ["urn:law:2022;777", 800, 0, 0, 50, 90, 500, 3000]
        expected_r_a_key = json.dumps(
            ["faixa_ok", side_a, "VR"],
            sort_keys=True,
            ensure_ascii=False,
            separators=(",", ":"),
        )
        expected_r_a_thm = (
            "faixa_ok_"
            + hashlib.sha256(expected_r_a_key.encode("utf-8")).hexdigest()[:16]
        )
        expected_p_ad_key = json.dumps(
            [
                "faixas_comp_ok",
                [side_d, side_a],
                "VR",
                "urn:base#art=500&par=0&inc=0",
                "proprietario",
                ["por_evento", "reincidencia"],
            ],
            sort_keys=True,
            ensure_ascii=False,
            separators=(",", ":"),
        )
        expected_p_ad_thm = (
            "faixas_comp_ok_"
            + hashlib.sha256(expected_p_ad_key.encode("utf-8")).hexdigest()[:16]
        )

        base = _collect_fine_witnesses({"ranges": [r_a, r_b], "pairs": [p_ad]})
        self.assertEqual(len(base), 3)
        base_names = {w["canonical_key"]: w["teorema"] for w in base}
        self.assertEqual(base_names[expected_r_a_key], expected_r_a_thm)
        self.assertEqual(base_names[expected_p_ad_key], expected_p_ad_thm)
        self.assertEqual(len(set(base_names.values())), 3)

        # Changing offense_key produces a distinct pair theorem name.
        other_offense = _collect_fine_witnesses(
            {"ranges": [], "pairs": [p_ad_other_offense]}
        )
        self.assertEqual(len(other_offense), 1)
        self.assertNotEqual(other_offense[0]["teorema"], expected_p_ad_thm)

        # Reorder and insert stability: inserting r_c before r_a/r_b keeps existing names unchanged.
        inserted = _collect_fine_witnesses(
            {"ranges": [r_c, r_b, r_a], "pairs": [p_da_reordered]}
        )
        inserted_names = {w["canonical_key"]: w["teorema"] for w in inserted}
        for key, thm in base_names.items():
            self.assertEqual(inserted_names[key], thm)

        # Reversed pair sides with unequal overlapping bounds render identical comment and prop order.
        pair_from_ad = next(w for w in base if w["prefix"] == "faixas_comp_ok")
        pair_from_da = next(w for w in inserted if w["prefix"] == "faixas_comp_ok")
        self.assertEqual(pair_from_ad["teorema"], pair_from_da["teorema"])
        self.assertEqual(pair_from_ad["comment"], pair_from_da["comment"])
        self.assertEqual(pair_from_ad["prop"], pair_from_da["prop"])
        self.assertIn("LO 777/2022 x LO 5595/2025", pair_from_ad["comment"])
        self.assertEqual(
            pair_from_ad["prop"],
            "BrLaw.Regras.faixasCompativeis 500 3000 100 20000 = true",
        )

        # Duplicate canonical keys with differing display labels pick lexicographically smallest comment.
        r_dup_z = {**r_a, "norma": "LO Z/2025"}
        r_dup_a = {**r_a, "norma": "LO A/2025"}
        dedup_1 = _collect_fine_witnesses({"ranges": [r_dup_z, r_dup_a], "pairs": []})
        dedup_2 = _collect_fine_witnesses({"ranges": [r_dup_a, r_dup_z], "pairs": []})
        self.assertEqual(len(dedup_1), 1)
        self.assertEqual(dedup_1, dedup_2)
        self.assertIn("LO A/2025", dedup_1[0]["comment"])

        # Forced 16-hex collision expands all distinct keys in the colliding group to 64-hex,
        # while non-colliding keys stay 16-hex.
        short_prefix = "0123456789abcdef"
        d_a = short_prefix + "a" * 48
        d_b = short_prefix + "b" * 48
        d_c = "fedcba9876543210" + "c" * 48
        key_map = {
            w["canonical_key"]: d
            for w, d in zip(
                _collect_fine_witnesses({"ranges": [r_a, r_b, r_c], "pairs": []}),
                [d_a, d_b, d_c],
                strict=True,
            )
        }
        with mock.patch(
            "scripts.gen_lean._witness_digest", side_effect=lambda k: key_map[k]
        ):
            short_coll = _collect_fine_witnesses(
                {"ranges": [r_c, r_b, r_a], "pairs": []}
            )
        short_coll_names = {w["canonical_key"]: w["teorema"] for w in short_coll}
        for k, d in key_map.items():
            if d.startswith(short_prefix):
                self.assertEqual(short_coll_names[k], f"faixa_ok_{d}")
            else:
                self.assertEqual(short_coll_names[k], f"faixa_ok_{d[:16]}")

        # Forced 64-hex collision appends deterministic 1-based rank ordered by canonical key.
        same_digest = "deadbeef" * 8
        with mock.patch("scripts.gen_lean._witness_digest", return_value=same_digest):
            full_1 = _collect_fine_witnesses({"ranges": [r_a, r_b], "pairs": []})
            full_2 = _collect_fine_witnesses({"ranges": [r_b, r_a], "pairs": []})
        self.assertEqual(full_1, full_2)
        ordered_keys = sorted(w["canonical_key"] for w in full_1)
        self.assertEqual(
            [w["teorema"] for w in sorted(full_1, key=lambda x: x["canonical_key"])],
            [f"faixa_ok_{same_digest}_1", f"faixa_ok_{same_digest}_2"],
        )
        self.assertEqual([w["canonical_key"] for w in full_1], ordered_keys)


if __name__ == "__main__":
    unittest.main()
