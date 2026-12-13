import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- RES 28/2022 | nao_verificada | Salto na numeração de parágrafos em Art. 50: § 1º seguido de § 4º
def salto_par_d69fb3d5699865a9_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2022-10-27;28", sourceId := 354, snapshot := "txt/354.txt", sha256 := "13c6c1c194a1e1d97b62beb8234d91288b9b7db7078f1f292b951abf75b2db72", trechoExato := "§1\"", inicio := 6127, fim := 6130, linhaInicio := 109, linhaFim := 109, ponteiroJson := "" }, { papel := "paragrafo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2022-10-27;28", sourceId := 354, snapshot := "txt/354.txt", sha256 := "13c6c1c194a1e1d97b62beb8234d91288b9b7db7078f1f292b951abf75b2db72", trechoExato := "§4o (R.evogado)\"", inicio := 6131, fim := 6147, linhaInicio := 110, linhaFim := 110, ponteiroJson := "" }]
theorem salto_par_d69fb3d5699865a9 : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_par_d69fb3d5699865a9_evidencias ((BrLaw.saltos [100, 400]).contains (100, 400) = true) := by decide +kernel

end BrLaw.Achados.Cac
