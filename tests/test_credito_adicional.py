"""Unit tests for the BrLaw Python pipeline."""

from __future__ import annotations

import unittest
from dataclasses import asdict

from scripts.gen_lean import _render_module
from tests._fixtures import (
    _make_meta,
    _run_fixture,
)


class TestCreditoAdicionalLegalidade(unittest.TestCase):
    def _analyze_one(
        self,
        text: str,
        *,
        tipo_sigla: str = "LO",
        numero: str = "9001",
        data: str = "2020-06-10",
        ementa: str = "Dispõe sobre abertura de crédito adicional.",
    ):
        meta = _make_meta(
            int(numero),
            tipo_sigla,
            numero,
            data,
            data_publicacao=data,
            ementa=ementa,
        )
        achados, _ = _run_fixture([(meta, text)])
        return [
            a
            for a in achados
            if a.categoria == "credito_adicional_sem_fonte_ou_ilimitado"
        ]

    def test_unlimited_and_missing_source_detected(self) -> None:
        text = (
            "Art. 52. Fica o Poder Executivo autorizado a abrir créditos suplementares para "
            "atender às despesas decorrentes da implantação deste Plano.\n"
            "Art. 53. Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(text, numero="4351", data="2011-05-10")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].payload["fonte"], "ausente")
        self.assertIsNone(hits[0].payload["teto_centavos"])
        self.assertEqual(hits[0].artigo, 5200)

    def test_delegated_to_decreto_detected(self) -> None:
        text = (
            "Art. 2º Fica o Chefe do Poder Executivo autorizado a abrir, no corrente exercício, "
            "um Crédito Adicional Especial até o limite de Cr$ 60.000,00 (sessenta mil cruzeiros).\n"
            "Art. 3º O Senhor Prefeito Municipal indicará através de Decreto a redução de "
            "dotação orçamentária até o valor mencionado no artigo anterior.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(text, numero="997", data="1973-08-10")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].payload["fonte"], "delegadaDecreto")
        self.assertEqual(hits[0].payload["teto_centavos"], 6000000)

    def test_generic_dotacao_and_unlimited_detected(self) -> None:
        text = (
            "Art. 3º Fica autorizado o Executivo Municipal a abrir o crédito adicional especial "
            "para atender as despesas decorrentes da presente Lei.\n"
            "Parágrafo único. Os recursos para a cobertura do crédito adicional especial serão "
            "advindos de dotações da Secretaria Municipal de Indústria e Comércio.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(text, numero="2620", data="1992-08-10")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].payload["fonte"], "dotacaoGenerica")
        self.assertIsNone(hits[0].payload["teto_centavos"])

    def test_insufficient_art43_coverage_detected(self) -> None:
        text = (
            "Art. 1º Fica o Chefe do Poder Executivo autorizado a abrir crédito adicional "
            "suplementar no valor de até R$ 100.000,00 (cem mil reais).\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito de que trata o artigo "
            "anterior, na forma do art. 43, § 1º, inciso III, da Lei Federal nº 4.320/1964, "
            "a redução parcial das seguintes dotações:\n"
            "3.3.90.30.0000 - Material de Consumo R$ 50.000,00\n"
            "3.3.90.39.0000 - Serviços de Terceiros R$ 30.000,00\n"
            "TOTAL R$ 80.000,00\n"
            "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(text, numero="9010")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].payload["fonte"], "art43Especificada")
        self.assertEqual(hits[0].payload["teto_centavos"], 10000000)
        self.assertEqual(hits[0].payload["cobertura_centavos"], 8000000)

    def test_negative_controls_produce_zero_findings(self) -> None:
        # 1. Valid credit with ceiling and full art. 43 coverage
        valid_credit = (
            "Art. 1º Fica autorizado o Executivo a abrir crédito adicional suplementar de "
            "R$ 100.000,00 (cem mil reais).\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito, na forma do art. 43, § 1º, "
            "inciso III, da Lei Federal nº 4.320/1964, a redução parcial da dotação:\n"
            "3.3.90.30.0000 - Material de Consumo R$ 100.000,00\n"
            "Art. 3º Vigência.\n"
        )
        self.assertEqual(self._analyze_one(valid_credit, numero="9020"), [])

        # 2. LOA law authorizing supplemental credits up to a percentage
        loa_law = (
            "Estima a receita e fixa a despesa do Município para o exercício de 2024.\n"
            "Art. 5º Fica o Poder Executivo autorizado a abrir créditos adicionais suplementares "
            "até o limite de 20% da despesa fixada.\n"
        )
        self.assertEqual(
            self._analyze_one(
                loa_law,
                numero="9021",
                ementa="Estima a receita e fixa a despesa do Município para o exercício de 2024.",
            ),
            [],
        )

        # 3. LOM excluded by tipo_sigla
        lom_law = (
            "Art. 100. Fica autorizado a abrir créditos suplementares sem fonte.\n"
        )
        self.assertEqual(self._analyze_one(lom_law, tipo_sigla="LOM", numero="1"), [])

        # 4. Extraordinary credit (CF/88 art. 167, § 3º)
        extraordinario = (
            "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional extraordinário "
            "para atender despesas decorrentes de calamidade pública.\n"
        )
        self.assertEqual(self._analyze_one(extraordinario, numero="9022"), [])

        # 5. Prohibitive norm echoing CF/88 art. 167, V
        prohibitive = (
            "Art. 10. É vedada a abertura de crédito suplementar ou especial sem prévia "
            "autorização legislativa e sem indicação dos recursos correspondentes.\n"
        )
        self.assertEqual(self._analyze_one(prohibitive, numero="9023"), [])

        # 6. OCR-corrupted dotação code in coverage table must abstain (no false positive)
        ocr_corrupt_cov = (
            "Art. 1º Fica autorizado a abrir crédito adicional suplementar de R$ 140.000,00.\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito, na forma do art. 43, § 1º, "
            "inciso III, da Lei Federal nº 4.320/1964, a redução parcial:\n"
            "3.3.90.397.0000 - Serviços R$ 40.000,00\n"
            "4.4.90.52.0000 - Equipamentos R$ 100.000,00\n"
            "Art. 3º Vigência.\n"
        )
        self.assertEqual(self._analyze_one(ocr_corrupt_cov, numero="9024"), [])

        # 7. Long dotação table (> 4000 chars) before valid Art. 2º funding source
        long_table = "3.3.90.30.0000 - Material de Consumo R$ 1.000,00\n" * 120
        long_credit = (
            "Art. 1º Fica autorizado a abrir crédito adicional suplementar de R$ 120.000,00:\n"
            + long_table
            + "Art. 2º Servirá de recurso para a cobertura do crédito o excesso de arrecadação "
            "na forma do art. 43, § 1º, inciso II, da Lei nº 4.320/1964.\n"
        )
        self.assertEqual(self._analyze_one(long_credit, numero="9025"), [])

    def test_two_credit_law_does_not_cross_attribute_coverage(self) -> None:
        # Both credits funded: Art. 1º via prior-year superávit financeiro, Art. 2º via Art. 3º
        two_credits = (
            "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial "
            "no valor de R$ 100.000,00 utilizando o superávit financeiro do exercício anterior.\n"
            "Art. 2º Fica o Poder Executivo autorizado a abrir crédito adicional suplementar "
            "no valor de R$ 10.000,00.\n"
            "Art. 3º Servirá de recurso para a cobertura do crédito de que trata o art. 2º "
            "o excesso de arrecadação de R$ 10.000,00.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        self.assertEqual(self._analyze_one(two_credits, numero="9026"), [])

        # When Art. 3º under-covers Art. 2º, only Art. 2º is flagged (not Art. 1º)
        two_credits_short = (
            "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial "
            "no valor de R$ 100.000,00 utilizando o superávit financeiro do exercício anterior.\n"
            "Art. 2º Fica o Poder Executivo autorizado a abrir crédito adicional suplementar "
            "no valor de R$ 10.000,00.\n"
            "Art. 3º Servirá de recurso para a cobertura do crédito de que trata o art. 2º "
            "o excesso de arrecadação de R$ 8.000,00.\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(two_credits_short, numero="9027")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].artigo, 200)
        self.assertEqual(hits[0].payload["teto_centavos"], 1000000)
        self.assertEqual(hits[0].payload["cobertura_centavos"], 800000)

        # Joint coverage clause for both arts. 1º e 2º must abstain (no false positive)
        joint_coverage = (
            "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial "
            "no valor de R$ 50.000,00.\n"
            "Art. 2º Fica o Poder Executivo autorizado a abrir crédito adicional suplementar "
            "no valor de R$ 50.000,00.\n"
            "Art. 3º Servirá de recurso para a cobertura dos créditos de que tratam os arts. "
            "1º e 2º o excesso de arrecadação de R$ 100.000,00.\n"
        )
        self.assertEqual(self._analyze_one(joint_coverage, numero="9028"), [])

        # Two authorization articles followed by separate, explicitly referenced funding articles
        deferred_funding = (
            "Art. 1º Fica o Poder Executivo autorizado a abrir crédito adicional especial "
            "no valor de R$ 100.000,00.\n"
            "Art. 2º Fica o Poder Executivo autorizado a abrir crédito adicional suplementar "
            "no valor de R$ 10.000,00.\n"
            "Art. 3º Servirá de recurso para a cobertura do crédito de que trata o art. 1º "
            "o superávit financeiro de R$ 80.000,00.\n"
            "Art. 4º Servirá de recurso para a cobertura do crédito de que trata o art. 2º "
            "o excesso de arrecadação de R$ 10.000,00.\n"
        )
        hits = self._analyze_one(deferred_funding, numero="9032")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].artigo, 100)
        self.assertEqual(hits[0].payload["fonte"], "art43Especificada")
        self.assertEqual(hits[0].payload["teto_centavos"], 10000000)
        self.assertEqual(hits[0].payload["cobertura_centavos"], 8000000)

    def test_whole_real_cap_not_treated_as_unlimited(self) -> None:
        for idx, cap in enumerate(
            ("R$ 100.000", "R$ 100.000,00", "RS 100.000", "R$ 100.50"), start=9029
        ):
            text = (
                f"Art. 1º Fica o Executivo autorizado a abrir crédito especial até {cap}.\n"
                "Art. 2º Servirá de recurso para a cobertura do crédito o superávit financeiro "
                "no valor de R$ 100.000,00.\n"
                "Art. 3º Esta Lei entra em vigor na data de sua publicação.\n"
            )
            self.assertEqual(
                self._analyze_one(text, numero=str(idx)),
                [],
                f"unexpected hit for {cap}",
            )

    def test_deadline_not_parsed_as_whole_real_cap(self) -> None:
        text = (
            "Art. 1º Fica o Executivo autorizado a abrir créditos suplementares até o dia "
            "31 de dezembro, com recursos de superávit financeiro.\n"
            "Art. 2º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(text, numero="9033")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].payload["fonte"], "art43Especificada")
        self.assertIsNone(hits[0].payload["teto_centavos"])

    def test_gen_lean_renders_all_four_fonte_variants(self) -> None:
        cases = [
            (
                "4351",
                "2011-05-10",
                "Art. 52. Fica o Poder Executivo autorizado a abrir créditos suplementares para "
                "atender às despesas decorrentes da implantação deste Plano.\n"
                "Art. 53. Vigência.\n",
                "nao_verificada",
                "tetoCentavos := none, fonte := .ausente",
            ),
            (
                "997",
                "1973-08-10",
                "Art. 2º Fica o Chefe do Poder Executivo autorizado a abrir um Crédito Adicional "
                "Especial até o limite de Cr$ 60.000,00.\n"
                "Art. 3º O Prefeito indicará através de Decreto a redução de dotação orçamentária "
                "até o valor mencionado no artigo anterior.\n",
                "verificada_no_kernel",
                "(.delegacaoDecretoComTeto .cr 6000000)",
            ),
            (
                "2620",
                "1992-08-10",
                "Art. 3º Fica autorizado o Executivo Municipal a abrir o crédito adicional especial "
                "para atender as despesas decorrentes da presente Lei.\n"
                "Parágrafo único. Os recursos para a cobertura do crédito adicional especial serão "
                "advindos de dotações da Secretaria Municipal de Indústria e Comércio.\n",
                "verificada_no_kernel",
                "(.dotacaoGenericaObservada none)",
            ),
            (
                "9010",
                "2020-06-10",
                "Art. 1º Fica o Chefe do Poder Executivo autorizado a abrir crédito adicional "
                "suplementar no valor de até R$ 100.000,00.\n"
                "Art. 2º Servirá de recurso para a cobertura do crédito suplementar de que trata o "
                "artigo anterior, na forma do art. 43, § 1º, inciso III, da Lei Federal nº 4.320/1964, "
                "a redução parcial das dotações:\n"
                "3.3.90.30.0000 - Material de Consumo R$ 50.000,00\n"
                "3.3.90.39.0000 - Serviços R$ 30.000,00\n"
                "TOTAL R$ 80.000,00\n"
                "Art. 3º Vigência.\n",
                "verificada_no_kernel",
                "(.coberturaInsuficiente .brl 10000000 8000000)",
            ),
        ]
        items = []
        expected_tokens = []
        for idx, (num, dt, text, expected_extracao, token) in enumerate(cases, start=1):
            hits = self._analyze_one(text, numero=num, data=dt)
            self.assertEqual(len(hits), 1)
            finding = hits[0]
            self.assertEqual(finding.extracao, expected_extracao)
            finding.id = f"CREDLEG-{idx:05d}"
            finding.teorema = f"cred_leg_variant_{idx}"
            items.append(asdict(finding))
            expected_tokens.append(token)
        content, count = _render_module("CreditoLegTest", items)
        self.assertEqual(count, 4)
        self.assertIn(
            "BrLaw.Evidencia.CreditoAdicionalPositivoExtraidoConfere", content
        )
        self.assertIn("BrLaw.Regras.creditoIlegal", content)
        for token in expected_tokens:
            self.assertIn(token, content)

    def test_positive_observations_emit_contiguous_verified_evidence(self) -> None:
        # 1. Stated shortfall with full closing boundary and long spans (>600 bytes -> compositional proof)
        padding = "3.3.90.30.0000 - Material de Consumo para Secretaria Municipal de Educacao R$ 10.000,00\n"
        shortfall = (
            "Art. 2º Fica o Chefe do Poder Executivo autorizado a abrir um Crédito Adicional Especial "
            "no valor de R$ 100.000,00:\n"
            + padding
            * 5
            + "3.3.90.39.0000 - Servicos de Terceiros para Secretaria Municipal de Saude R$ 50.000,00\n"
            "Art. 3º Servirá de recurso para a cobertura do Crédito Adicional Especial de que trata o "
            "Artigo anterior, na forma do art. 43, § 1º, inciso III, da Lei Federal nº 4.320/1964, "
            "a redução parcial das seguintes dotações:\n"
            + padding
            * 4
            + "3.3.90.39.0000 - Servicos de Terceiros para Secretaria Municipal de Saude R$ 40.000,00\n"
            "Art. 4º Esta Lei entra em vigor na data de sua publicação.\n"
        )
        hits = self._analyze_one(shortfall, numero="3444", data="2002-10-30")
        self.assertEqual(len(hits), 1)
        f = hits[0]
        self.assertEqual(f.extracao, "verificada_no_kernel")
        by_papel = {ev.papel: ev for ev in f.evidencias}
        self.assertEqual(
            by_papel["credito_autorizacao"].fim, by_papel["credito_fonte"].inicio
        )
        self.assertIn("cat_norma_ementa", by_papel)
        f.id = "CRED-COMP-1"
        f.teorema = "cred_comp_1"
        lean_code, _ = _render_module("CredCompTest", [asdict(f)])
        self.assertIn("BrLaw.Evidencia.creditoAdicionalPositivo_of_steps", lean_code)
        self.assertIn("(.coberturaInsuficiente .brl 10000000 8000000)", lean_code)

        # 2. OCR Cf corroborated by cruzeiros parenthetical (LO 1003/1973 pattern)
        ocr_cf = (
            "Arte 3º - Fica o Senhor Prefeito Municipal autorizado a abrir um crédito adicional "
            "especial de até Cf 10.000,00- ( dez mil cruzeiros).\n"
            "Art. 42 - O Chefe do Poder Executivo indicará através de Decreto a redução de dotações "
            "orçamentárias até o valor a que se refere o artigo anterior.\n"
        )
        hits_cf = self._analyze_one(ocr_cf, numero="1003", data="1973-08-15")
        self.assertEqual(len(hits_cf), 1)
        self.assertEqual(hits_cf[0].extracao, "verificada_no_kernel")
        self.assertEqual(hits_cf[0].artigo, 300)
        self.assertEqual(hits_cf[0].payload["teto_centavos"], 1000000)

    def test_adversarial_negative_controls_fail_closed_or_abstain(self) -> None:
        # 1. Linked source in non-adjacent later article (intervening article) must NOT promote
        non_adjacent = (
            "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial de R$ 100.000,00.\n"
            "Art. 2º O convênio será firmado com a associação local.\n"
            "Art. 3º Servirá de recurso para a cobertura do crédito de que trata o art. 1º, "
            "na forma do art. 43, § 1º, inciso III, da Lei nº 4.320/1964, a redução parcial das dotações:\n"
            "3.3.90.30.0000 - Material R$ 80.000,00\n"
            "Art. 4º Vigência.\n"
        )
        for h in self._analyze_one(non_adjacent, numero="9101"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 2. Unrelated later authorization + cross-referenced/unparsed amount fails closed
        cross_ref_amount = (
            "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial conforme anexo único.\n"
            "Parágrafo único. Os recursos para a cobertura do crédito adicional especial serão "
            "advindos de dotações da Secretaria Municipal de Educação.\n"
            "Art. 2º Fica o Executivo autorizado a abrir crédito adicional suplementar de R$ 50.000,00.\n"
            "Art. 3º Servirá de recurso o superávit financeiro de R$ 50.000,00.\n"
        )
        for h in self._analyze_one(cross_ref_amount, numero="9102"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 3. Currency mismatch between authorization (R$) and coverage (Cr$) fails closed
        currency_mismatch = (
            "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial de R$ 100.000,00.\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito especial do artigo anterior "
            "a redução parcial das dotações:\n"
            "3.3.90.30.0000 - Material Cr$ 80.000,00\n"
            "Art. 3º Vigência.\n"
        )
        for h in self._analyze_one(currency_mismatch, numero="9103", data="2002-10-30"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 4. Inverted/conflicting credit type attribution (especial vs suplementar) fails closed
        conflicting_type = (
            "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial de R$ 100.000,00.\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito adicional suplementar de que trata "
            "o artigo anterior a redução parcial das dotações:\n"
            "3.3.90.30.0000 - Material R$ 80.000,00\n"
            "Art. 3º Vigência.\n"
        )
        for h in self._analyze_one(conflicting_type, numero="9104"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 5. Truncated coverage (missing closing article boundary) fails closed
        truncated_cov = (
            "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial de R$ 100.000,00.\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito adicional especial do artigo anterior "
            "a redução parcial das dotações:\n"
            "3.3.90.30.0000 - Material R$ 80.000,00\n"
        )
        hits_trunc = self._analyze_one(truncated_cov, numero="9105")
        self.assertEqual(len(hits_trunc), 1)
        self.assertEqual(hits_trunc[0].extracao, "nao_verificada")

        # 6. Mixed Art. 43 modalities (reduction + excesso de arrecadação) fails closed
        mixed_mod = (
            "Art. 1º Fica o Executivo autorizado a abrir crédito adicional especial de R$ 100.000,00.\n"
            "Art. 2º Servirá de recurso para a cobertura do crédito adicional especial do artigo anterior "
            "a redução parcial das dotações e o excesso de arrecadação:\n"
            "3.3.90.30.0000 - Material R$ 80.000,00\n"
            "Art. 3º Vigência.\n"
        )
        for h in self._analyze_one(mixed_mod, numero="9106"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 7. Uncorroborated OCR `Cf` fails closed
        uncorroborated_cf = (
            "Arte 3º - Fica o Prefeito autorizado a abrir um crédito adicional especial de até Cf 10.000,00.\n"
            "Art. 4º - O Prefeito indicará através de Decreto a redução de dotações orçamentárias "
            "até o valor mencionado no artigo anterior.\n"
        )
        for h in self._analyze_one(uncorroborated_cf, numero="9107", data="1973-08-15"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 8. Negated authorization and negated generic source fail closed
        negated_auth = (
            "Art. 2º O Chefe do Poder Executivo não fica autorizado a abrir Crédito Adicional "
            "Especial até o limite de Cr$ 60.000,00.\n"
            "Art. 3º O Prefeito indicará através de Decreto a redução de dotação orçamentária "
            "até o valor mencionado no artigo anterior.\n"
        )
        for h in self._analyze_one(negated_auth, numero="9109", data="1973-08-10"):
            self.assertEqual(h.extracao, "nao_verificada")

        negated_generic = (
            "Art. 3º Fica autorizado o Executivo Municipal a abrir o crédito adicional especial "
            "para atender as despesas decorrentes da presente Lei.\n"
            "Parágrafo único. Os recursos para a cobertura do crédito adicional especial não "
            "serão advindos de dotações da Secretaria Municipal de Indústria e Comércio.\n"
        )
        for h in self._analyze_one(negated_generic, numero="9110", data="1992-08-10"):
            self.assertEqual(h.extracao, "nao_verificada")

        # 9. Budget leaf line missing currency symbol cannot fabricate a shortfall
        missing_currency_leaf = (
            "Art. 2º Fica o Prefeito autorizado a abrir um Crédito Adicional Especial de R$ 10.209,42:\n"
            "4.4.60.41.0000 - Contrib. R$ 2.312,27\n"
            "4.4.60.41.0000 - Contrib. R$ 7.897,15\n"
            "Art. 3º Servirá de recurso para a cobertura do Crédito Adicional Especial de que trata o "
            "Artigo anterior, na forma do art. 43, § 1º, inciso III, da Lei Federal nº 4.320/1964, "
            "a redução parcial das seguintes dotações:\n"
            "4.4.90.51.0000 - Obras R$ 2.132,27\n"
            "4.4.90.52.0000 - Equipamentos 7.897,15\n"
            "Art. 4º Vigência.\n"
        )
        for h in self._analyze_one(
            missing_currency_leaf, numero="9111", data="2002-10-30"
        ):
            self.assertEqual(h.extracao, "nao_verificada")

        # 10. Tampered & non-integer verificada_no_kernel payloads rejected by Lean renderer
        valid_del = (
            "Art. 2º Fica o Executivo autorizado a abrir um Crédito Adicional Especial até o limite "
            "de Cr$ 60.000,00.\n"
            "Art. 3º O Prefeito indicará através de Decreto a redução de dotação orçamentária "
            "até o valor mencionado no artigo anterior.\n"
        )
        hits_del = self._analyze_one(valid_del, numero="9108", data="1973-08-10")
        self.assertEqual(len(hits_del), 1)
        self.assertEqual(hits_del[0].extracao, "verificada_no_kernel")
        tampered = asdict(hits_del[0])
        tampered["payload"] = dict(tampered["payload"], teto_centavos=5999999)
        with self.assertRaises(ValueError):
            _render_module("TamperedCred", [tampered])
        fractional = asdict(hits_del[0])
        fractional["payload"] = dict(fractional["payload"], teto_centavos=6000000.5)
        with self.assertRaises(ValueError):
            _render_module("FractionalCred", [fractional])


if __name__ == "__main__":
    unittest.main()
