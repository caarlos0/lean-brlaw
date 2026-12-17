import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Salario

/-!
# BrLaw.Achados.Ido

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Ido

-- LC 146/2022 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20220817)
def vinc_sm_26c249ec69501601_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.complementar:2022-08-17;146", sourceId := 4114541, snapshot := "txt/4114541.txt", sha256 := "aaf72732310a46b5532c34379904c354571cf61c2569a7cc69691fc34b96170e", trechoExato := "§ 3º. Pelo vencimento dos profissionais lotados nesses cargos estarem vinculados ao salário mínimo nacional fica consignada a reposição anual na mesma data base que entrar em vigor o novo salário mínimo nacional, excluindo os mesmos da reposição anual dos demais servidores.", inicio := 1299, fim := 1573, linhaInicio := 7, linhaFim := 7, ponteiroJson := "" }
def vinc_sm_26c249ec69501601_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.complementar:2022-08-17;146", sourceId := 4114541, snapshot := "catalog.json?source_id=4114541", sha256 := "802f0d19b611de225582bedef495af869d895e222f673d9bf200a885321b8a36", trechoExato := "\"data\":\"2022-08-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_26c249ec69501601 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_26c249ec69501601_clausula vinc_sm_26c249ec69501601_data ⟨20220817, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LC 172/2026 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20260512)
def vinc_sm_46242d6dde12c0cf_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.complementar:2026-05-12;172", sourceId := 8317799, snapshot := "txt/8317799.txt", sha256 := "56a00ddd9a060f6e08613d975744902f105d4753cfe275c53c225280bc38fa27", trechoExato := "vencimento vigente no Município seja inferior\n                       ao valor do salário mínimo", inicio := 5797, fim := 5892, linhaInicio := 95, linhaFim := 96, ponteiroJson := "" }
def vinc_sm_46242d6dde12c0cf_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei.complementar:2026-05-12;172", sourceId := 8317799, snapshot := "catalog.json?source_id=8317799", sha256 := "819d9ef65653159406e27fa00ace6f72a0f1663fd9ade54a5a24511f5fd3dfd5", trechoExato := "\"data\":\"2026-05-12\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_46242d6dde12c0cf : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_46242d6dde12c0cf_clausula vinc_sm_46242d6dde12c0cf_data ⟨20260512, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 2028/2023 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20230628)
def vinc_sm_e9299f89ca9ce340_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2023-06-28;2028", sourceId := 4928504, snapshot := "txt/4928504.txt", sha256 := "808d8c0fa89ed49cc45ac311f1f97abf05e2f33330d1048ec8d2f448db3e541e", trechoExato := "§ 6º - O valor conferido ao auxílio funeral será de 1 (um) salário mínimo vigente.", inicio := 9150, fim := 9232, linhaInicio := 52, linhaFim := 52, ponteiroJson := "" }
def vinc_sm_e9299f89ca9ce340_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;santa.catarina;ipora.do.oeste:municipal:lei:2023-06-28;2028", sourceId := 4928504, snapshot := "catalog.json?source_id=4928504", sha256 := "ea87eab77fa712b7e9dc45e3fa8579ab04f43fec7ec7ac07d7f7a8975d992b04", trechoExato := "\"data\":\"2023-06-28\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_e9299f89ca9ce340 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_e9299f89ca9ce340_clausula vinc_sm_e9299f89ca9ce340_data ⟨20230628, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

end BrLaw.Achados.Ido
