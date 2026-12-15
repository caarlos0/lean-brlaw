import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LC 124/2007 | nao_verificada | Inciso duplicado em Art. 36: I, IV, V, VI
def inc_dup_cab76d063cdab251_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2007-07-20;124", sourceId := 3741, snapshot := "txt/3741.txt", sha256 := "a8d927c648004b20b2f2898ed61ae2eb1189a1e1c07bb13d581fb96f02d06a24", trechoExato := "I - Zona de Expansão Urbana I - ZE-I;", inicio := 48363, fim := 48400, linhaInicio := 976, linhaFim := 976, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2007-07-20;124", sourceId := 3741, snapshot := "txt/3741.txt", sha256 := "a8d927c648004b20b2f2898ed61ae2eb1189a1e1c07bb13d581fb96f02d06a24", trechoExato := "I - os terrenos desocupados e/ou ocupados por favela;", inicio := 49447, fim := 49500, linhaInicio := 1005, linhaFim := 1005, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2007-07-20;124", sourceId := 3741, snapshot := "txt/3741.txt", sha256 := "a8d927c648004b20b2f2898ed61ae2eb1189a1e1c07bb13d581fb96f02d06a24", trechoExato := "I - os Eixos Especiais de Bairros (EB's) compreenderão as seguintes vias:", inicio := 51006, fim := 51079, linhaInicio := 1037, linhaFim := 1037, ponteiroJson := "" }]
theorem inc_dup_cab76d063cdab251 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_cab76d063cdab251_evidencias (BrLaw.todosDuplicados [100, 400, 500, 600, 800, 900, 100, 400, 500, 600, 100] [100, 400, 500, 600] = true) := by decide +kernel

end BrLaw.Achados.Foz
