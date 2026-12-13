import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 10/2008 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_7f6ac7d673517ae5_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2008-04-04;10", sourceId := 118, snapshot := "txt/118.txt", sha256 := "6f8b3bf1ef0b06038dfa47e2d04112aa47a1261e3da3384d23318c04f40b6bff", trechoExato := "Art. 1º. Fica concedido 3,5% (três vírgula cinco por cento) a", inicio := 606, fim := 667, linhaInicio := 15, linhaFim := 15, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2008-04-04;10", sourceId := 118, snapshot := "txt/118.txt", sha256 := "6f8b3bf1ef0b06038dfa47e2d04112aa47a1261e3da3384d23318c04f40b6bff", trechoExato := "Art. 3º. Esta Resolução entra em vigor na data de sua publicação", inicio := 1193, fim := 1257, linhaInicio := 27, linhaFim := 27, ponteiroJson := "" }]
theorem salto_art_7f6ac7d673517ae5 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_7f6ac7d673517ae5_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Cac
