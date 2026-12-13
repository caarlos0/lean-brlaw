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
def ant_trib_3d4f531a85a76076_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-08-01;74", sourceId := 592735544730, snapshot := "txt/592735544730.txt", sha256 := "2e68122b7db749ca1708b77ecde79e216018d50805f32c77515486bf649b2abc", trechoExato := "“Art. 172. Fica instituída no Município de Mercedes a Contribuição para Custeio \ndo Serviço de Iluminação Pública – CIP, prevista no artigo 149-A da Constituição \nFederal, destinada a cobrir as despesas com a energia elétrica consumida e com", inicio := 1005, fim := 1246, linhaInicio := 30, linhaFim := 32, ponteiroJson := "" }
def ant_trib_3d4f531a85a76076_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-08-01;74", sourceId := 592735544730, snapshot := "txt/592735544730.txt", sha256 := "2e68122b7db749ca1708b77ecde79e216018d50805f32c77515486bf649b2abc", trechoExato := "Esta Lei Complementar entra em vigor na data de sua publicação.", inicio := 1526, fim := 1589, linhaInicio := 38, linhaFim := 38, ponteiroJson := "" }
def ant_trib_3d4f531a85a76076_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2024-08-01;74", sourceId := 592735544730, snapshot := "catalog.json?source_id=592735544730", sha256 := "ed1390fe7a4722ed4d7be32bf60655024ab82c19bd3d2441328fbf44b0ad196c", trechoExato := "\"data_publicacao\":\"2024-08-01\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem ant_trib_3d4f531a85a76076 : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_3d4f531a85a76076_tributo ant_trib_3d4f531a85a76076_vigencia ant_trib_3d4f531a85a76076_publicacao ⟨BrLaw.Regras.Data.mk 2024 8 1, BrLaw.Regras.Data.mk 2024 8 1, .contribuicao, true⟩ := by decide +kernel

-- LC 47/2019 | verificada_no_kernel | Violação tributária (anterioridade_anual, noventena; espécie=iptuAliquota): publicação 2019-09-19, efeitos 2019-09-19 (CF/88 art. 150, III)
def ant_trib_aae03abd7836c937_tributo : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_tributaria", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "Município aplicará alíquotas progressivas de IPTU, majoradas anualmente, pelo", inicio := 73032, fim := 73109, linhaInicio := 1423, linhaFim := 1423, ponteiroJson := "" }
def ant_trib_aae03abd7836c937_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "txt/333373280264.txt", sha256 := "9f81d0f3ac4cedfbf125b1d35f9fba542350d767b052d9f268a714753fe89cc8", trechoExato := "Esta Lei entra em vigor na data de sua publicação.", inicio := 125128, fim := 125178, linhaInicio := 2351, linhaFim := 2351, ponteiroJson := "" }
def ant_trib_aae03abd7836c937_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "data_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei.complementar:2019-09-19;47", sourceId := 333373280264, snapshot := "catalog.json?source_id=333373280264", sha256 := "386b97c832979a9726727731abbe9fb762ba87b540f62b35e7eca5ac19bd96cf", trechoExato := "\"data\":\"2019-09-19\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem ant_trib_aae03abd7836c937 : BrLaw.Evidencia.AnterioridadeTributariaConfere ant_trib_aae03abd7836c937_tributo ant_trib_aae03abd7836c937_vigencia ant_trib_aae03abd7836c937_publicacao ⟨BrLaw.Regras.Data.mk 2019 9 19, BrLaw.Regras.Data.mk 2019 9 19, .iptuAliquota, true⟩ := by decide +kernel

end BrLaw.Achados.Mer
