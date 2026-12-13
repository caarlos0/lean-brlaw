import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tributario

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LC 74/2024 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=contribuicao): publicação 2024-08-01, efeitos 2024-08-01 (CF/88 art. 150, III)
def ant_trib_6f939bb338bceecd_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-08-01;74", sourceId := 592735544730, snapshot := "txt/592735544730.txt", sha256 := "062818b5899c4cd4f2652d268c052304868ce60ce13bb0b52274a412e8ebdd83", trechoExato := "“Art. 172. Fica instituída no Município de Mercedes a Contribuição para Custeio\n      do Serviço de Iluminação Pública – CIP, prevista no artigo 149-A da Constituição\n      Federal, destinada a cobrir as despesas com a energia elétrica consumida e com", inicio := 765, fim := 1016, linhaInicio := 20, linhaFim := 22, ponteiroJson := "" }
def ant_trib_6f939bb338bceecd_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-08-01;74", sourceId := 592735544730, snapshot := "txt/592735544730.txt", sha256 := "062818b5899c4cd4f2652d268c052304868ce60ce13bb0b52274a412e8ebdd83", trechoExato := "Esta Lei Complementar entra em vigor na data de sua publicação.", inicio := 1319, fim := 1382, linhaInicio := 28, linhaFim := 28, ponteiroJson := "" }
def ant_trib_6f939bb338bceecd_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-08-01;74", sourceId := 592735544730, snapshot := "catalog.json?source_id=592735544730", sha256 := "ed1390fe7a4722ed4d7be32bf60655024ab82c19bd3d2441328fbf44b0ad196c", trechoExato := "\"data_publicacao\":\"2024-08-01\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem ant_trib_6f939bb338bceecd : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_6f939bb338bceecd_tributo ant_trib_6f939bb338bceecd_vigencia ant_trib_6f939bb338bceecd_publicacao ⟨BrLaw.Regras.Data.mk 2024 8 1, BrLaw.Regras.Data.mk 2024 8 1, .contribuicao, true⟩ := by decide +kernel

-- LC 47/2019 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=iptuAliquota): publicação 2019-09-19, efeitos 2019-09-19 (CF/88 art. 150, III)
def ant_trib_f526044a502a6944_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "f372f2ea63cab5f24359901e2481f8c4574b58fe9eab1f234cfe10232972d963", trechoExato := "Município aplicará alíquotas progressivas de IPTU, majoradas anualmente, pelo", inicio := 87370, fim := 87447, linhaInicio := 1685, linhaFim := 1685, ponteiroJson := "" }
def ant_trib_f526044a502a6944_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "f372f2ea63cab5f24359901e2481f8c4574b58fe9eab1f234cfe10232972d963", trechoExato := "Esta Lei entra em vigor na data de sua publicação.", inicio := 147740, fim := 147790, linhaInicio := 2745, linhaFim := 2745, ponteiroJson := "" }
def ant_trib_f526044a502a6944_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "catalog.json?source_id=333373280264", sha256 := "386b97c832979a9726727731abbe9fb762ba87b540f62b35e7eca5ac19bd96cf", trechoExato := "\"data\":\"2019-09-19\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem ant_trib_f526044a502a6944 : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_f526044a502a6944_tributo ant_trib_f526044a502a6944_vigencia ant_trib_f526044a502a6944_publicacao ⟨BrLaw.Regras.Data.mk 2019 9 19, BrLaw.Regras.Data.mk 2019 9 19, .iptuAliquota, true⟩ := by decide +kernel

end BrLaw.Achados.Mer
