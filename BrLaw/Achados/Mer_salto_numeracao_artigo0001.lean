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

-- LO 281/2000 | nao_verificada | Salto na numeração de artigos: Art. 9 seguido de Art. 11
def salto_art_d097c1b221241b9e_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "Art.    9°   .   As   prioridades   que   serâ:o   seguidas,   para", inicio := 4678, fim := 4745, linhaInicio := 157, linhaFim := 157, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2000-07-10;281", sourceId := 417132338874, snapshot := "txt/417132338874.txt", sha256 := "e3957713e28587b55a258b3546857d1184e36cf406d0e857413fa4804a840ac0", trechoExato := "Art.    11 . 05 procedimentos que Jarao parte integrante", inicio := 7934, fim := 7990, linhaInicio := 294, linhaFim := 294, ponteiroJson := "" }]
theorem salto_art_d097c1b221241b9e : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_d097c1b221241b9e_evidencias ((BrLaw.saltos [100, 200, 300, 400, 500, 800, 900, 1100, 1200, 1300, 1400, 1500, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 2600, 2700]).contains (900, 1100) = true) := by decide +kernel

end BrLaw.Achados.Mer
