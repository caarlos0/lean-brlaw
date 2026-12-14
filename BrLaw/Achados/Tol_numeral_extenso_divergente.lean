import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 4/2015 | verificada_no_kernel | Valor numérico (R$ 25.535,46) diverge do valor por extenso (R$ 25.535,00)
def num_extenso_4b8dba49ac4521b0_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2015-02-12;4", sourceId := 525, snapshot := "txt/525.txt", sha256 := "269fc73c9e493a6451340625f5a3371341326b1b469e5b896d2052cc98e92c8c", trechoExato := "R$ 25.535,46 (vinte e cinco mil, quinhentos e trinta e cinco reais)", inicio := 45019, fim := 45086, linhaInicio := 450, linhaFim := 450, ponteiroJson := "" }
theorem num_extenso_4b8dba49ac4521b0 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_4b8dba49ac4521b0_evidencia none (.centavos .brl) 2553546 2553500 := by decide +kernel

-- LO 1/2018 | verificada_no_kernel | Valor numérico (R$ 7.272,00) diverge do valor por extenso (R$ 7.240,00)
def num_extenso_58777d280355ea88_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-01-12;1", sourceId := 1226, snapshot := "txt/1226.txt", sha256 := "16051a5abd955026333ea39d81293fcc0dfbc48c1da585679b8271373b101177", trechoExato := "R$ 7.272,00 (sete mil\nduzentos e quarenta reais)", inicio := 44172, fim := 44220, linhaInicio := 587, linhaFim := 588, ponteiroJson := "" }
theorem num_extenso_58777d280355ea88 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_58777d280355ea88_evidencia none (.centavos .brl) 727200 724000 := by decide +kernel

-- LO 43/2021 | verificada_no_kernel | Valor numérico (R$ 205.995,37) diverge do valor por extenso (R$ 205.905,37)
def num_extenso_7b95a5b03209a0ec_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-06-17;43", sourceId := 1725, snapshot := "txt/1725.txt", sha256 := "5174386a134e6962847cdc56a169fe9db8735afec09ba428bc184788eb73d8c0", trechoExato := "R$ 205.995,37 (duzentos e cinco mil novecentos e\ncinco reais e trinta e sete centavos)", inicio := 17792, fim := 17878, linhaInicio := 233, linhaFim := 234, ponteiroJson := "" }
theorem num_extenso_7b95a5b03209a0ec : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_7b95a5b03209a0ec_evidencia none (.centavos .brl) 20599537 20590537 := by decide +kernel

-- LO 38/2016 | verificada_no_kernel | Valor numérico (R$ 278.743,41) diverge do valor por extenso (R$ 275.743,41)
def num_extenso_864076e89046d1f3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-05-04;38", sourceId := 885, snapshot := "txt/885.txt", sha256 := "533bd2fecd104cc8bbf669133143e1dcde2b046b79a8aa6ebdd9935326e8b7b7", trechoExato := "R$ 278.743,41 (duzentos e\nsetenta e cinco mil, setecentos e quarenta e três reais e quarenta e um centavos)", inicio := 14685, fim := 14792, linhaInicio := 212, linhaFim := 213, ponteiroJson := "" }
theorem num_extenso_864076e89046d1f3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_864076e89046d1f3_evidencia none (.centavos .brl) 27874341 27574341 := by decide +kernel

end BrLaw.Achados.Tol
