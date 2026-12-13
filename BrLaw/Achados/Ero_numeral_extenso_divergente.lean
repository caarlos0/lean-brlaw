import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3521/2025 | verificada_no_kernel | Valor numérico (R$ 539.643,97) diverge do valor por extenso (R$ 677.999,78)
def num_extenso_1e812f565e33653c_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-09-01;3521", sourceId := 781, snapshot := "txt/781.txt", sha256 := "3784521ac66c1eb8bc22ef3a1e87b2cc9af0ee63eda06aa57052ab5fd05f0016", trechoExato := "R$ 539.643,97 \n(seiscentos e setenta e sete mil novecentos e noventa e nove reais e setenta e oito \ncentavos)", inicio := 2098, fim := 2207, linhaInicio := 48, linhaFim := 50, ponteiroJson := "" }
theorem num_extenso_1e812f565e33653c : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_1e812f565e33653c_evidencia none (.centavos .brl) 53964397 67799978 := by decide +kernel

-- LO 3584/2025 | verificada_no_kernel | Valor numérico (10,00%) diverge do valor por extenso (5,00%)
def num_extenso_ba094c79712aa483_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-16;3584", sourceId := 850, snapshot := "txt/850.txt", sha256 := "57a8dea77911e7c0984be6405a3507001d780f0ab100c37dc2cbd34a9b635b13", trechoExato := "10% (cinco por \ncento)", inicio := 13340, fim := 13362, linhaInicio := 329, linhaFim := 330, ponteiroJson := "" }
theorem num_extenso_ba094c79712aa483 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_ba094c79712aa483_evidencia none .centesimosPercentuais 1000 500 := by decide +kernel

-- LO 3584/2025 | verificada_no_kernel | Valor numérico (10,00%) diverge do valor por extenso (5,00%)
def num_extenso_f841279169717644_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-16;3584", sourceId := 850, snapshot := "txt/850.txt", sha256 := "57a8dea77911e7c0984be6405a3507001d780f0ab100c37dc2cbd34a9b635b13", trechoExato := "10% (cinco por cento)", inicio := 13996, fim := 14017, linhaInicio := 340, linhaFim := 340, ponteiroJson := "" }
theorem num_extenso_f841279169717644 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f841279169717644_evidencia none .centesimosPercentuais 1000 500 := by decide +kernel

end BrLaw.Achados.Ero
