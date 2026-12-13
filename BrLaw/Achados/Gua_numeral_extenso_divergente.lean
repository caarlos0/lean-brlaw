import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1108/1997 | verificada_no_kernel | Valor numérico (R$ 185.000,00) diverge do valor por extenso (R$ 1.850,00)
def num_extenso_4daf19c446125550_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1997-10-06;1108", sourceId := 1951, snapshot := "txt/1951.txt", sha256 := "fdce285536ddbe433a6d630481ba5e2c67300685825e03b96f9826f7e80a9faa", trechoExato := "R$ 185000 (um mil oitocentos e cinqüenta reais)", inicio := 3357, fim := 3404, linhaInicio := 20, linhaFim := 20, ponteiroJson := "" }
theorem num_extenso_4daf19c446125550 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4daf19c446125550_evidencia none (.centavos .brl) 18500000 185000 := by decide +kernel

-- LO 1750/2011 | verificada_no_kernel | Valor numérico (R$ 33.000,00) diverge do valor por extenso (R$ 33.006,00)
def num_extenso_9489237959e7bc39_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2011-11-23;1750", sourceId := 2666, snapshot := "txt/2666.txt", sha256 := "623f06b008f963f6b7252fc2036689eee50dc4f274ac18bc5f4d7201e87bb610", trechoExato := "R$ 33.000,00 (Trinta e três mil seis reais)", inicio := 7598, fim := 7641, linhaInicio := 104, linhaFim := 104, ponteiroJson := "" }
theorem num_extenso_9489237959e7bc39 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_9489237959e7bc39_evidencia none (.centavos .brl) 3300000 3300600 := by decide +kernel

-- LO 1750/2011 | verificada_no_kernel | Valor numérico (R$ 33.000,00) diverge do valor por extenso (R$ 33.006,00)
def num_extenso_c87627cee027a214_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2011-11-23;1750", sourceId := 2666, snapshot := "txt/2666.txt", sha256 := "623f06b008f963f6b7252fc2036689eee50dc4f274ac18bc5f4d7201e87bb610", trechoExato := "R$ 33.000,00 (Trinta e três mil seis reais)", inicio := 4259, fim := 4302, linhaInicio := 54, linhaFim := 54, ponteiroJson := "" }
theorem num_extenso_c87627cee027a214 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_c87627cee027a214_evidencia none (.centavos .brl) 3300000 3300600 := by decide +kernel

-- LC 1/2014 | verificada_no_kernel | Valor numérico (80,00%) diverge do valor por extenso (85,00%)
def num_extenso_edabb1fbd90fb96d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2014-12-30;1", sourceId := 1968, snapshot := "txt/1968.txt", sha256 := "03cd7396d844f745a9f233b80b777b9e1618c0f172e4c9c0fd27f60fdfff552a", trechoExato := "80% (oitenta e cinco por cento)", inicio := 1268, fim := 1299, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }
theorem num_extenso_edabb1fbd90fb96d : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_edabb1fbd90fb96d_evidencia none .centesimosPercentuais 8000 8500 := by decide +kernel

-- LO 1061/1995 | verificada_no_kernel | Valor numérico (R$ 5.257,93) diverge do valor por extenso (R$ 5.257,90)
def num_extenso_ee421d02a6916a92_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:1995-08-10;1061", sourceId := 1901, snapshot := "txt/1901.txt", sha256 := "5f16d9add1703b7330d46c113b6526f9e9238967aa9f66b00766d395aac19dc1", trechoExato := "R$ 5.257,93 (cinco mil, duzentos e cinqüenta e sete reais e noventa centavos)", inicio := 374, fim := 451, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }
theorem num_extenso_ee421d02a6916a92 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_ee421d02a6916a92_evidencia none (.centavos .brl) 525793 525790 := by decide +kernel

-- LO 1750/2011 | verificada_no_kernel | Valor numérico (R$ 33.000,00) diverge do valor por extenso (R$ 33.006,00)
def num_extenso_f6da67b04d35a80e_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2011-11-23;1750", sourceId := 2666, snapshot := "txt/2666.txt", sha256 := "623f06b008f963f6b7252fc2036689eee50dc4f274ac18bc5f4d7201e87bb610", trechoExato := "R$ 33.000,00 (Trinta e três mil seis reais)", inicio := 1571, fim := 1614, linhaInicio := 13, linhaFim := 13, ponteiroJson := "" }
theorem num_extenso_f6da67b04d35a80e : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f6da67b04d35a80e_evidencia none (.centavos .brl) 3300000 3300600 := by decide +kernel

end BrLaw.Achados.Gua
