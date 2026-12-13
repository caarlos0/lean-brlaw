import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LO 1935/2015 | verificada_no_kernel | Publicação (20140504) anterior à sanção (20150504)
def pub_ant_580cb19c1b786fdd_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-05-04;1935", sourceId := 183, snapshot := "catalog.json?source_id=183", sha256 := "7c972a3663b9746b9e9a2ee3275beb523f64d496f82dfe237733517198c901f8", trechoExato := "\"data\":\"2015-05-04\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_580cb19c1b786fdd_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2015-05-04;1935", sourceId := 183, snapshot := "catalog.json?source_id=183", sha256 := "7c972a3663b9746b9e9a2ee3275beb523f64d496f82dfe237733517198c901f8", trechoExato := "\"data_publicacao\":\"2014-05-04\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_580cb19c1b786fdd : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_580cb19c1b786fdd_evidencia_sancao pub_ant_580cb19c1b786fdd_evidencia_publicacao 20150504 20140504 := by decide +kernel

-- LO 2472/2026 | verificada_no_kernel | Publicação (20260424) anterior à sanção (20260427)
def pub_ant_bb3838cd054b52ff_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2026-04-27;2472", sourceId := 2724, snapshot := "catalog.json?source_id=2724", sha256 := "25ab730caa7d9a8f67ab624297c1c016279a77f7f62d3efb1b3a7797c64a7527", trechoExato := "\"data\":\"2026-04-27\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_bb3838cd054b52ff_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2026-04-27;2472", sourceId := 2724, snapshot := "catalog.json?source_id=2724", sha256 := "25ab730caa7d9a8f67ab624297c1c016279a77f7f62d3efb1b3a7797c64a7527", trechoExato := "\"data_publicacao\":\"2026-04-24\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_bb3838cd054b52ff : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_bb3838cd054b52ff_evidencia_sancao pub_ant_bb3838cd054b52ff_evidencia_publicacao 20260427 20260424 := by decide +kernel

-- LO 2511/2026 | verificada_no_kernel | Publicação (20261202) anterior à sanção (20261203)
def pub_ant_c8a2b4083750bab1_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2026-12-03;2511", sourceId := 2776, snapshot := "catalog.json?source_id=2776", sha256 := "53f60dc0ad2f1bbafdcc96603a0c4bf7649f75e0de189850fda4b3799de73261", trechoExato := "\"data\":\"2026-12-03\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_c8a2b4083750bab1_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2026-12-03;2511", sourceId := 2776, snapshot := "catalog.json?source_id=2776", sha256 := "53f60dc0ad2f1bbafdcc96603a0c4bf7649f75e0de189850fda4b3799de73261", trechoExato := "\"data_publicacao\":\"2026-12-02\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_c8a2b4083750bab1 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_c8a2b4083750bab1_evidencia_sancao pub_ant_c8a2b4083750bab1_evidencia_publicacao 20261203 20261202 := by decide +kernel

-- LO 2210/2022 | verificada_no_kernel | Publicação (20210121) anterior à sanção (20220120)
def pub_ant_f51c432ba16e6098_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2022-01-20;2210", sourceId := 469, snapshot := "catalog.json?source_id=469", sha256 := "461b3abb4949879f10a26fc65fbf005eacf31d0c2670586d64c7efadbcee15cd", trechoExato := "\"data\":\"2022-01-20\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_f51c432ba16e6098_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;guaira:municipal:lei:2022-01-20;2210", sourceId := 469, snapshot := "catalog.json?source_id=469", sha256 := "461b3abb4949879f10a26fc65fbf005eacf31d0c2670586d64c7efadbcee15cd", trechoExato := "\"data_publicacao\":\"2021-01-21\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_f51c432ba16e6098 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_f51c432ba16e6098_evidencia_sancao pub_ant_f51c432ba16e6098_evidencia_publicacao 20220120 20210121 := by decide +kernel

end BrLaw.Achados.Gua
