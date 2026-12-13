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

-- LO 930/2009 | nao_verificada | Salto na numeração de artigos: Art. 13 seguido de Art. 15
def salto_art_edba6f9a74578d88_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "artigo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-12-03;930", sourceId := 1030749040131, snapshot := "txt/1030749040131.txt", sha256 := "626b931644b02073d7abcce4442be13ff4acd7fdd6663bf03aff47d33236ba88", trechoExato := "Art. 13. Em casa de empate, sera considerado elello o candidato a dlretor mais antigo no", inicio := 11049, fim := 11137, linhaInicio := 219, linhaFim := 219, ponteiroJson := "" }, { papel := "artigo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2009-12-03;930", sourceId := 1030749040131, snapshot := "txt/1030749040131.txt", sha256 := "626b931644b02073d7abcce4442be13ff4acd7fdd6663bf03aff47d33236ba88", trechoExato := "Art. 15. As elelC;oes ocorrerao em data e horario previamente estabelecîdos pela Secretaria", inicio := 11417, fim := 11508, linhaInicio := 228, linhaFim := 228, ponteiroJson := "" }]
theorem salto_art_edba6f9a74578d88 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_art_edba6f9a74578d88_evidencias ((BrLaw.saltos [100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1200, 1300, 1500, 1600, 1700, 1800, 1900, 2100, 2200, 2300, 2600, 2700, 2800, 2900, 3000, 3100, 3200, 3300, 3400, 3500, 3600]).contains (1300, 1500) = true) := by decide +kernel

end BrLaw.Achados.Mer
