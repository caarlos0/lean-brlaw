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

-- LO 2775/2003 | nao_verificada | Inciso duplicado em Art. 8: I
def inc_dup_1ea2f64696ca8745_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-07-04;2775", sourceId := 4876, snapshot := "txt/4876.txt", sha256 := "8e1af5494df6e1c6f0312d7991933a1002750318b05edcd6ada07d3edc9a3e00", trechoExato := "I - texto da Lei;", inicio := 7487, fim := 7504, linhaInicio := 150, linhaFim := 150, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-07-04;2775", sourceId := 4876, snapshot := "txt/4876.txt", sha256 := "8e1af5494df6e1c6f0312d7991933a1002750318b05edcd6ada07d3edc9a3e00", trechoExato := "I - a indicação do órgão que apurará os resultados primário e nominal, para fins de", inicio := 8509, fim := 8592, linhaInicio := 175, linhaFim := 175, ponteiroJson := "" }]
theorem inc_dup_1ea2f64696ca8745 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_1ea2f64696ca8745_evidencias (BrLaw.todosDuplicados [100, 400, 500, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Foz
