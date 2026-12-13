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

-- LO 718/2007 | nao_verificada | Inciso duplicado em Art. 7: I, IV, V
def inc_dup_5506f03080592f1a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "inciso_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;718", sourceId := 112910410186, snapshot := "txt/112910410186.txt", sha256 := "78bf9ce0e7a0078b3e7a9913d13f26ecfb3ce146a42c7edcac5049a30ca6bb5b", trechoExato := "I - formular a politica municipal dos Direitos da Crianc;:a e do Adolescente,", inicio := 3649, fim := 3726, linhaInicio := 79, linhaFim := 79, ponteiroJson := "" }, { papel := "inciso_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-12-13;718", sourceId := 112910410186, snapshot := "txt/112910410186.txt", sha256 := "78bf9ce0e7a0078b3e7a9913d13f26ecfb3ce146a42c7edcac5049a30ca6bb5b", trechoExato := "I - um representante da Secretaria de Acao Social;", inicio := 6313, fim := 6363, linhaInicio := 126, linhaFim := 126, ponteiroJson := "" }]
theorem inc_dup_5506f03080592f1a : BrLaw.Evidencia.RegraSobreDadosExtraidos inc_dup_5506f03080592f1a_evidencias (BrLaw.todosDuplicados [100, 400, 500, 600, 800, 100, 400, 500, 400, 500] [100, 400, 500] = true) := by decide +kernel

end BrLaw.Achados.Mer
