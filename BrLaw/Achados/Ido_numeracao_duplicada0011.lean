import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- DEC 152/2026 | nao_verificada | Artigo duplicado: Art. 2
def dup_562d02cad1d30a5e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-11-27;152", sourceId := 9003488, snapshot := "txt/9003488.txt", sha256 := "940173ed150af73844a4457e25933c241565ffac7920d8039035cecdfb83c4f6", trechoExato := "Art. 2º Fica alterado o art. 1º do Decreto n° 143, de 11 de novembro de 2026, que passa a vigorar", inicio := 1183, fim := 1280, linhaInicio := 23, linhaFim := 23, ponteiroJson := "" }, { papel := "artigo_duplicado", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:decreto:2026-11-27;152", sourceId := 9003488, snapshot := "txt/9003488.txt", sha256 := "940173ed150af73844a4457e25933c241565ffac7920d8039035cecdfb83c4f6", trechoExato := "Art. 2º Este Decreto entra em vigor na data de sua publicação.", inicio := 1739, fim := 1801, linhaInicio := 32, linhaFim := 32, ponteiroJson := "" }]
theorem dup_562d02cad1d30a5e : BrLaw.Evidencia.RegraSobreDadosExtraidos dup_562d02cad1d30a5e_evidencias (BrLaw.todosDuplicados [100, 200, 200] [200] = true) := by decide +kernel

end BrLaw.Achados.Ido
