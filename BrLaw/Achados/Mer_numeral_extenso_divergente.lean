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
def num_extenso_69588b896b0dfb1d_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1872", sourceId := 1080674756448, snapshot := "txt/1080674756448.txt", sha256 := "7db67d9befba7cb30d2a7e78bc9c9f2b161b26391900d032d30cc43f557093f0", trechoExato := "60% (trinta por cento)", inicio := 9758, fim := 9780, linhaInicio := 177, linhaFim := 177, ponteiroJson := "" }
theorem num_extenso_69588b896b0dfb1d : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_69588b896b0dfb1d_evidencia none .centesimosPercentuais 6000 3000 := by decide +kernel

end BrLaw.Achados.Mer
