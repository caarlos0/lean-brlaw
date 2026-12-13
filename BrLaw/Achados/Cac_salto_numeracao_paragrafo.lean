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
def salto_par_55ff6d313f56b59b_evidencias : List BrLaw.Evidencia.FonteTrecho := [{ papel := "paragrafo_anterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2022-10-27;28", sourceId := 354, snapshot := "txt/354.txt", sha256 := "159264a19b2ad13b29a2bdd74059133cf810401cec5e1f32b266ae3aa4debf6e", trechoExato := "§1\"", inicio := 7570, fim := 7573, linhaInicio := 144, linhaFim := 144, ponteiroJson := "" }, { papel := "paragrafo_posterior", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;cascavel:municipal:resolucao:2022-10-27;28", sourceId := 354, snapshot := "txt/354.txt", sha256 := "159264a19b2ad13b29a2bdd74059133cf810401cec5e1f32b266ae3aa4debf6e", trechoExato := "§4o (R.evogado)\"", inicio := 7580, fim := 7596, linhaInicio := 148, linhaFim := 148, ponteiroJson := "" }]
theorem salto_par_55ff6d313f56b59b : BrLaw.Evidencia.RegraSobreDadosExtraidos salto_par_55ff6d313f56b59b_evidencias ((BrLaw.saltos [100, 400]).contains (100, 400) = true) := by decide +kernel

end BrLaw.Achados.Cac
