import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LC 22/2014 | nao_verificada | Inciso duplicado em Art. 1, parágrafo único: I, IV
def inc_dup_c75f69bcd85196dd_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2014-12-03;22", sourceId := 1001781767145, snapshot := "txt/1001781767145.txt", sha256 := "81354b114489384a93efca60bb60c1eb7f7b48115fb04042d1a8c12387e6a16b", trechoExato := "I - hip6tese de fraude, resistencia ou embarago a fiscalizagăo;", inicio := 11445, fim := 11508, linhaInicio := 225, linhaFim := 225, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2014-12-03;22", sourceId := 1001781767145, snapshot := "txt/1001781767145.txt", sha256 := "81354b114489384a93efca60bb60c1eb7f7b48115fb04042d1a8c12387e6a16b", trechoExato := "I - (REVOGADO);", inicio := 14327, fim := 14342, linhaInicio := 292, linhaFim := 292, ponteiroJson := "" }]
theorem inc_dup_c75f69bcd85196dd : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_c75f69bcd85196dd_evidencias (BrLaw.todosDuplicados [100, 200, 100, 400, 400, 500, 600] [100, 400] = true) := by decide +kernel

end BrLaw.Achados.Mer
