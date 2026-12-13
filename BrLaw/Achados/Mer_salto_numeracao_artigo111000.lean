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

-- LO 837/2009 | nao_verificada | Salto na numeração de artigos: Art. 2 seguido de Art. 4
def salto_art_36aa080560cf27b7_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-03-19;837", sourceId := 214380338532, snapshot := "txt/214380338532.txt", sha256 := "7a01d352e5a1889f121b87d2537ff53d27c41fe3b8f9163838829d309bb12002", trechoExato := "Artigo 2° - Para dar cobertura ao crédito a ser aberto, de conformidade com o artigo", inicio := 970, fim := 1054, linhaInicio := 30, linhaFim := 30, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-03-19;837", sourceId := 214380338532, snapshot := "txt/214380338532.txt", sha256 := "7a01d352e5a1889f121b87d2537ff53d27c41fe3b8f9163838829d309bb12002", trechoExato := "Artigo 4° • Esta Lei entra em vigor na data de sua publicação.", inicio := 1548, fim := 1610, linhaInicio := 39, linhaFim := 39, ponteiroJson := "" }]
theorem salto_art_36aa080560cf27b7 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_36aa080560cf27b7_evidencias ((BrLaw.saltos [100, 200, 400]).contains (200, 400) = true) := by decide +kernel

-- LO 956/2010 | nao_verificada | Salto na numeração de artigos: Art. 7 seguido de Art. 10
def salto_art_415705bcd5c7e91e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "7e5a1729e95def2c7ea4686537bb8ba00b95c149418f7c07cd5c62da10912f4f", trechoExato := "Art 7° 0 beneficio eventual, na forma de auxilio-funeral, constitui-se em uma", inicio := 4045, fim := 4122, linhaInicio := 65, linhaFim := 65, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "7e5a1729e95def2c7ea4686537bb8ba00b95c149418f7c07cd5c62da10912f4f", trechoExato := "Art. 10. As provlSoes relacionadas a programas, projetos, servicos e beneficios", inicio := 5415, fim := 5494, linhaInicio := 83, linhaFim := 83, ponteiroJson := "" }]
theorem salto_art_415705bcd5c7e91e : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_415705bcd5c7e91e_evidencias ((BrLaw.saltos [100, 2000, 300, 400, 500, 600, 700, 1000, 1100, 1300, 1400, 1500, 1700, 100, 1900]).contains (700, 1000) = true) := by decide +kernel

end BrLaw.Achados.Mer
