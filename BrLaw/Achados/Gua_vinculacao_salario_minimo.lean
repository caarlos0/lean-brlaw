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

-- LO 2346/2024 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20240320)
def vinc_sm_2918b2698f390aad_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2024-03-20;2346", sourceId := 13, snapshot := "txt/13.txt", sha256 := "e8774678fcb6b0e1bf628aa4c6002203ba3a2a62bd1802a6906851d8b782575a", trechoExato := "auxílio a ser concedido será equivalente a 01 (um) salário-mínimo", inicio := 9516, fim := 9581, linhaInicio := 75, linhaFim := 75, ponteiroJson := "" }
def vinc_sm_2918b2698f390aad_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2024-03-20;2346", sourceId := 13, snapshot := "catalog.json?source_id=13", sha256 := "153008f9f8b43fcf5547f37bc80de4e5649cd8c9e1bd62543e9cb857b79f6c2b", trechoExato := "\"data\":\"2024-03-20\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_2918b2698f390aad : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_2918b2698f390aad_clausula vinc_sm_2918b2698f390aad_data ⟨20240320, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1170/2000 | verificada_no_kernel | Vinculação ao salário mínimo (300% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20001005)
def vinc_sm_5beb3e2cb483b897_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2000-10-05;1170", sourceId := 2045, snapshot := "txt/2045.txt", sha256 := "36449e7b6f48e2719db0a4838e8924d0c3d4883206b3c515bbe8b215a568650d", trechoExato := "auxílio alimentação a todos os servidores públicos municipais que percebam até três (03) salários mínimos", inicio := 9, fim := 114, linhaInicio := 1, linhaFim := 1, ponteiroJson := "" }
def vinc_sm_5beb3e2cb483b897_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2000-10-05;1170", sourceId := 2045, snapshot := "catalog.json?source_id=2045", sha256 := "9559c70fb3bfc9b90dd72d1269ea4981457cc9195ac0a5177415ec78cf094a8b", trechoExato := "\"data\":\"2000-10-05\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_5beb3e2cb483b897 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_5beb3e2cb483b897_clausula vinc_sm_5beb3e2cb483b897_data ⟨20001005, .indexadorAuxilioBolsaTaxa, 30000⟩ := by decide +kernel

-- LO 2475/2026 | verificada_no_kernel | Vinculação ao salário mínimo (100% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20260427)
def vinc_sm_77bdc3e3d5a5aeb7_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2026-04-27;2475", sourceId := 2727, snapshot := "txt/2727.txt", sha256 := "daba4fd4163a9062e98b4fb857f0c5a05bcf97871df57d84ac3f67faa0ddb47a", trechoExato := "auxílio a ser concedido será equivalente a 01 (um) salário-mínimo", inicio := 373, fim := 438, linhaInicio := 4, linhaFim := 4, ponteiroJson := "" }
def vinc_sm_77bdc3e3d5a5aeb7_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2026-04-27;2475", sourceId := 2727, snapshot := "catalog.json?source_id=2727", sha256 := "db67efb32cdcccbe9afb24377e4f950050bd0c9b96e45e23e6d176d1494f843f", trechoExato := "\"data\":\"2026-04-27\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_77bdc3e3d5a5aeb7 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_77bdc3e3d5a5aeb7_clausula vinc_sm_77bdc3e3d5a5aeb7_data ⟨20260427, .indexadorAuxilioBolsaTaxa, 10000⟩ := by decide +kernel

-- LO 1950/2015 | verificada_no_kernel | Vinculação ao salário mínimo (300% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20151008)
def vinc_sm_84f148d33d7ed5cd_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-10-08;1950", sourceId := 198, snapshot := "txt/198.txt", sha256 := "b8cdc3fc3378638e9d90927d83c96f4c078c4583fd9ce7ea7384373e76aacf9f", trechoExato := "Art. 1º. Fica o Poder Executivo Municipal autorizado a fornecer a todos os servidores públicos municipais, ativos e pensionistas, que percebam até três (03) salários mínimos nacionais mensais, o cartão auxílio", inicio := 258, fim := 467, linhaInicio := 3, linhaFim := 3, ponteiroJson := "" }
def vinc_sm_84f148d33d7ed5cd_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-10-08;1950", sourceId := 198, snapshot := "catalog.json?source_id=198", sha256 := "675ee3fcbf4de63568245460b74fb8b997829fe6a1b80134f284159d7eb460c8", trechoExato := "\"data\":\"2015-10-08\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_84f148d33d7ed5cd : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_84f148d33d7ed5cd_clausula vinc_sm_84f148d33d7ed5cd_data ⟨20151008, .indexadorAuxilioBolsaTaxa, 30000⟩ := by decide +kernel

-- LO 2043/2018 | verificada_no_kernel | Vinculação ao salário mínimo (300% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20180314)
def vinc_sm_bf4e2fecf4acffa9_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2018-03-14;2043", sourceId := 167, snapshot := "txt/167.txt", sha256 := "1b981265be1572baf831d69ca2d608406ff99b864dcffb1e954612ac251340f4", trechoExato := "auxílio alimentação será concedido a todos os servidores\npúblicos municipais, ativos e pensionistas, no valor de R$ 240,00 (duzentos e quarenta reais), que\npercebam até três (03) salários mínimos", inicio := 318, fim := 513, linhaInicio := 8, linhaFim := 10, ponteiroJson := "" }
def vinc_sm_bf4e2fecf4acffa9_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2018-03-14;2043", sourceId := 167, snapshot := "catalog.json?source_id=167", sha256 := "42533edd2d6d5b9c19e204517fd6098de572b70c2c061aa77bbb83800faabfbf", trechoExato := "\"data\":\"2018-03-14\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_bf4e2fecf4acffa9 : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_bf4e2fecf4acffa9_clausula vinc_sm_bf4e2fecf4acffa9_data ⟨20180314, .indexadorAuxilioBolsaTaxa, 30000⟩ := by decide +kernel

-- LO 2391/2025 | verificada_no_kernel | Vinculação ao salário mínimo (300% do SM) vedada pela CF/88 art. 7º, IV e Súmula Vinculante 4/STF (20250217)
def vinc_sm_dec1e3dfaa06d54d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vinculacao_salario_minimo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2025-02-17;2391", sourceId := 1310, snapshot := "txt/1310.txt", sha256 := "10f1b296f37cd167cb3fbc60524571fd04471d6b34c3863b891f624512185dfe", trechoExato := "auxílio alimentação será concedido a todos os servidores públicos municipais, ativos e pensionistas, no valor de R$ 500,00 (quinhentos reais), que percebam até três (04) salários mínimos", inicio := 341, fim := 527, linhaInicio := 4, linhaFim := 4, ponteiroJson := "" }
def vinc_sm_dec1e3dfaa06d54d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2025-02-17;2391", sourceId := 1310, snapshot := "catalog.json?source_id=1310", sha256 := "e5e3f0e6115c262cfcb131fdb4e0ee4b4404aa9214a8c36bd86f5d3d1cf5ba2e", trechoExato := "\"data\":\"2025-02-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vinc_sm_dec1e3dfaa06d54d : BrLaw.Evidencia.VinculacaoSalarioMinimoConfere vinc_sm_dec1e3dfaa06d54d_clausula vinc_sm_dec1e3dfaa06d54d_data ⟨20250217, .indexadorAuxilioBolsaTaxa, 30000⟩ := by decide +kernel

end BrLaw.Achados.Gua
