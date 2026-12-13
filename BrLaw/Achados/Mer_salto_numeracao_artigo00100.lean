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

-- LO 288/2001 | nao_verificada | Salto na numeração de artigos: Art. 3 seguido de Art. 5
def salto_art_3f782bd8028ded1e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2001-03-08;288", sourceId := 834914298833, snapshot := "txt/834914298833.txt", sha256 := "5e9d32536d14eccfd441fb9365ba4eab49ca45cce22cd7e8ef7739f1b0d0643a", trechoExato := "Artigo 3° -No prazo de 30 dias de sua realização. o Poder Executivo", inicio := 1165, fim := 1232, linhaInicio := 29, linhaFim := 29, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2001-03-08;288", sourceId := 834914298833, snapshot := "txt/834914298833.txt", sha256 := "5e9d32536d14eccfd441fb9365ba4eab49ca45cce22cd7e8ef7739f1b0d0643a", trechoExato := "Artigo5°-EstaLeientraraemvigornadatadesuapublicac;:ao,", inicio := 1417, fim := 1471, linhaInicio := 36, linhaFim := 36, ponteiroJson := "" }]
theorem salto_art_3f782bd8028ded1e : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_3f782bd8028ded1e_evidencias ((BrLaw.saltos [100, 300, 500]).contains (300, 500) = true) := by decide +kernel

-- LO 994/2010 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_b7e4a90879f93d50_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-06-24;994", sourceId := 162596752160, snapshot := "txt/162596752160.txt", sha256 := "76c7944c9e5845ae784a48ab3a3cf0cb42ca69eabe78933bed13a1b60e710525", trechoExato := "Art. 1° Esta lei dispõe sobre a criação do Conselho Municipal de Desenvolvimento", inicio := 315, fim := 395, linhaInicio := 12, linhaFim := 12, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-06-24;994", sourceId := 162596752160, snapshot := "txt/162596752160.txt", sha256 := "76c7944c9e5845ae784a48ab3a3cf0cb42ca69eabe78933bed13a1b60e710525", trechoExato := "Art. 3° 0 COMDER contara com 01 (um) Presidente, 01 (um) V,ce-Presidente, 01", inicio := 2480, fim := 2556, linhaInicio := 48, linhaFim := 48, ponteiroJson := "" }]
theorem salto_art_b7e4a90879f93d50 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_b7e4a90879f93d50_evidencias ((BrLaw.saltos [100, 300, 400, 500, 600, 700, 800, 900]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Mer
