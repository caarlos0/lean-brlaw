import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Tol

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Tol

-- LO 2515/2022 | verificada_no_kernel | Publicação (20221110) anterior à sanção (20221111)
def pub_ant_0edaa756ddfda7a5_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-11-11;2515", sourceId := 2361, snapshot := "catalog.json?source_id=2361", sha256 := "847e13de5244264e4a7c93073741bac2c1ff4f5e13c9ccec65af0aee446d030c", trechoExato := "\"data\":\"2022-11-11\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_0edaa756ddfda7a5_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-11-11;2515", sourceId := 2361, snapshot := "catalog.json?source_id=2361", sha256 := "847e13de5244264e4a7c93073741bac2c1ff4f5e13c9ccec65af0aee446d030c", trechoExato := "\"data_publicacao\":\"2022-11-10\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_0edaa756ddfda7a5 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_0edaa756ddfda7a5_evidencia_sancao pub_ant_0edaa756ddfda7a5_evidencia_publicacao 20221111 20221110 := by decide +kernel

-- LO 2492/2022 | verificada_no_kernel | Publicação (20220914) anterior à sanção (20220921)
def pub_ant_1403a6687d201b07_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-09-21;2492", sourceId := 2337, snapshot := "catalog.json?source_id=2337", sha256 := "a611b08612cb05a02515c3b62b79f08ac3e86d364a6887465422c3745b7a0be2", trechoExato := "\"data\":\"2022-09-21\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_1403a6687d201b07_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-09-21;2492", sourceId := 2337, snapshot := "catalog.json?source_id=2337", sha256 := "a611b08612cb05a02515c3b62b79f08ac3e86d364a6887465422c3745b7a0be2", trechoExato := "\"data_publicacao\":\"2022-09-14\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_1403a6687d201b07 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_1403a6687d201b07_evidencia_sancao pub_ant_1403a6687d201b07_evidencia_publicacao 20220921 20220914 := by decide +kernel

-- LO 115/2021 | verificada_no_kernel | Publicação (20211227) anterior à sanção (20221223)
def pub_ant_209e77bbb8109598_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-12-23;115", sourceId := 1924, snapshot := "catalog.json?source_id=1924", sha256 := "225423661f0269e290877e4cdc5425a4b378ae58375f562f372191c2fb6b75c7", trechoExato := "\"data\":\"2022-12-23\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_209e77bbb8109598_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-12-23;115", sourceId := 1924, snapshot := "catalog.json?source_id=1924", sha256 := "225423661f0269e290877e4cdc5425a4b378ae58375f562f372191c2fb6b75c7", trechoExato := "\"data_publicacao\":\"2021-12-27\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_209e77bbb8109598 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_209e77bbb8109598_evidencia_sancao pub_ant_209e77bbb8109598_evidencia_publicacao 20221223 20211227 := by decide +kernel

-- LO 117/2021 | verificada_no_kernel | Publicação (20211231) anterior à sanção (20221223)
def pub_ant_71c2de02d97034aa_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-12-23;117", sourceId := 1926, snapshot := "catalog.json?source_id=1926", sha256 := "faa2fcccfce9d3da585b077b050e8912d95a8027c0edacfc0729c9eb8b14c67f", trechoExato := "\"data\":\"2022-12-23\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_71c2de02d97034aa_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2022-12-23;117", sourceId := 1926, snapshot := "catalog.json?source_id=1926", sha256 := "faa2fcccfce9d3da585b077b050e8912d95a8027c0edacfc0729c9eb8b14c67f", trechoExato := "\"data_publicacao\":\"2021-12-31\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_71c2de02d97034aa : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_71c2de02d97034aa_evidencia_sancao pub_ant_71c2de02d97034aa_evidencia_publicacao 20221223 20211231 := by decide +kernel

-- LO 2640/2023 | verificada_no_kernel | Publicação (20230816) anterior à sanção (20230817)
def pub_ant_b6b55ed8900c47db_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-08-17;2640", sourceId := 2507, snapshot := "catalog.json?source_id=2507", sha256 := "39a828b9a35b0066b64fb476294cc96b3ca5ea683333db954dc7978d8512509b", trechoExato := "\"data\":\"2023-08-17\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_b6b55ed8900c47db_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2023-08-17;2640", sourceId := 2507, snapshot := "catalog.json?source_id=2507", sha256 := "39a828b9a35b0066b64fb476294cc96b3ca5ea683333db954dc7978d8512509b", trechoExato := "\"data_publicacao\":\"2023-08-16\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_b6b55ed8900c47db : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_b6b55ed8900c47db_evidencia_sancao pub_ant_b6b55ed8900c47db_evidencia_publicacao 20230817 20230816 := by decide +kernel

-- LO 64/2016 | verificada_no_kernel | Publicação (20160323) anterior à sanção (20160621)
def pub_ant_d92eae952bf7e615_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-06-21;64", sourceId := 906, snapshot := "catalog.json?source_id=906", sha256 := "ffaf396d93b5e369eaf55c94a129885d61722fd1bec42528849dad3c20ceda46", trechoExato := "\"data\":\"2016-06-21\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_d92eae952bf7e615_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;toledo:municipal:lei:2016-06-21;64", sourceId := 906, snapshot := "catalog.json?source_id=906", sha256 := "ffaf396d93b5e369eaf55c94a129885d61722fd1bec42528849dad3c20ceda46", trechoExato := "\"data_publicacao\":\"2016-03-23\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_d92eae952bf7e615 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_d92eae952bf7e615_evidencia_sancao pub_ant_d92eae952bf7e615_evidencia_publicacao 20160621 20160323 := by decide +kernel

end BrLaw.Achados.Tol
