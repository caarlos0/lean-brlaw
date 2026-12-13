import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Salario

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 2043/2018 | verificada_no_kernel | Vinculação ao salário mínimo (300% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20180314)
def vinc_sm_bf4e2fecf4acffa9_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2018-03-14;2043", sourceId := 167, snapshot := "txt/167.txt", sha256 := "1b981265be1572baf831d69ca2d608406ff99b864dcffb1e954612ac251340f4", trechoExato := "auxílio alimentação será concedido a todos os servidores\npúblicos municipais, ativos e pensionistas, no valor de R$ 240,00 (duzentos e quarenta reais), que\npercebam até três (03) salários mínimos", inicio := 318, fim := 513, linhaInicio := 8, linhaFim := 10, ponteiroJson := "" }
def vinc_sm_bf4e2fecf4acffa9_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2018-03-14;2043", sourceId := 167, snapshot := "catalog.json?source_id=167", sha256 := "42533edd2d6d5b9c19e204517fd6098de572b70c2c061aa77bbb83800faabfbf", trechoExato := "\"data\":\"2018-03-14\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_bf4e2fecf4acffa9 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_bf4e2fecf4acffa9_clausula vinc_sm_bf4e2fecf4acffa9_data ⟨20180314, .indexadorAuxilioBolsaTaxa, 30000⟩ := by decide +kernel

end BrLaw.Achados.Gua
