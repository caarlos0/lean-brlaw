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

-- LO 2499/2022 | nao_verificada | Inciso duplicado em Art. 3: I
def inc_dup_c3043835da731c01_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-10-11;2499", sourceId := 2344, snapshot := "txt/2344.txt", sha256 := "6214b5b1922440bbf4f7ab1cc1972f5f9a71d3d2ff0a1c04dbb29500e31cc36c", trechoExato := "I- os cancelamentos parciais das seguintes naturezas de despesa e", inicio := 10970, fim := 11035, linhaInicio := 156, linhaFim := 156, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-10-11;2499", sourceId := 2344, snapshot := "txt/2344.txt", sha256 := "6214b5b1922440bbf4f7ab1cc1972f5f9a71d3d2ff0a1c04dbb29500e31cc36c", trechoExato := "I - recurso proveniente de superávit financeiro de exercícios anteriores", inicio := 15167, fim := 15239, linhaInicio := 215, linhaFim := 215, ponteiroJson := "" }]
theorem inc_dup_c3043835da731c01 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_c3043835da731c01_evidencias (BrLaw.todosDuplicados [100, 100, 400] [100] = true) := by decide +kernel

-- LO 76/2018 | verificada_no_kernel | Inciso duplicado em Art. 2: VII
def inc_dup_de146bcff2808854_evidencia : BrLaw.Evidencia.FonteTrecho := { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2018-08-29;76", sourceId := 1248, snapshot := "txt/1248.txt", sha256 := "fcb181c2d762e1fb171f4443e51d6908d532afaeb0b2f70a3c10542847df6ac8", trechoExato := "VII- o Anexo de Metas Fiscais;\n\nVII - o Anexo de Riscos Fiscais;", inicio := 1361, fim := 1425, linhaInicio := 37, linhaFim := 39, ponteiroJson := "" }
theorem inc_dup_de146bcff2808854 : BrLaw.Evidencia.DuplicadoExtraidoConfere inc_dup_de146bcff2808854_evidencia .inciso [700] := by decide +kernel

end BrLaw.Achados.Tol
