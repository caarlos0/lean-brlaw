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

-- LO 3647/2026 | nao_verificada | Parágrafo duplicado em Art. 5: § 5º
def par_dup_3eeec38a211c79d5_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-25;3647", sourceId := 928, snapshot := "txt/928.txt", sha256 := "bb02f02da18d74e2f4af8f2a329d110541a4b906ac12a40f0ffad22e08d98d4e", trechoExato := "§ 5°Decorrido o prazo de 5 (cinco) dias úteis da emissão da comunicação ", inicio := 3567, fim := 3639, linhaInicio := 67, linhaFim := 67, ponteiroJson := "" }, { papel := "paragrafo_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-25;3647", sourceId := 928, snapshot := "txt/928.txt", sha256 := "bb02f02da18d74e2f4af8f2a329d110541a4b906ac12a40f0ffad22e08d98d4e", trechoExato := "§ 5o Ato do Poder Executivo Municipal regulamentará a utilização de ", inicio := 4054, fim := 4122, linhaInicio := 74, linhaFim := 74, ponteiroJson := "" }]
theorem par_dup_3eeec38a211c79d5 : BrLaw.Evidencia.RegraSobreDadosExtraidos par_dup_3eeec38a211c79d5_evidencias (BrLaw.todosDuplicados [200, 500, 400, 500] [500] = true) := by decide +kernel

end BrLaw.Achados.Ero
