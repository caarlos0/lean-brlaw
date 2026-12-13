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
def par_dup_fc501a804cde334a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_duplicado_1", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-25;3647", sourceId := 928, snapshot := "txt/928.txt", sha256 := "d642a135367244eb454e71dce1665146a4c4db21bbeda9b6d783bd6f23bed42a", trechoExato := "§ 5°Decorrido o prazo de 5 (cinco) dias úteis da emissão da comunicação", inicio := 4247, fim := 4318, linhaInicio := 71, linhaFim := 71, ponteiroJson := "" }, { papel := "paragrafo_duplicado_2", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2026-06-25;3647", sourceId := 928, snapshot := "txt/928.txt", sha256 := "d642a135367244eb454e71dce1665146a4c4db21bbeda9b6d783bd6f23bed42a", trechoExato := "§ 5o Ato do Poder Executivo Municipal regulamentará a utilização de", inicio := 4757, fim := 4824, linhaInicio := 78, linhaFim := 78, ponteiroJson := "" }]
theorem par_dup_fc501a804cde334a : BrLaw.Evidencia.RegraSobreDadosExtraidos par_dup_fc501a804cde334a_evidencias (BrLaw.todosDuplicados [200, 500, 400, 500] [500] = true) := by decide +kernel

end BrLaw.Achados.Ero
