import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Salario

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 1828/2024 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20240326)
def vinc_sm_0834cf6422b01197_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2024-03-26;1828", sourceId := 560302543638, snapshot := "txt/560302543638.txt", sha256 := "87940ebf23d199e31ebcda86489e75a301f39e606b9515999a0fc4be36d5ffbe", trechoExato := "vencimentos são \nfixados com base no salário mínimo", inicio := 1904, fim := 1955, linhaInicio := 44, linhaFim := 45, ponteiroJson := "" }
def vinc_sm_0834cf6422b01197_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2024-03-26;1828", sourceId := 560302543638, snapshot := "catalog.json?source_id=560302543638", sha256 := "3b426fcaf7daf2f05b66277f72fc1e413865fd465d17204738672e2fb45f4ba0", trechoExato := "\"data\":\"2024-03-26\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_0834cf6422b01197 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_0834cf6422b01197_clausula vinc_sm_0834cf6422b01197_data ⟨20240326, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1758/2022 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20220817)
def vinc_sm_3dce48f792b270a3_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-08-17;1758", sourceId := 1036646998138, snapshot := "txt/1036646998138.txt", sha256 := "cae1215386bf5c1a10e6c9a37804ebd11ca4bb99110ba219cbd6b9d26de25067", trechoExato := "subsídio fica estabelecido no valor de um salário-mínimo", inicio := 6217, fim := 6273, linhaInicio := 116, linhaFim := 116, ponteiroJson := "" }
def vinc_sm_3dce48f792b270a3_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-08-17;1758", sourceId := 1036646998138, snapshot := "catalog.json?source_id=1036646998138", sha256 := "047d32f4668c465253e90bf78f3e58927b727d1e3b6be2d853a5c1aca9556665", trechoExato := "\"data\":\"2022-08-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_3dce48f792b270a3 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_3dce48f792b270a3_clausula vinc_sm_3dce48f792b270a3_data ⟨20220817, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1954/2026 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20260317)
def vinc_sm_65d742713472a36c_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2026-03-17;1954", sourceId := 733783021993, snapshot := "txt/733783021993.txt", sha256 := "3ceee6c495de0bfa87c87977989fd00b815de5ba05d3ff4c1dab45a3dfbbf7dd", trechoExato := "vencimentos são \nfixados com base no salário mínimo", inicio := 2070, fim := 2121, linhaInicio := 48, linhaFim := 49, ponteiroJson := "" }
def vinc_sm_65d742713472a36c_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2026-03-17;1954", sourceId := 733783021993, snapshot := "catalog.json?source_id=733783021993", sha256 := "fe863352e3cf09c1aa7c8a1e069f9e71fed9347abaf05c59f965944ecb182235", trechoExato := "\"data\":\"2026-03-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_65d742713472a36c : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_65d742713472a36c_clausula vinc_sm_65d742713472a36c_data ⟨20260317, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 955/2010 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20100311)
def vinc_sm_d0ca3e5401a69714_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "txt/456178155221.txt", sha256 := "7e5a1729e95def2c7ea4686537bb8ba00b95c149418f7c07cd5c62da10912f4f", trechoExato := "auxilio­\nfuneral, a familia devera requerer 0 beneficio ate trinta dias ap6s a realizac;ao do funeral, e 0\nressarcimento somente se dara ate 0 limite de um salario minimo", inicio := 4423, fim := 4593, linhaInicio := 69, linhaFim := 71, ponteiroJson := "" }
def vinc_sm_d0ca3e5401a69714_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "catalog.json?source_id=456178155221", sha256 := "4547f49862e441c20ffb4d25e36fc9d622b38881481c3d78eebcc3d55a5cf39a", trechoExato := "\"data\":\"2010-03-11\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_d0ca3e5401a69714 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_d0ca3e5401a69714_clausula vinc_sm_d0ca3e5401a69714_data ⟨20100311, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 956/2010 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20100318)
def vinc_sm_d1759c2da871040e_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "7e5a1729e95def2c7ea4686537bb8ba00b95c149418f7c07cd5c62da10912f4f", trechoExato := "auxilio­\nfuneral, a familia devera requerer 0 beneficio ate trinta dias ap6s a realizac;ao do funeral, e 0\nressarcimento somente se dara ate 0 limite de um salario minimo", inicio := 4423, fim := 4593, linhaInicio := 69, linhaFim := 71, ponteiroJson := "" }
def vinc_sm_d1759c2da871040e_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "catalog.json?source_id=891270525025", sha256 := "2d26a5e7effba1ff1792e96ef4b223602d3e2693823168a04cd290e487bfd9b9", trechoExato := "\"data\":\"2010-03-18\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_d1759c2da871040e : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_d1759c2da871040e_clausula vinc_sm_d1759c2da871040e_data ⟨20100318, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1873/2025 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20250318)
def vinc_sm_e3732b0e3f01ebb7_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1873", sourceId := 138387119425, snapshot := "txt/138387119425.txt", sha256 := "e1ba0879315df1d229ac7226c3fa459e69d10e56926b2cb4cda3a4a732e07189", trechoExato := "vencimentos são \nfixados com base no salário mínimo", inicio := 2172, fim := 2223, linhaInicio := 51, linhaFim := 52, ponteiroJson := "" }
def vinc_sm_e3732b0e3f01ebb7_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1873", sourceId := 138387119425, snapshot := "catalog.json?source_id=138387119425", sha256 := "1b9bdd0c998f566f8cbc57595cd4f8b4dc7dfd774994a5fd5f7811691480cb66", trechoExato := "\"data\":\"2025-03-18\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_e3732b0e3f01ebb7 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_e3732b0e3f01ebb7_clausula vinc_sm_e3732b0e3f01ebb7_data ⟨20250318, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

end BrLaw.Achados.Mer
