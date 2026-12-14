import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1196/2002 | nao_verificada | Salto na numeração de artigos: Art. 8 seguido de Art. 10
def salto_art_093ffa353eb6560a_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2002-04-16;1196", sourceId := 2142, snapshot := "txt/2142.txt", sha256 := "9d3f985391f7110e82ff2d09d09468bcea0c9939be673bde1fcb4116d2d82205", trechoExato := "Art. 8º. O Conselho Municipal de Patrimônio Cultural - COMPAC poderá", inicio := 6143, fim := 6211, linhaInicio := 150, linhaFim := 150, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2002-04-16;1196", sourceId := 2142, snapshot := "txt/2142.txt", sha256 := "9d3f985391f7110e82ff2d09d09468bcea0c9939be673bde1fcb4116d2d82205", trechoExato := "Art. 10. Sendo o requerimento para tombamento, solicitado por qualquer", inicio := 6482, fim := 6552, linhaInicio := 157, linhaFim := 157, ponteiroJson := "" }]
theorem salto_art_093ffa353eb6560a : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_093ffa353eb6560a_evidencias ((BrLaw.saltos [100, 200, 300, 400, 600, 700, 800, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 2600, 2700, 2800, 2900, 3000, 3100]).contains (800, 1000) = true) := by decide +kernel

end BrLaw.Achados.Gua
