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

-- LC 276/2017 | nao_verificada | Inciso duplicado em Art. 22: I, IV, V, VI, VII, VIII
def inc_dup_945d4f3134f07ee0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-11-06;276", sourceId := 210, snapshot := "txt/210.txt", sha256 := "b26fac2c6a0f13e25e901b25b559d1896b768244355cf7511f952f3f94824302", trechoExato := "I - Zoneamento é a divisão do território do Município visando dar a cada região melhor", inicio := 4323, fim := 4409, linhaInicio := 86, linhaFim := 86, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-11-06;276", sourceId := 210, snapshot := "txt/210.txt", sha256 := "b26fac2c6a0f13e25e901b25b559d1896b768244355cf7511f952f3f94824302", trechoExato := "I - Gabarito é a altura da edificação definida pelo número de pavimentos ou pela distância", inicio := 6499, fim := 6589, linhaInicio := 129, linhaFim := 129, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-11-06;276", sourceId := 210, snapshot := "txt/210.txt", sha256 := "b26fac2c6a0f13e25e901b25b559d1896b768244355cf7511f952f3f94824302", trechoExato := "I - Uso Permitido é o uso adequado às zonas, sem restrições;", inicio := 7962, fim := 8022, linhaInicio := 160, linhaFim := 160, ponteiroJson := "" }, { papel := "inciso_duplicado_4", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-11-06;276", sourceId := 210, snapshot := "txt/210.txt", sha256 := "b26fac2c6a0f13e25e901b25b559d1896b768244355cf7511f952f3f94824302", trechoExato := "I - Zonas Residenciais são as áreas destinadas predominantemente ao uso residencial,", inicio := 8563, fim := 8647, linhaInicio := 173, linhaFim := 173, ponteiroJson := "" }]
theorem inc_dup_945d4f3134f07ee0 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_945d4f3134f07ee0_evidencias (BrLaw.todosDuplicados [100, 400, 500, 600, 700, 100, 400, 500, 600, 700, 800, 900, 100, 300, 100, 400, 500, 600, 700, 800] [100, 400, 500, 600, 700, 800] = true) := by decide +kernel

end BrLaw.Achados.Foz
