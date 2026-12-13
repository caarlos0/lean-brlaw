import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 659/2007 | verificada_no_kernel | Vigência fixa (20070701) anterior à sanção no catálogo (20070702) e à assinatura no texto (20070702), sem retroatividade expressa
def vig_ant_63913939d1fd8929_evidencia_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-02;659", sourceId := 826976664970, snapshot := "txt/826976664970.txt", sha256 := "74dbc6d5a3c39f055b57b0aa0bacefbfe898a5ffed4c7f9390dc169b9d4be5c6", trechoExato := "Esta Lei entra em vigor a partir de 01 de julho de 2007.", inicio := 623, fim := 679, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }
def vig_ant_63913939d1fd8929_evidencia_assinatura : BrLaw.Evidencia.FonteTrecho := { papel := "data_assinatura_texto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-02;659", sourceId := 826976664970, snapshot := "txt/826976664970.txt", sha256 := "74dbc6d5a3c39f055b57b0aa0bacefbfe898a5ffed4c7f9390dc169b9d4be5c6", trechoExato := "Gabinete do Prefeito do Municlpio de Mercedes, Estado do Paraná, em 02 de\njulho de 2007.", inicio := 680, fim := 768, linhaInicio := 17, linhaFim := 18, ponteiroJson := "" }
def vig_ant_63913939d1fd8929_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "data_sancao_catalogo", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-02;659", sourceId := 826976664970, snapshot := "catalog.json?source_id=826976664970", sha256 := "91a6b6684cf0643571d5ad03892db03d610536c3a683d1b718baec5116cc349d", trechoExato := "\"data\":\"2007-07-02\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vig_ant_63913939d1fd8929 : BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere vig_ant_63913939d1fd8929_evidencia_vigencia vig_ant_63913939d1fd8929_evidencia_assinatura vig_ant_63913939d1fd8929_evidencia_sancao ⟨20070701, 20070702, 20070702, false⟩ := by decide +kernel

-- LO 660/2007 | verificada_no_kernel | Vigência fixa (20070701) anterior à sanção no catálogo (20070702) e à assinatura no texto (20070702), sem retroatividade expressa
def vig_ant_fdc5c3ccc8ebd949_evidencia_vigencia : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_vigencia", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-02;660", sourceId := 288538164368, snapshot := "txt/288538164368.txt", sha256 := "8523fe454fdd03cc4f555a771a373fe8c8c494bddd7606ef0406ab208729a932", trechoExato := "Esta Lei entra em vigor a partir de 01 de julho de 2007.", inicio := 613, fim := 669, linhaInicio := 16, linhaFim := 16, ponteiroJson := "" }
def vig_ant_fdc5c3ccc8ebd949_evidencia_assinatura : BrLaw.Evidencia.FonteTrecho := { papel := "data_assinatura_texto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-02;660", sourceId := 288538164368, snapshot := "txt/288538164368.txt", sha256 := "8523fe454fdd03cc4f555a771a373fe8c8c494bddd7606ef0406ab208729a932", trechoExato := "Gabinete do Prefeito do Municipio de Mercedes, Estado do Paraná, em 02 de\njulho de 2007.", inicio := 670, fim := 758, linhaInicio := 17, linhaFim := 18, ponteiroJson := "" }
def vig_ant_fdc5c3ccc8ebd949_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "data_sancao_catalogo", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;mercedes:municipal:lei:2007-07-02;660", sourceId := 288538164368, snapshot := "catalog.json?source_id=288538164368", sha256 := "1cc5591d457f787310df99fa97ef04ea096dae98d0215c6427a03beef6b45c1c", trechoExato := "\"data\":\"2007-07-02\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
theorem vig_ant_fdc5c3ccc8ebd949 : BrLaw.Evidencia.VigenciaAnteriorSancaoExtraidaConfere vig_ant_fdc5c3ccc8ebd949_evidencia_vigencia vig_ant_fdc5c3ccc8ebd949_evidencia_assinatura vig_ant_fdc5c3ccc8ebd949_evidencia_sancao ⟨20070701, 20070702, 20070702, false⟩ := by decide +kernel

end BrLaw.Achados.Mer
