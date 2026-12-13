import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Salario

/-!
# BrLaw.Achados.Ero

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ero

-- LO 3578/2025 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20251209)
def vinc_sm_a46c97e465cd7e0d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-09;3578", sourceId := 838, snapshot := "txt/838.txt", sha256 := "476d97f7fe28f54bd1d2791b885b4d8fcabe11e9a6f2a557084807870f437d71", trechoExato := "Art. 6o. O valor da bolsa auxílio a ser concedido por criança ou adolescente\n        será de 01 (um) salário mínimo nacional vigente.", inicio := 903, fim := 1036, linhaInicio := 15, linhaFim := 16, ponteiroJson := "" }
def vinc_sm_a46c97e465cd7e0d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;entre.rios.do.oeste:municipal:lei:2025-12-09;3578", sourceId := 838, snapshot := "catalog.json?source_id=838", sha256 := "1f7b7b1e995a65efa5479b65a193b25d93df380c0f2b438f691b25f32ca09550", trechoExato := "\"data\":\"2025-12-09\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_a46c97e465cd7e0d : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_a46c97e465cd7e0d_clausula vinc_sm_a46c97e465cd7e0d_data ⟨20251209, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

end BrLaw.Achados.Ero
