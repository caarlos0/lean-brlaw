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

-- LO 955/2010 | nao_verificada | Salto na numeração de artigos: Art. 7 seguido de Art. 10
def salto_art_a0772aab0a173851_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "txt/456178155221.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "Art   7° 0 beneficio eventual, na forma de auxilio-funeral,        constitui-se em uma", inicio := 5067, fim := 5153, linhaInicio := 90, linhaFim := 90, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "txt/456178155221.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "Art. 10. As provlSoes relacionadas a programas, projetos, servicos e beneficios", inicio := 6556, fim := 6635, linhaInicio := 114, linhaFim := 114, ponteiroJson := "" }]
theorem salto_art_a0772aab0a173851 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_a0772aab0a173851_evidencias ((BrLaw.saltos [100, 2000, 300, 400, 500, 600, 700, 1000, 1100, 1300, 1400, 1500, 1700, 100, 1900]).contains (700, 1000) = true) := by decide +kernel

-- LO 792/2008 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 4
def salto_art_ac12c7a98bf38b09_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-11-13;792", sourceId := 317699338745, snapshot := "txt/317699338745.txt", sha256 := "a753f04d4102a51fbf83cd0fb03509ec2ff2a14af26d7589b3b573c5f14f64c7", trechoExato := "Art. 1° O inciso IV, do art. 2° da Lei n° 419, de 25 de fevereiro de 2005 passa a vigorar", inicio := 479, fim := 568, linhaInicio := 14, linhaFim := 14, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2008-11-13;792", sourceId := 317699338745, snapshot := "txt/317699338745.txt", sha256 := "a753f04d4102a51fbf83cd0fb03509ec2ff2a14af26d7589b3b573c5f14f64c7", trechoExato := "Art. 4° A alteraçao da Estrutura Administrativa proposta por esta lei será implantada de", inicio := 2023, fim := 2111, linhaInicio := 45, linhaFim := 45, ponteiroJson := "" }]
theorem salto_art_ac12c7a98bf38b09 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_ac12c7a98bf38b09_evidencias ((BrLaw.saltos [100, 400, 500]).contains (100, 400) = true) := by decide +kernel

end BrLaw.Achados.Mer
