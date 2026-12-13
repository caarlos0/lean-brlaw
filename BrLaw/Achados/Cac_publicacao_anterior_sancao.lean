import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Cac

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Cac

-- DL 46/2021 | verificada_no_kernel | Publicação (20211001) anterior à sanção (20211027)
def pub_ant_16b44748b098827d_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2021-10-27;46", sourceId := 321, snapshot := "catalog.json?source_id=321", sha256 := "a6f35708ede65e1824392d8ecd465d594156531424cfff91b5938cfd4e8172b0", trechoExato := "\"data\":\"2021-10-27\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_16b44748b098827d_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2021-10-27;46", sourceId := 321, snapshot := "catalog.json?source_id=321", sha256 := "a6f35708ede65e1824392d8ecd465d594156531424cfff91b5938cfd4e8172b0", trechoExato := "\"data_publicacao\":\"2021-10-01\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_16b44748b098827d : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_16b44748b098827d_evidencia_sancao pub_ant_16b44748b098827d_evidencia_publicacao 20211027 20211001 := by decide +kernel

-- DL 5/2019 | verificada_no_kernel | Publicação (20190402) anterior à sanção (20190527)
def pub_ant_630ed10edae4f317_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2019-05-27;5", sourceId := 268, snapshot := "catalog.json?source_id=268", sha256 := "7722505bd0953e81f4c74432ccd75b5be7188e7d14bf3d3fe407cd9b1b33c437", trechoExato := "\"data\":\"2019-05-27\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_630ed10edae4f317_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;cascavel:municipal:decreto.legislativo:2019-05-27;5", sourceId := 268, snapshot := "catalog.json?source_id=268", sha256 := "7722505bd0953e81f4c74432ccd75b5be7188e7d14bf3d3fe407cd9b1b33c437", trechoExato := "\"data_publicacao\":\"2019-04-02\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_630ed10edae4f317 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_630ed10edae4f317_evidencia_sancao pub_ant_630ed10edae4f317_evidencia_publicacao 20190527 20190402 := by decide +kernel

end BrLaw.Achados.Cac
