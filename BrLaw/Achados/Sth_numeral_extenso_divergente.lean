import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 2933/2022 | verificada_no_kernel | Valor numérico (16,00%) diverge do valor por extenso (10,16%)
def num_extenso_e8efde80861d119f_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "numeral_extenso", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2022-01-25;2933", sourceId := 1928, snapshot := "txt/1928.txt", sha256 := "968980a7b8a474f9048d9da65cc4428ef5ab4dbda6da22d696e0019335323bdc", trechoExato := "16% (dez vírgula dezesseis por cento)", inicio := 515, fim := 552, linhaInicio := 4, linhaFim := 4, ponteiroJson := "" }
theorem num_extenso_e8efde80861d119f : BrLaw.Evidencia.NumeralExtensoDivergenteExtraidoConfere num_extenso_e8efde80861d119f_evidencia none .centesimosPercentuais 1600 1016 := by decide +kernel

end BrLaw.Achados.Sth
