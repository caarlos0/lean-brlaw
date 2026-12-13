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

-- LO 1954/2026 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20260317)
def vinc_sm_11643e242407ad46_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2026-03-17;1954", sourceId := 733783021993, snapshot := "txt/733783021993.txt", sha256 := "b1315bdd66804d21c3b61ecf28ad20d8d639779bbd10b9b42ab6b6dea28272e5", trechoExato := "vencimentos são\nfixados com base no salário mínimo", inicio := 2184, fim := 2234, linhaInicio := 39, linhaFim := 40, ponteiroJson := "" }
def vinc_sm_11643e242407ad46_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2026-03-17;1954", sourceId := 733783021993, snapshot := "catalog.json?source_id=733783021993", sha256 := "fe863352e3cf09c1aa7c8a1e069f9e71fed9347abaf05c59f965944ecb182235", trechoExato := "\"data\":\"2026-03-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_11643e242407ad46 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_11643e242407ad46_clausula vinc_sm_11643e242407ad46_data ⟨20260317, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1828/2024 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20240326)
def vinc_sm_339d3d7efa9207d8_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2024-03-26;1828", sourceId := 560302543638, snapshot := "txt/560302543638.txt", sha256 := "032638dfdde5f7e87fceaeb5cb67a66c9c592176901b4741963f395400634dbe", trechoExato := "vencimentos são\nfixados com base no salário mínimo", inicio := 1801, fim := 1851, linhaInicio := 38, linhaFim := 39, ponteiroJson := "" }
def vinc_sm_339d3d7efa9207d8_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2024-03-26;1828", sourceId := 560302543638, snapshot := "catalog.json?source_id=560302543638", sha256 := "3b426fcaf7daf2f05b66277f72fc1e413865fd465d17204738672e2fb45f4ba0", trechoExato := "\"data\":\"2024-03-26\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_339d3d7efa9207d8 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_339d3d7efa9207d8_clausula vinc_sm_339d3d7efa9207d8_data ⟨20240326, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 955/2010 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20100311)
def vinc_sm_606a303682bbb363_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "txt/456178155221.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "auxilio­\nfuneral, a familia devera requerer 0 beneficio ate trinta dias ap6s a realizac;ao do funeral, e 0\nressarcimento somente se dara ate 0 limite de um salario minimo", inicio := 5472, fim := 5642, linhaInicio := 94, linhaFim := 96, ponteiroJson := "" }
def vinc_sm_606a303682bbb363_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-11;955", sourceId := 456178155221, snapshot := "catalog.json?source_id=456178155221", sha256 := "4547f49862e441c20ffb4d25e36fc9d622b38881481c3d78eebcc3d55a5cf39a", trechoExato := "\"data\":\"2010-03-11\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_606a303682bbb363 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_606a303682bbb363_clausula vinc_sm_606a303682bbb363_data ⟨20100311, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 956/2010 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20100318)
def vinc_sm_8d46133f465c1f5d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "txt/891270525025.txt", sha256 := "87317a414419cc0e4721c43d3d5a028d8c0f6cd1155e81284ac7b2a81713bbda", trechoExato := "auxilio­\nfuneral, a familia devera requerer 0 beneficio ate trinta dias ap6s a realizac;ao do funeral, e 0\nressarcimento somente se dara ate 0 limite de um salario minimo", inicio := 5472, fim := 5642, linhaInicio := 94, linhaFim := 96, ponteiroJson := "" }
def vinc_sm_8d46133f465c1f5d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2010-03-18;956", sourceId := 891270525025, snapshot := "catalog.json?source_id=891270525025", sha256 := "2d26a5e7effba1ff1792e96ef4b223602d3e2693823168a04cd290e487bfd9b9", trechoExato := "\"data\":\"2010-03-18\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_8d46133f465c1f5d : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_8d46133f465c1f5d_clausula vinc_sm_8d46133f465c1f5d_data ⟨20100318, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1758/2022 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20220817)
def vinc_sm_c3353df219003545_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-08-17;1758", sourceId := 1036646998138, snapshot := "txt/1036646998138.txt", sha256 := "82ddb901772f957004885fd01d37c799ce91921b27d6e003af70989daab43452", trechoExato := "subsídio fica estabelecido no valor de um salário-mínimo", inicio := 6989, fim := 7045, linhaInicio := 125, linhaFim := 125, ponteiroJson := "" }
def vinc_sm_c3353df219003545_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2022-08-17;1758", sourceId := 1036646998138, snapshot := "catalog.json?source_id=1036646998138", sha256 := "047d32f4668c465253e90bf78f3e58927b727d1e3b6be2d853a5c1aca9556665", trechoExato := "\"data\":\"2022-08-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_c3353df219003545 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_c3353df219003545_clausula vinc_sm_c3353df219003545_data ⟨20220817, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1873/2025 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20250318)
def vinc_sm_fd1147bee4cb7216_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1873", sourceId := 138387119425, snapshot := "txt/138387119425.txt", sha256 := "d67eeaa862e54f88117c0c102becd172dc66a7b6dc5466362d85daa5874a4c13", trechoExato := "vencimentos são\nfixados com base no salário mínimo", inicio := 2372, fim := 2422, linhaInicio := 42, linhaFim := 43, ponteiroJson := "" }
def vinc_sm_fd1147bee4cb7216_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2025-03-18;1873", sourceId := 138387119425, snapshot := "catalog.json?source_id=138387119425", sha256 := "1b9bdd0c998f566f8cbc57595cd4f8b4dc7dfd774994a5fd5f7811691480cb66", trechoExato := "\"data\":\"2025-03-18\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_fd1147bee4cb7216 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_fd1147bee4cb7216_clausula vinc_sm_fd1147bee4cb7216_data ⟨20250318, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

end BrLaw.Achados.Mer
