import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Salario

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 120/2021 | verificada_no_kernel | Vinculação ao salário mínimo (80% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20211223)
def vinc_sm_a21cd83c0029bf0d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-12-23;120", sourceId := 1929, snapshot := "txt/1929.txt", sha256 := "53c6fd75ac2c560a081ae720e89ce290eb854c3f8f80b1166d2974aad39e9625", trechoExato := "taxas e demais encargos,\nrespeitando o valor limite de até 80% (oitenta por cento) do salário mínimo", inicio := 3369, fim := 3469, linhaInicio := 62, linhaFim := 63, ponteiroJson := "" }
def vinc_sm_a21cd83c0029bf0d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-12-23;120", sourceId := 1929, snapshot := "catalog.json?source_id=1929", sha256 := "c0d18cc35ffbe25cd032f7a4e28bedf9530385e5a38cd7716e113622eef038b0", trechoExato := "\"data\":\"2021-12-23\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_a21cd83c0029bf0d : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_a21cd83c0029bf0d_clausula vinc_sm_a21cd83c0029bf0d_data ⟨20211223, .indexadorAuxilioBolsaTaxa, 8000⟩ := by decide +kernel

-- LO 120/2021 | verificada_no_kernel | Vinculação ao salário mínimo (35% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20211223)
def vinc_sm_a87423bd330931fb_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-12-23;120", sourceId := 1929, snapshot := "txt/1929.txt", sha256 := "53c6fd75ac2c560a081ae720e89ce290eb854c3f8f80b1166d2974aad39e9625", trechoExato := "§ 2º - Nos últimos seis meses de sua disponibilização, em razão da\ntransição para desligamento devido ao alcance da idade de 21 (vinte e um) anos\nincompletos, o valor da Bolsa-Auxílio de que trata o inciso II do § 1º será de 35%\n(trinta e cinco por cento) do salário mínimo nacional vigente.", inicio := 6071, fim := 6362, linhaInicio := 114, linhaFim := 117, ponteiroJson := "" }
def vinc_sm_a87423bd330931fb_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2021-12-23;120", sourceId := 1929, snapshot := "catalog.json?source_id=1929", sha256 := "c0d18cc35ffbe25cd032f7a4e28bedf9530385e5a38cd7716e113622eef038b0", trechoExato := "\"data\":\"2021-12-23\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_a87423bd330931fb : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_a87423bd330931fb_clausula vinc_sm_a87423bd330931fb_data ⟨20211223, .indexadorAuxilioBolsaTaxa, 3500⟩ := by decide +kernel

end BrLaw.Achados.Tol
