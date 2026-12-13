import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1872/2025 | verificada_no_kernel | Valor numérico (60,00%) diverge do valor por extenso (30,00%)
def num_extenso_a9ae565d51c3d1a3_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1872", sourceId := 1080674756448, snapshot := "txt/1080674756448.txt", sha256 := "8e3bcf127ac59071cf316af75852e40c7511629358dbfee9d89b03ae9df6c062", trechoExato := "60% (trinta por cento)", inicio := 6917, fim := 6939, linhaInicio := 205, linhaFim := 205, ponteiroJson := "" }
theorem num_extenso_a9ae565d51c3d1a3 : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_a9ae565d51c3d1a3_evidencia none .centesimosPercentuais 6000 3000 := by decide +kernel

end BrLaw.Achados.Mer
