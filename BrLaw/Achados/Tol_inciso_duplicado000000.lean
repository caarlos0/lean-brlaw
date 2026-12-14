import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 28/2018 | verificada_no_kernel | Inciso duplicado em Art. 6: II
def inc_dup_8ec1982c1e545c86_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-05-08;28", sourceId := 1258, snapshot := "txt/1258.txt", sha256 := "374a6b91a86b112b3e65ddca11bf226b3b228113df8b6d3b854115c8f7602e80", trechoExato := "II — memorial descritivo do projeto;\n\nII — orçamento total ou parcial do custo das obras, em conformidade", inicio := 3371, fim := 3476, linhaInicio := 73, linhaFim := 75, ponteiroJson := "" }
theorem inc_dup_8ec1982c1e545c86 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_8ec1982c1e545c86_evidencia .inciso [200] := by decide +kernel

end BrLaw.Achados.Tol
