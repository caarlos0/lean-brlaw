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

-- LO 2741/2003 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_2ec5bdf28cef86e0_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-03-21;2741", sourceId := 4835, snapshot := "txt/4835.txt", sha256 := "84d181d2092723e335fa3703cfbdd864b10a5ef89f9c600f352d252cdccfe405", trechoExato := "Art. 1° O C0rUunto Habitacional denominado COHAP AR lII, através do Decreto", inicio := 594, fim := 669, linhaInicio := 17, linhaFim := 17, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2003-03-21;2741", sourceId := 4835, snapshot := "txt/4835.txt", sha256 := "84d181d2092723e335fa3703cfbdd864b10a5ef89f9c600f352d252cdccfe405", trechoExato := "Art. 3° Esta Lei entra em vigor na data de sua publicação.", inicio := 987, fim := 1045, linhaInicio := 25, linhaFim := 25, ponteiroJson := "" }]
theorem salto_art_2ec5bdf28cef86e0 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_2ec5bdf28cef86e0_evidencias ((BrLaw.saltos [100, 300, 400]).contains (100, 300) = true) := by decide +kernel

-- LO 3419/2007 | nao_verificada | Salto na numeração de artigos: Art. 4 seguido de Art. 6
def salto_art_763493dcf2aca2cf_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2007-12-19;3419", sourceId := 4327, snapshot := "txt/4327.txt", sha256 := "38bf1fca79b099d9e626eb19b9a185a57c71f4b5e17ad33e512f4e2eca3fadb6", trechoExato := "Art. 4º O Conselho Municipal dos Direitos da Pessoa com Deficiência será um órgão de caráter", inicio := 3036, fim := 3128, linhaInicio := 76, linhaFim := 76, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2007-12-19;3419", sourceId := 4327, snapshot := "txt/4327.txt", sha256 := "38bf1fca79b099d9e626eb19b9a185a57c71f4b5e17ad33e512f4e2eca3fadb6", trechoExato := "Art. 6º O mandato do Presidente e dos demais membros do Conselho Municipal dos Direitos da", inicio := 7090, fim := 7180, linhaInicio := 155, linhaFim := 155, ponteiroJson := "" }]
theorem salto_art_763493dcf2aca2cf : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_763493dcf2aca2cf_evidencias ((BrLaw.saltos [100, 200, 300, 400, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700]).contains (400, 600) = true) := by decide +kernel

-- LO 2644/2002 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_a12c5b6af8637cda_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2002-09-03;2644", sourceId := 5024, snapshot := "txt/5024.txt", sha256 := "346966e118c6c05dcfc8a22e4cfae16799444233c18597224bad66029b44bf2f", trechoExato := "Art. 1° Os estabelecimentos bancários e demais instituições, públicas ou privadas, que", inicio := 732, fim := 818, linhaInicio := 18, linhaFim := 18, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2002-09-03;2644", sourceId := 5024, snapshot := "txt/5024.txt", sha256 := "346966e118c6c05dcfc8a22e4cfae16799444233c18597224bad66029b44bf2f", trechoExato := "Art. 3° A infração ao disposto nesta Lei sujeita o estabelecimento a multa diária de dez", inicio := 1423, fim := 1511, linhaInicio := 29, linhaFim := 29, ponteiroJson := "" }]
theorem salto_art_a12c5b6af8637cda : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_a12c5b6af8637cda_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Foz
