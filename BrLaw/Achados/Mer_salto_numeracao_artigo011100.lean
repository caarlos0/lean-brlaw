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

-- LO 947/2010 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 4
def salto_art_ff4b43d09a65780c_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-04;947", sourceId := 789142427859, snapshot := "txt/789142427859.txt", sha256 := "867115adb11bb214b0035452a25b02f806a69b26b886d7446b47b3741b6bebd5", trechoExato := "Art. 1° Fica o Poder Executivo Municipal autorizado a abrir no corrente exercício financeiro,", inicio := 380, fim := 473, linhaInicio := 15, linhaFim := 15, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-04;947", sourceId := 789142427859, snapshot := "txt/789142427859.txt", sha256 := "867115adb11bb214b0035452a25b02f806a69b26b886d7446b47b3741b6bebd5", trechoExato := "Art. 4° Esta Lei entra em vigor na data de sua publicação.", inicio := 1525, fim := 1583, linhaInicio := 34, linhaFim := 34, ponteiroJson := "" }]
theorem salto_art_ff4b43d09a65780c : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_ff4b43d09a65780c_evidencias ((BrLaw.saltos [100, 400]).contains (100, 400) = true) := by decide +kernel

end BrLaw.Achados.Mer
