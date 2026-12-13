import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Tecnica

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LC 1/2015 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20150427)
def rev_gen_112580a90a88aecd_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2015-04-27;1", sourceId := 228, snapshot := "txt/228.txt", sha256 := "8c6a6f18cf1eb9cdc0ece4b97f0acfdcc26c4bb7e6998c2165bcf71dab4559a4", trechoExato := "Revogam-se as disposições em contrário", inicio := 83211, fim := 83249, linhaInicio := 1176, linhaFim := 1176, ponteiroJson := "" }
def rev_gen_112580a90a88aecd_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2015-04-27;1", sourceId := 228, snapshot := "catalog.json?source_id=228", sha256 := "38830ecb60075ac7f716d2e0120fb67863d9701c702334655d4f761b5ac14074", trechoExato := "\"data\":\"2015-04-27\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_112580a90a88aecd : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_112580a90a88aecd_clausula rev_gen_112580a90a88aecd_data 20150427 := by decide +kernel

-- LO 1934/2015 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20150417)
def rev_gen_34cd5926d27ca76d_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-04-17;1934", sourceId := 182, snapshot := "txt/182.txt", sha256 := "128b8927869ab12d9882d37ad1def907357053d312a5a8241363c060b48d091e", trechoExato := "Revogam-se as disposições em contrário", inicio := 2235, fim := 2273, linhaInicio := 34, linhaFim := 34, ponteiroJson := "" }
def rev_gen_34cd5926d27ca76d_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-04-17;1934", sourceId := 182, snapshot := "catalog.json?source_id=182", sha256 := "26398f9cb08eccaec2205b439f5dc2f2bf557fb6fae85d99a8b8c11fdfebedb6", trechoExato := "\"data\":\"2015-04-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_34cd5926d27ca76d : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_34cd5926d27ca76d_clausula rev_gen_34cd5926d27ca76d_data 20150417 := by decide +kernel

-- LO 1303/2005 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20050617)
def rev_gen_4e5a73e83deb8acf_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2005-06-17;1303", sourceId := 1516, snapshot := "txt/1516.txt", sha256 := "2bf0814ddd4656884aa0fad3e0b2a193da5cfb9755e84449cb55785759e0702d", trechoExato := "revogadas as disposições em\ncontrário", inicio := 1931, fim := 1968, linhaInicio := 41, linhaFim := 42, ponteiroJson := "" }
def rev_gen_4e5a73e83deb8acf_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2005-06-17;1303", sourceId := 1516, snapshot := "catalog.json?source_id=1516", sha256 := "8008bb6dbbf26aa927f2648437b44fdc0049f60ccd6c4e45d62e2f48e9f31fdb", trechoExato := "\"data\":\"2005-06-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_4e5a73e83deb8acf : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_4e5a73e83deb8acf_clausula rev_gen_4e5a73e83deb8acf_data 20050617 := by decide +kernel

-- LO 2024/2017 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20170926)
def rev_gen_66fe0484a2f9d724_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-09-26;2024", sourceId := 178, snapshot := "txt/178.txt", sha256 := "3cf13ad6cf133f80c8cf9b634fc38df4ead57d14f430816a2139c5e326ca2d55", trechoExato := "revogadas as disposições em contrário", inicio := 267876, fim := 267913, linhaInicio := 4018, linhaFim := 4018, ponteiroJson := "" }
def rev_gen_66fe0484a2f9d724_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2017-09-26;2024", sourceId := 178, snapshot := "catalog.json?source_id=178", sha256 := "5410fb2b60bebd281c4215b2ebc06be71e693dab1439d81c30225c47efb59351", trechoExato := "\"data\":\"2017-09-26\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_66fe0484a2f9d724 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_66fe0484a2f9d724_clausula rev_gen_66fe0484a2f9d724_data 20170926 := by decide +kernel

-- LO 1678/2010 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20100531)
def rev_gen_e4a32c0968662517_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2010-05-31;1678", sourceId := 1810, snapshot := "txt/1810.txt", sha256 := "c0851ab6e510c66a7b8e52dea8a93eba007ebd02116e5ae0f9b87b25937b67fe", trechoExato := "Revogadas as disposições em contrário", inicio := 611, fim := 648, linhaInicio := 14, linhaFim := 14, ponteiroJson := "" }
def rev_gen_e4a32c0968662517_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2010-05-31;1678", sourceId := 1810, snapshot := "catalog.json?source_id=1810", sha256 := "0465bf3314f0c7f41c1304e4de27461cda44a8f9b65c14ed1a7b83b2db4a69c8", trechoExato := "\"data\":\"2010-05-31\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_e4a32c0968662517 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_e4a32c0968662517_clausula rev_gen_e4a32c0968662517_data 20100531 := by decide +kernel

-- LO 1675/2010 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20100531)
def rev_gen_e5831bcfe73541b3_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2010-05-31;1675", sourceId := 2603, snapshot := "txt/2603.txt", sha256 := "2941426e1135492a9d046a1952380877bbf156bb243417ec3e785a1203656269", trechoExato := "revogadas as disposições em contrário", inicio := 1694, fim := 1731, linhaInicio := 31, linhaFim := 31, ponteiroJson := "" }
def rev_gen_e5831bcfe73541b3_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2010-05-31;1675", sourceId := 2603, snapshot := "catalog.json?source_id=2603", sha256 := "2c69cb3d9dc83640431ef479aae9bee234f232ef6a32074daf8fc62c752eed63", trechoExato := "\"data\":\"2010-05-31\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_e5831bcfe73541b3 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_e5831bcfe73541b3_clausula rev_gen_e5831bcfe73541b3_data 20100531 := by decide +kernel

-- LO 1378/2006 | verificada_no_kernel | Cláusula genérica de revogação vedada após LC 107/2001 (20060327)
def rev_gen_f0f1efa5c94ad829_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_revogacao_generica", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-03-27;1378", sourceId := 1617, snapshot := "txt/1617.txt", sha256 := "e92147c978bcbb4dd294e47b8cb49d23473db34f62edad6c45bdbf9ba9387a9d", trechoExato := "Revogam-se as disposições em contrário", inicio := 17142, fim := 17180, linhaInicio := 307, linhaFim := 307, ponteiroJson := "" }
def rev_gen_f0f1efa5c94ad829_data : BrLaw.Evidencia.FonteTrecho := { papel := "data_norma", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2006-03-27;1378", sourceId := 1617, snapshot := "catalog.json?source_id=1617", sha256 := "7a07ff6d43e98b4217639388015075984033482bd0a5ae312067d959ec7988e2", trechoExato := "\"data\":\"2006-03-27\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem rev_gen_f0f1efa5c94ad829 : BrLaw.Evidencia.ClausulaRevogacaoGenericaConfere rev_gen_f0f1efa5c94ad829_clausula rev_gen_f0f1efa5c94ad829_data 20060327 := by decide +kernel

end BrLaw.Achados.Gua
