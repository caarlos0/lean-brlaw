import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 1906/2017 | verificada_no_kernel | Valor numérico (R$ 40.107,19) diverge do valor por extenso (R$ 40.170,19)
def num_extenso_54abfcd355d90cc5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-06-28;1906", sourceId := 1588171980, snapshot := "txt/1588171980.txt", sha256 := "bb16b9adaf8c489130fe3878746d50b7805a4a44dce072f139f0c1ab3d3f96d6", trechoExato := "R$ 40.107,19 (quarenta mil,  cento e setenta  reais e dezenove centavos)", inicio := 798, fim := 870, linhaInicio := 19, linhaFim := 19, ponteiroJson := "" }
theorem num_extenso_54abfcd355d90cc5 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_54abfcd355d90cc5_evidencia none (.centavos .brl) 4010719 4017019 := by decide +kernel

-- LO 2340/2026 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_5856ae62a020bafe_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-09-30;2340", sourceId := 653592583, snapshot := "txt/653592583.txt", sha256 := "3ba684a6b6d9144d7f2be9c14e5cfde81585c237b2fab17805960d788439fa2f", trechoExato := "70% (sessenta por cento)", inicio := 21017, fim := 21041, linhaInicio := 453, linhaFim := 453, ponteiroJson := "" }
theorem num_extenso_5856ae62a020bafe : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5856ae62a020bafe_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2282/2025 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_5fff00fca70eabad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-09-16;2282", sourceId := 1155259776, snapshot := "txt/1155259776.txt", sha256 := "1ede13e61da2387d068d6002b559bea96a95633891c59060f848bb35dca1b7a4", trechoExato := "70% (sessenta por cento)", inicio := 22084, fim := 22108, linhaInicio := 472, linhaFim := 472, ponteiroJson := "" }
theorem num_extenso_5fff00fca70eabad : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5fff00fca70eabad_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2237/2024 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_6743d35d0abb899b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-09-24;2237", sourceId := 1618557989, snapshot := "txt/1618557989.txt", sha256 := "bce0793bfb4968b16322fd09c03ad270973944f325d57e4938f18e75580f6cfc", trechoExato := "70% (sessenta por cento)", inicio := 22400, fim := 22424, linhaInicio := 473, linhaFim := 473, ponteiroJson := "" }
theorem num_extenso_6743d35d0abb899b : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_6743d35d0abb899b_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 879/2005 | verificada_no_kernel | Valor numérico (R$ 550,00) diverge do valor por extenso (R$ 500,00)
def num_extenso_7380f9210ab73f06_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2005-02-04;879", sourceId := 1271798119, snapshot := "txt/1271798119.txt", sha256 := "beec917de172e13e49ab26393c15af202115dd91e47192846f7a974eb805f2a3", trechoExato := "R$ 550,00 (quinhentos reais)", inicio := 935, fim := 963, linhaInicio := 15, linhaFim := 15, ponteiroJson := "" }
theorem num_extenso_7380f9210ab73f06 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_7380f9210ab73f06_evidencia none (.centavos .brl) 55000 50000 := by decide +kernel

-- LO 2191/2023 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_8dbf59ed1e34a6da_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-09-26;2191", sourceId := 97544685, snapshot := "txt/97544685.txt", sha256 := "299d678bcf473ba8a6f7692bdf7797528a694a12760e131ce96ae6756ac3ea2f", trechoExato := "70% (sessenta por cento)", inicio := 22388, fim := 22412, linhaInicio := 471, linhaFim := 471, ponteiroJson := "" }
theorem num_extenso_8dbf59ed1e34a6da : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_8dbf59ed1e34a6da_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2107/2021 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_99a0dfa0b07eeaf6_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-09-29;2107", sourceId := 1252794176, snapshot := "txt/1252794176.txt", sha256 := "5b3b3ef2d7efe5c1a0b0a358914fe43d70006ba6180aebb7ea898cbfdb57f1b4", trechoExato := "70% (sessenta por cento)", inicio := 22221, fim := 22245, linhaInicio := 469, linhaFim := 469, ponteiroJson := "" }
theorem num_extenso_99a0dfa0b07eeaf6 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_99a0dfa0b07eeaf6_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2140/2022 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_aa256981c4a1c4f5_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-08-27;2140", sourceId := 780943568, snapshot := "txt/780943568.txt", sha256 := "048ec3be19cdc07737bf4bdca792d58d80caa3999c3b0b5d214f8d045374e1c8", trechoExato := "70% (sessenta por cento)", inicio := 22351, fim := 22375, linhaInicio := 475, linhaFim := 475, ponteiroJson := "" }
theorem num_extenso_aa256981c4a1c4f5 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_aa256981c4a1c4f5_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LC 15/2010 | verificada_no_kernel | Valor numérico (R$ 102,00) diverge do valor por extenso (R$ 102,26)
def num_extenso_b01d0ca17f892030_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2010-12-28;15", sourceId := 1073945844, snapshot := "txt/1073945844.txt", sha256 := "627cd2599c27837298b59ac5ead454c640c2f8121f9387ab38186d1eb107b7aa", trechoExato := "R$ 102,00 (Cento e dois reais e vinte e seis centavos)", inicio := 231176, fim := 231230, linhaInicio := 4395, linhaFim := 4395, ponteiroJson := "" }
theorem num_extenso_b01d0ca17f892030 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_b01d0ca17f892030_evidencia none (.centavos .brl) 10200 10226 := by decide +kernel

-- LO 1128/2008 | verificada_no_kernel | Valor numérico (R$ 24.720,00) diverge do valor por extenso (R$ 24.704,00)
def num_extenso_bb980241b4f96ef3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-03-05;1128", sourceId := 1514291944, snapshot := "txt/1514291944.txt", sha256 := "a0e369b69bb5bc772c900bd4e687715d916d51192f7e32e1bd049dbda592a075", trechoExato := "R$ 24.720,00 (Vinte e quatro mil,\nsetecentos e quatro reais )", inicio := 786, fim := 847, linhaInicio := 11, linhaFim := 12, ponteiroJson := "" }
theorem num_extenso_bb980241b4f96ef3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_bb980241b4f96ef3_evidencia none (.centavos .brl) 2472000 2470400 := by decide +kernel

-- LO 1048/2007 | verificada_no_kernel | Valor numérico (R$ 14.790,50) diverge do valor por extenso (R$ 14.490,50)
def num_extenso_f52abbdd12cdeecf_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-05-09;1048", sourceId := 81339357, snapshot := "txt/81339357.txt", sha256 := "748d4767a8812c03355addc8f125afbf74913811366fa9fea8f9f75cc1bd018d", trechoExato := "R$ 14.790,50 (Quatorze mil e\nquatrocentos e noventa reais e cinqüenta centavos)", inicio := 1424, fim := 1503, linhaInicio := 23, linhaFim := 24, ponteiroJson := "" }
theorem num_extenso_f52abbdd12cdeecf : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f52abbdd12cdeecf_evidencia none (.centavos .brl) 1479050 1449050 := by decide +kernel

-- LO 1899/2017 | verificada_no_kernel | Valor numérico (R$ 130.203,17) diverge do valor por extenso (R$ 130.213,17)
def num_extenso_f6cf2cbfc5b51fb9_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-05-25;1899", sourceId := 1007906622, snapshot := "txt/1007906622.txt", sha256 := "daa789fbecc95ee3bbe65474a8d08b53011d2bc2ba1890375e9dad3c2b6fcab4", trechoExato := "R$ 130.203,17 (cento e trinta mil, duzentos e treze reais e dezessete centavos)", inicio := 696, fim := 775, linhaInicio := 18, linhaFim := 18, ponteiroJson := "" }
theorem num_extenso_f6cf2cbfc5b51fb9 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f6cf2cbfc5b51fb9_evidencia none (.centavos .brl) 13020317 13021317 := by decide +kernel

end BrLaw.Achados.Nsr
