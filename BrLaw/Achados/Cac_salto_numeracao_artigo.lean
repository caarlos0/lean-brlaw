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
def salto_art_62291e66a70685ea_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2008-04-04;10", sourceId := 118, snapshot := "txt/118.txt", sha256 := "3f20fe530c969f4ff409bfdcc605b6546a9c165ecbc61005c18b98ac569a2090", trechoExato := "Art. 1º. Fica concedido 3,5% (três vírgula cinco por cento) a ", inicio := 483, fim := 545, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2008-04-04;10", sourceId := 118, snapshot := "txt/118.txt", sha256 := "3f20fe530c969f4ff409bfdcc605b6546a9c165ecbc61005c18b98ac569a2090", trechoExato := "Art. 3º. Esta Resolução entra em vigor na data de sua publicação ", inicio := 1007, fim := 1072, linhaInicio := 28, linhaFim := 28, ponteiroJson := "" }]
theorem salto_art_62291e66a70685ea : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_62291e66a70685ea_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Cac
