import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 377/1991 | verificada_no_kernel | Publicação (19910925) anterior à sanção (19911225)
def pub_ant_100aaf7747bbcefc_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-25;377", sourceId := 1319140738, snapshot := "catalog.json?source_id=1319140738", sha256 := "c1579b2b9f2f73fdd1840d14fb4b8e2716633d86c9b7ae5548a6aa9ce8ecc2c7", trechoExato := "\"data\":\"1991-12-25\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_100aaf7747bbcefc_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1991-12-25;377", sourceId := 1319140738, snapshot := "catalog.json?source_id=1319140738", sha256 := "c1579b2b9f2f73fdd1840d14fb4b8e2716633d86c9b7ae5548a6aa9ce8ecc2c7", trechoExato := "\"data_publicacao\":\"1991-09-25\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_100aaf7747bbcefc : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_100aaf7747bbcefc_evidencia_sancao pub_ant_100aaf7747bbcefc_evidencia_publicacao 19911225 19910925 := by decide +kernel

-- LO 2169/2023 | verificada_no_kernel | Publicação (2030502) anterior à sanção (20230502)
def pub_ant_77d7cf600236de9d_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-05-02;2169", sourceId := 1293996153, snapshot := "catalog.json?source_id=1293996153", sha256 := "5b8e5b2116f196d00c41668874f3c9fcad15d82c6681e088f99989f9e7a0c80e", trechoExato := "\"data\":\"2023-05-02\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_77d7cf600236de9d_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-05-02;2169", sourceId := 1293996153, snapshot := "catalog.json?source_id=1293996153", sha256 := "5b8e5b2116f196d00c41668874f3c9fcad15d82c6681e088f99989f9e7a0c80e", trechoExato := "\"data_publicacao\":\"0203-05-02\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_77d7cf600236de9d : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_77d7cf600236de9d_evidencia_sancao pub_ant_77d7cf600236de9d_evidencia_publicacao 20230502 2030502 := by decide +kernel

-- LO 398/1992 | verificada_no_kernel | Publicação (19910218) anterior à sanção (19920218)
def pub_ant_7d842253e2655733_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1992-02-18;398", sourceId := 829599738, snapshot := "catalog.json?source_id=829599738", sha256 := "68010e64153e14d4cfef4b78720cf6169e92584c1181ff2f188d310f73bbe9f2", trechoExato := "\"data\":\"1992-02-18\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_7d842253e2655733_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1992-02-18;398", sourceId := 829599738, snapshot := "catalog.json?source_id=829599738", sha256 := "68010e64153e14d4cfef4b78720cf6169e92584c1181ff2f188d310f73bbe9f2", trechoExato := "\"data_publicacao\":\"1991-02-18\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_7d842253e2655733 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_7d842253e2655733_evidencia_sancao pub_ant_7d842253e2655733_evidencia_publicacao 19920218 19910218 := by decide +kernel

-- LO 428/1992 | verificada_no_kernel | Publicação (19920424) anterior à sanção (19920624)
def pub_ant_957876526ce799ed_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1992-06-24;428", sourceId := 2017775527, snapshot := "catalog.json?source_id=2017775527", sha256 := "00d34e87bf4056cad94ac3e64ac16b055e313f0d190d081ce32db902f35210ff", trechoExato := "\"data\":\"1992-06-24\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_957876526ce799ed_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1992-06-24;428", sourceId := 2017775527, snapshot := "catalog.json?source_id=2017775527", sha256 := "00d34e87bf4056cad94ac3e64ac16b055e313f0d190d081ce32db902f35210ff", trechoExato := "\"data_publicacao\":\"1992-04-24\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_957876526ce799ed : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_957876526ce799ed_evidencia_sancao pub_ant_957876526ce799ed_evidencia_publicacao 19920624 19920424 := by decide +kernel

-- LO 844/2004 | verificada_no_kernel | Publicação (20040323) anterior à sanção (20040325)
def pub_ant_b751c3fc9abe08b7_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-03-25;844", sourceId := 1917911821, snapshot := "catalog.json?source_id=1917911821", sha256 := "d652856989091f48b99662e719324c76b8840c0b41ed6401ef33ed2601656aa5", trechoExato := "\"data\":\"2004-03-25\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_b751c3fc9abe08b7_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-03-25;844", sourceId := 1917911821, snapshot := "catalog.json?source_id=1917911821", sha256 := "d652856989091f48b99662e719324c76b8840c0b41ed6401ef33ed2601656aa5", trechoExato := "\"data_publicacao\":\"2004-03-23\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_b751c3fc9abe08b7 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_b751c3fc9abe08b7_evidencia_sancao pub_ant_b751c3fc9abe08b7_evidencia_publicacao 20040325 20040323 := by decide +kernel

-- LO 58/1978 | verificada_no_kernel | Publicação (19781218) anterior à sanção (19781228)
def pub_ant_fc18909f8ce3f8a8_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1978-12-28;58", sourceId := 855239767, snapshot := "catalog.json?source_id=855239767", sha256 := "8f1ce8aab4b65bdb742bf809405f9fddc7a6f29fac6a901d9d5c183180281148", trechoExato := "\"data\":\"1978-12-28\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_fc18909f8ce3f8a8_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:1978-12-28;58", sourceId := 855239767, snapshot := "catalog.json?source_id=855239767", sha256 := "8f1ce8aab4b65bdb742bf809405f9fddc7a6f29fac6a901d9d5c183180281148", trechoExato := "\"data_publicacao\":\"1978-12-18\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_fc18909f8ce3f8a8 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_fc18909f8ce3f8a8_evidencia_sancao pub_ant_fc18909f8ce3f8a8_evidencia_publicacao 19781228 19781218 := by decide +kernel

end BrLaw.Achados.Nsr
