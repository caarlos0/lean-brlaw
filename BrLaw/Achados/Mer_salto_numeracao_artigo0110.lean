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

-- LO 915/2009 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_9beaba6ff819a7ab_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-10-29;915", sourceId := 279911518974, snapshot := "txt/279911518974.txt", sha256 := "d7e97824f096c40fa07eb35d1205cd7eadb44038d2981dcb71a5b7b62cd14c3e", trechoExato := "Art. 1° Fica o Poder Executivo Municipal autorizado a abrir no corrente exercício financeiro, Crédito", inicio := 431, fim := 532, linhaInicio := 17, linhaFim := 17, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-10-29;915", sourceId := 279911518974, snapshot := "txt/279911518974.txt", sha256 := "d7e97824f096c40fa07eb35d1205cd7eadb44038d2981dcb71a5b7b62cd14c3e", trechoExato := "Art. 3° • Esta Lei entra em v;gor na data de 5ua publicacao.", inicio := 2645, fim := 2705, linhaInicio := 59, linhaFim := 59, ponteiroJson := "" }]
theorem salto_art_9beaba6ff819a7ab : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_9beaba6ff819a7ab_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Mer
