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

-- LO 718/2007 | nao_verificada | Inciso duplicado em Art. 30: I
def inc_dup_92ae7f66ada13328_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;718", sourceId := 112910410186, snapshot := "txt/112910410186.txt", sha256 := "78bf9ce0e7a0078b3e7a9913d13f26ecfb3ce146a42c7edcac5049a30ca6bb5b", trechoExato := "I - per todos os membros titulares do Conselho Municipal dos Direitos da", inicio := 21646, fim := 21718, linhaInicio := 418, linhaFim := 418, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;718", sourceId := 112910410186, snapshot := "txt/112910410186.txt", sha256 := "78bf9ce0e7a0078b3e7a9913d13f26ecfb3ce146a42c7edcac5049a30ca6bb5b", trechoExato := "I) Pasloral da Cnan\"\"", inicio := 22311, fim := 22332, linhaInicio := 434, linhaFim := 434, ponteiroJson := "" }, { papel := "inciso_duplicado_3", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;718", sourceId := 112910410186, snapshot := "txt/112910410186.txt", sha256 := "78bf9ce0e7a0078b3e7a9913d13f26ecfb3ce146a42c7edcac5049a30ca6bb5b", trechoExato := "I - а forma de registro dos candidatos а тетЬго do Conselho;", inicio := 24201, fim := 24261, linhaInicio := 470, linhaFim := 470, ponteiroJson := "" }]
theorem inc_dup_92ae7f66ada13328 : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_92ae7f66ada13328_evidencias (BrLaw.todosDuplicados [100, 200, 100, 400, 500, 700, 800, 900, 100] [100] = true) := by decide +kernel

end BrLaw.Achados.Mer
