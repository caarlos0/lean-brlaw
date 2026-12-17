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

-- LO 1863/2019 | nao_verificada | Salto na numeração de artigos: Art. 2 seguido de Art. 4
def salto_art_cd1b039374576248_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2019-06-25;1863", sourceId := 2067240, snapshot := "txt/2067240.txt", sha256 := "acb126f91471b1de3b76514a9da7b61b6539d371fde7676eb8adfca98aa9e833", trechoExato := "Art. 2° A formalização da parceria fica condicionada ao cumprimento, pelo Poder Executivo Municipal, dos termos da Lei 13.019/2014 (em especial dos art. 31 e 32); devendo ser encaminhado ao Poder Legislativo.", inicio := 1131, fim := 1339, linhaInicio := 6, linhaFim := 6, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2019-06-25;1863", sourceId := 2067240, snapshot := "txt/2067240.txt", sha256 := "acb126f91471b1de3b76514a9da7b61b6539d371fde7676eb8adfca98aa9e833", trechoExato := "Art. 4º Esta Lei entra em vigor na data de sua publicação.", inicio := 1489, fim := 1547, linhaInicio := 8, linhaFim := 8, ponteiroJson := "" }]
theorem salto_art_cd1b039374576248 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_cd1b039374576248_evidencias ((BrLaw.saltos [100, 200, 400, 500]).contains (200, 400) = true) := by decide +kernel

end BrLaw.Achados.Ido
