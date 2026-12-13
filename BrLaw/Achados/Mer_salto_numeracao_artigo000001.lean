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

-- LO 952/2010 | nao_verificada | Salto na numeração de artigos: Art. 1 seguido de Art. 3
def salto_art_3d9b1318d32ce3a1_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;952", sourceId := 789693126432, snapshot := "txt/789693126432.txt", sha256 := "1b0c0b432f684a53ea733bd74ca5e35d9607bc14c34d29b5bc8762b6f887c257", trechoExato := "Art. 1° Fica o Poder Executivo Municipal autorizado a abrir no corrente exercicio financeiro, Crédito", inicio := 682, fim := 783, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;952", sourceId := 789693126432, snapshot := "txt/789693126432.txt", sha256 := "1b0c0b432f684a53ea733bd74ca5e35d9607bc14c34d29b5bc8762b6f887c257", trechoExato := "Art. 3° • Esta Lei entra em vigor na data de sua publicação.", inicio := 1804, fim := 1864, linhaInicio := 50, linhaFim := 50, ponteiroJson := "" }]
theorem salto_art_3d9b1318d32ce3a1 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_3d9b1318d32ce3a1_evidencias ((BrLaw.saltos [100, 300]).contains (100, 300) = true) := by decide +kernel

end BrLaw.Achados.Mer
