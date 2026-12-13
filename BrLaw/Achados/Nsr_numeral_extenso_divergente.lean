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

-- LO 2282/2025 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_03dfefa2054c1dad_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2025-09-16;2282", sourceId := 1155259776, snapshot := "txt/1155259776.txt", sha256 := "588016f18f5677ceaec52d6a24648f1bd9955f766285ef26f3f652a6453aac75", trechoExato := "70% (sessenta por cento)", inicio := 24709, fim := 24733, linhaInicio := 477, linhaFim := 477, ponteiroJson := "" }
theorem num_extenso_03dfefa2054c1dad : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_03dfefa2054c1dad_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 1048/2007 | verificada_no_kernel | Valor numérico (R$ 14.790,50) diverge do valor por extenso (R$ 14.490,50)
def num_extenso_110719504382be71_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2007-05-09;1048", sourceId := 81339357, snapshot := "txt/81339357.txt", sha256 := "1f8a792ec9b8730ef03d0032e302cebf62b1a5a7fe981ebc17bbf225f849b5ca", trechoExato := "R$ 14.790,50 (Quatorze mil e\n                           quatrocentos e noventa reais e cinqüenta centavos)", inicio := 1381, fim := 1487, linhaInicio := 30, linhaFim := 31, ponteiroJson := "" }
theorem num_extenso_110719504382be71 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_110719504382be71_evidencia none (.centavos .brl) 1479050 1449050 := by decide +kernel

-- LO 1128/2008 | verificada_no_kernel | Valor numérico (R$ 24.720,00) diverge do valor por extenso (R$ 24.704,00)
def num_extenso_17619e9b8d9d2e7c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2008-03-05;1128", sourceId := 1514291944, snapshot := "txt/1514291944.txt", sha256 := "0a9847638185b90efe3d168617f3e88d4dd572e1d567014104ab8fa1678d7b7f", trechoExato := "R$ 24.720,00 (Vinte e quatro mil,\nsetecentos e quatro reais )", inicio := 571, fim := 632, linhaInicio := 13, linhaFim := 14, ponteiroJson := "" }
theorem num_extenso_17619e9b8d9d2e7c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_17619e9b8d9d2e7c_evidencia none (.centavos .brl) 2472000 2470400 := by decide +kernel

-- LO 2191/2023 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_25b4b0d8b6e37181_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-09-26;2191", sourceId := 97544685, snapshot := "txt/97544685.txt", sha256 := "bc37aa3a23a268e75733baee0a9933f6789fb93ffdad326981997f40adc76aaf", trechoExato := "70% (sessenta por cento)", inicio := 25205, fim := 25229, linhaInicio := 467, linhaFim := 467, ponteiroJson := "" }
theorem num_extenso_25b4b0d8b6e37181 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_25b4b0d8b6e37181_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2140/2022 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_32e375adaafec380_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2022-08-27;2140", sourceId := 780943568, snapshot := "txt/780943568.txt", sha256 := "6331171130aaa096ec02cc6a62ea4447779742a2ffb309ebcfbe2f55811e4459", trechoExato := "70% (sessenta por cento)", inicio := 25319, fim := 25343, linhaInicio := 474, linhaFim := 474, ponteiroJson := "" }
theorem num_extenso_32e375adaafec380 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_32e375adaafec380_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LC 15/2010 | verificada_no_kernel | Valor numérico (R$ 102,00) diverge do valor por extenso (R$ 102,26)
def num_extenso_4c86ee8d504017d7_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei.complementar:2010-12-28;15", sourceId := 1073945844, snapshot := "txt/1073945844.txt", sha256 := "47b253a779a45e1f286fb4c731a9388fc6c00a4771e0d1ccb8d3f1720cde84f9", trechoExato := "R$ 102,00 (Cento e dois reais e vinte e seis centavos)", inicio := 270936, fim := 270990, linhaInicio := 4972, linhaFim := 4972, ponteiroJson := "" }
theorem num_extenso_4c86ee8d504017d7 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4c86ee8d504017d7_evidencia none (.centavos .brl) 10200 10226 := by decide +kernel

-- LO 2237/2024 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_5bed2c2fb07b0dde_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-09-24;2237", sourceId := 1618557989, snapshot := "txt/1618557989.txt", sha256 := "6647b10819a59a50020f9e08b4c7d05ec36ad3f6c5e44e303a7ee5bb472d6d86", trechoExato := "70% (sessenta por cento)", inicio := 25263, fim := 25287, linhaInicio := 473, linhaFim := 473, ponteiroJson := "" }
theorem num_extenso_5bed2c2fb07b0dde : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_5bed2c2fb07b0dde_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 2107/2021 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_633a35c1d52ff8da_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-09-29;2107", sourceId := 1252794176, snapshot := "txt/1252794176.txt", sha256 := "4c1584d78507f52d219924662b967c06297682376e2b883a8c3fb7ec3721487b", trechoExato := "70% (sessenta por cento)", inicio := 26164, fim := 26188, linhaInicio := 460, linhaFim := 460, ponteiroJson := "" }
theorem num_extenso_633a35c1d52ff8da : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_633a35c1d52ff8da_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 1899/2017 | verificada_no_kernel | Valor numérico (R$ 130.203,17) diverge do valor por extenso (R$ 130.213,17)
def num_extenso_a05c99cbad507eeb_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-05-25;1899", sourceId := 1007906622, snapshot := "txt/1007906622.txt", sha256 := "135777f7df564d4e0c101a9e6b8b8b7a9e2cb2f70e2e5a7170ed7f68d4737f08", trechoExato := "R$ 130.203,17 (cento e trinta mil, duzentos e treze reais e dezessete centavos)", inicio := 604, fim := 683, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }
theorem num_extenso_a05c99cbad507eeb : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a05c99cbad507eeb_evidencia none (.centavos .brl) 13020317 13021317 := by decide +kernel

-- LO 879/2005 | verificada_no_kernel | Valor numérico (R$ 550,00) diverge do valor por extenso (R$ 500,00)
def num_extenso_d7a0debe2cdf0a65_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2005-02-04;879", sourceId := 1271798119, snapshot := "txt/1271798119.txt", sha256 := "f5386eb369bc78e0302c0f016d707386ee111babe71536c2d3ff95443850baaa", trechoExato := "R$ 550,00 (quinhentos reais)", inicio := 774, fim := 802, linhaInicio := 24, linhaFim := 24, ponteiroJson := "" }
theorem num_extenso_d7a0debe2cdf0a65 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_d7a0debe2cdf0a65_evidencia none (.centavos .brl) 55000 50000 := by decide +kernel

-- LO 2340/2026 | verificada_no_kernel | Valor numérico (70,00%) diverge do valor por extenso (60,00%)
def num_extenso_e568fedea583b58b_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2026-09-30;2340", sourceId := 653592583, snapshot := "txt/653592583.txt", sha256 := "935b716f4acc7425d81c343e0bec7f9b6e6d466533625c82fe901d92879065cc", trechoExato := "70% (sessenta por cento)", inicio := 24754, fim := 24778, linhaInicio := 475, linhaFim := 475, ponteiroJson := "" }
theorem num_extenso_e568fedea583b58b : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e568fedea583b58b_evidencia none .centesimosPercentuais 7000 6000 := by decide +kernel

-- LO 1906/2017 | verificada_no_kernel | Valor numérico (R$ 40.107,19) diverge do valor por extenso (R$ 40.170,19)
def num_extenso_efcdb59be577e64e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2017-06-28;1906", sourceId := 1588171980, snapshot := "txt/1588171980.txt", sha256 := "7abded39454c79ba8e0a6ba6383d508d17f2ac53c49a634048cd9a2fc26e7f24", trechoExato := "R$ 40.107,19 (quarenta mil, cento e setenta reais e dezenove centavos)", inicio := 611, fim := 681, linhaInicio := 18, linhaFim := 18, ponteiroJson := "" }
theorem num_extenso_efcdb59be577e64e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_efcdb59be577e64e_evidencia none (.centavos .brl) 4010719 4017019 := by decide +kernel

end BrLaw.Achados.Nsr
