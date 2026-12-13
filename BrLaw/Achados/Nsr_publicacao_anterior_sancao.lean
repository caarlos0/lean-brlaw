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

-- LO 2169/2023 | verificada_no_kernel | Publicação (2030502) anterior à sanção (20230502)
def pub_ant_77d7cf600236de9d_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-05-02;2169", sourceId := 1293996153, snapshot := "catalog.json?source_id=1293996153", sha256 := "5b8e5b2116f196d00c41668874f3c9fcad15d82c6681e088f99989f9e7a0c80e", trechoExato := "\"data\":\"2023-05-02\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_77d7cf600236de9d_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2023-05-02;2169", sourceId := 1293996153, snapshot := "catalog.json?source_id=1293996153", sha256 := "5b8e5b2116f196d00c41668874f3c9fcad15d82c6681e088f99989f9e7a0c80e", trechoExato := "\"data_publicacao\":\"0203-05-02\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_77d7cf600236de9d : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_77d7cf600236de9d_evidencia_sancao pub_ant_77d7cf600236de9d_evidencia_publicacao 20230502 2030502 := by decide +kernel

-- LO 844/2004 | verificada_no_kernel | Publicação (20040323) anterior à sanção (20040325)
def pub_ant_b751c3fc9abe08b7_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-03-25;844", sourceId := 1917911821, snapshot := "catalog.json?source_id=1917911821", sha256 := "d652856989091f48b99662e719324c76b8840c0b41ed6401ef33ed2601656aa5", trechoExato := "\"data\":\"2004-03-25\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_b751c3fc9abe08b7_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2004-03-25;844", sourceId := 1917911821, snapshot := "catalog.json?source_id=1917911821", sha256 := "d652856989091f48b99662e719324c76b8840c0b41ed6401ef33ed2601656aa5", trechoExato := "\"data_publicacao\":\"2004-03-23\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_b751c3fc9abe08b7 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_b751c3fc9abe08b7_evidencia_sancao pub_ant_b751c3fc9abe08b7_evidencia_publicacao 20040325 20040323 := by decide +kernel

end BrLaw.Achados.Nsr
