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

-- LO 4700/2019 | nao_verificada | Salto na numeração de artigos: Art. 2 seguido de Art. 4
def salto_art_12d7d74e897f1d3d_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-02-26;4700", sourceId := 3, snapshot := "txt/3.txt", sha256 := "851f5375bcab64417c6507a8ad290329a95eb30320b88b1dd336615474428a6b", trechoExato := "Art. 2º A Permissão de Uso de que trata esta Lei se fará de forma gratuita, pelo prazo de 30", inicio := 1420, fim := 1512, linhaInicio := 35, linhaFim := 35, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2019-02-26;4700", sourceId := 3, snapshot := "txt/3.txt", sha256 := "851f5375bcab64417c6507a8ad290329a95eb30320b88b1dd336615474428a6b", trechoExato := "Art. 4º A presente Permissão de Uso poderá ser revogada por ato do Poder Executivo por", inicio := 3381, fim := 3467, linhaInicio := 77, linhaFim := 77, ponteiroJson := "" }]
theorem salto_art_12d7d74e897f1d3d : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_12d7d74e897f1d3d_evidencias ((BrLaw.saltos [100, 200, 400, 500, 600, 700, 800, 900]).contains (200, 400) = true) := by decide +kernel

end BrLaw.Achados.Foz
