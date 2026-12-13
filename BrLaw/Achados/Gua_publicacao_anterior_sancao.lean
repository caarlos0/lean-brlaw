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

end BrLaw.Achados.Gua
