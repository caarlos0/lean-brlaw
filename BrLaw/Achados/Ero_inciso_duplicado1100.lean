import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3444/2025 | verificada_no_kernel | Inciso duplicado em Art. 21, § 2º: IV
def inc_dup_bed7c4caf5fa6af8_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-01-16;3444", sourceId := 698, snapshot := "txt/698.txt", sha256 := "d76d941de8938c8c5620f8ca2a92d32a85f3e946b3f2dc4e2362c89896563796", trechoExato := "IV – auxiliar na intermediação de mão-de-obra qualificada no mercado de trabalho;\nIV - executar outras tarefas correlatas que lhe forem determinadas no cumprimento das", inicio := 65742, fim := 65909, linhaInicio := 1069, linhaFim := 1070, ponteiroJson := "" }
theorem inc_dup_bed7c4caf5fa6af8 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_bed7c4caf5fa6af8_evidencia .inciso [400] := by decide +kernel

end BrLaw.Achados.Ero
