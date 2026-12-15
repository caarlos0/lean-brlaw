import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Salario

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LO 2371/2001 | verificada_no_kernel | Vinculação ao salário mínimo (120% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20010312)
def vinc_sm_8f752f0e7ae84d68_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2001-03-12;2371", sourceId := 2024, snapshot := "txt/2024.txt", sha256 := "9e1b1b6c405d8a60201693fbad7b4457b002dd3150b16e1e5d3f782e269e69f4", trechoExato := "vencimento mensal dos operários contratados nos termos desta Lei, será correspondente a 1,2 (um vírgula dois) salário mínimo", inicio := 2411, fim := 2535, linhaInicio := 18, linhaFim := 18, ponteiroJson := "" }
def vinc_sm_8f752f0e7ae84d68_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2001-03-12;2371", sourceId := 2024, snapshot := "catalog.json?source_id=2024", sha256 := "9b476168cd0b5e3a2fe9c55667d6a4a95724de37c35490e5a58d032537a5465e", trechoExato := "\"data\":\"2001-03-12\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_8f752f0e7ae84d68 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_8f752f0e7ae84d68_clausula vinc_sm_8f752f0e7ae84d68_data ⟨20010312, .indexadorAuxilioBolsaTaxa, 12000⟩ := by decide +kernel

-- LO 5385/2024 | verificada_no_kernel | Vinculação ao salário mínimo (200% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20240325)
def vinc_sm_d552f70b18fa39ae_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2024-03-25;5385", sourceId := 1659, snapshot := "txt/1659.txt", sha256 := "7c3a226d2f1dd2448f435ba6835b32b06cb50b186ba63f73038aaee6aa8b62ef", trechoExato := "vencimento\n                     básico aos servidores de que trata esta Lei, até que seja reajustado o valor da tabela em valor igual\n                     ou superior a dois salários mínimos", inicio := 2696, fim := 2886, linhaInicio := 34, linhaFim := 36, ponteiroJson := "" }
def vinc_sm_d552f70b18fa39ae_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2024-03-25;5385", sourceId := 1659, snapshot := "catalog.json?source_id=1659", sha256 := "cf9307ab2712956ae96120c55f85437ba11ef772870e897dc7bca0e8f7d00b70", trechoExato := "\"data\":\"2024-03-25\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_d552f70b18fa39ae : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_d552f70b18fa39ae_clausula vinc_sm_d552f70b18fa39ae_data ⟨20240325, .indexadorAuxilioBolsaTaxa, 20000⟩ := by decide +kernel

-- RES 206/2026 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20261019)
def vinc_sm_e37248fe40f9eeef_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2026-10-19;206", sourceId := 4587, snapshot := "txt/4587.txt", sha256 := "8a7739d91b2036289eca87abce1f5cea7548cf12797f534d1f85c95d6a29fb4a", trechoExato := "estágio de, no máximo, 4 (quatro) semestres escolares;\n\n        [...]” (NR)\n\n        “Art. 4º A título de contraprestação pela jornada semanal de 30 (trinta) horas, fica estabelecido\n        o valor mensal de 1 (um) salário mínimo", inicio := 1917, fim := 2147, linhaInicio := 42, linhaFim := 47, ponteiroJson := "" }
def vinc_sm_e37248fe40f9eeef_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:resolucao:2026-10-19;206", sourceId := 4587, snapshot := "catalog.json?source_id=4587", sha256 := "f92fc6cc21f80b33f9cee9f922dce36b22cce0dffa31bdce5970fb00d3b87674", trechoExato := "\"data\":\"2026-10-19\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_e37248fe40f9eeef : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_e37248fe40f9eeef_clausula vinc_sm_e37248fe40f9eeef_data ⟨20261019, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

end BrLaw.Achados.Foz
