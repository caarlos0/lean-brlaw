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

-- LO 3584/2025 | verificada_no_kernel | Valor numérico (10,00%) diverge do valor por extenso (5,00%)
def num_extenso_561fa6ee2861f989_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-16;3584", sourceId := 850, snapshot := "txt/850.txt", sha256 := "f3983e891547ed5c98bab7f66466d8efb427926553e7b0cb0c70a74fed2b300f", trechoExato := "10% (cinco por cento)", inicio := 19113, fim := 19134, linhaInicio := 238, linhaFim := 238, ponteiroJson := "" }
theorem num_extenso_561fa6ee2861f989 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_561fa6ee2861f989_evidencia none .centesimosPercentuais 1000 500 := by decide +kernel

-- LO 3584/2025 | verificada_no_kernel | Valor numérico (10,00%) diverge do valor por extenso (5,00%)
def num_extenso_da125ff183344c86_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-16;3584", sourceId := 850, snapshot := "txt/850.txt", sha256 := "f3983e891547ed5c98bab7f66466d8efb427926553e7b0cb0c70a74fed2b300f", trechoExato := "10% (cinco por\ncento)", inicio := 18425, fim := 18446, linhaInicio := 227, linhaFim := 228, ponteiroJson := "" }
theorem num_extenso_da125ff183344c86 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_da125ff183344c86_evidencia none .centesimosPercentuais 1000 500 := by decide +kernel

-- LO 3521/2025 | verificada_no_kernel | Valor numérico (R$ 539.643,97) diverge do valor por extenso (R$ 677.999,78)
def num_extenso_f780f9b56e13ad21_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-09-01;3521", sourceId := 781, snapshot := "txt/781.txt", sha256 := "b41e10be0d0b9cff000e28aaf3654c52a3761a4a5d108b96186e1cf6c3678dd4", trechoExato := "R$ 539.643,97\n   (seiscentos e setenta e sete mil novecentos e noventa e nove reais e setenta e oito\n   centavos)", inicio := 2352, fim := 2465, linhaInicio := 38, linhaFim := 40, ponteiroJson := "" }
theorem num_extenso_f780f9b56e13ad21 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_f780f9b56e13ad21_evidencia none (.centavos .brl) 53964397 67799978 := by decide +kernel

end BrLaw.Achados.Ero
