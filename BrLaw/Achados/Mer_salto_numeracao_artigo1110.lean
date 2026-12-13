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

-- LO 956/2010 | nao_verificada | Salto na numeração de artigos: Art. 7 seguido de Art. 10
def salto_art_0b3610628834325d_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "Art   7° 0 beneficio eventual, na forma de auxilio-funeral,        constitui-se em uma", inicio := 5067, fim := 5153, linhaInicio := 90, linhaFim := 90, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "Art. 10. As provlSoes relacionadas a programas, projetos, servicos e beneficios", inicio := 6556, fim := 6635, linhaInicio := 114, linhaFim := 114, ponteiroJson := "" }]
theorem salto_art_0b3610628834325d : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_0b3610628834325d_evidencias ((BrLaw.saltos [100, 2000, 300, 400, 500, 600, 700, 1000, 1100, 1300, 1400, 1500, 1700, 100, 1900]).contains (700, 1000) = true) := by decide +kernel

end BrLaw.Achados.Mer
