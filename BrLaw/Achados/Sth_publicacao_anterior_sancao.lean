import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Valores

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3466/2026 | verificada_no_kernel | Publicação (20261130) anterior à sanção (20261224)
def pub_ant_49d62531d78a25d4_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2026-12-24;3466", sourceId := 2149, snapshot := "catalog.json?source_id=2149", sha256 := "21aa1c87af4f0416decef194b30149174c3f16550697b01555e68becdf4b8df2", trechoExato := "\"data\":\"2026-12-24\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_49d62531d78a25d4_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2026-12-24;3466", sourceId := 2149, snapshot := "catalog.json?source_id=2149", sha256 := "21aa1c87af4f0416decef194b30149174c3f16550697b01555e68becdf4b8df2", trechoExato := "\"data_publicacao\":\"2026-11-30\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_49d62531d78a25d4 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_49d62531d78a25d4_evidencia_sancao pub_ant_49d62531d78a25d4_evidencia_publicacao 20261224 20261130 := by decide +kernel

-- LO 3340/2025 | verificada_no_kernel | Publicação (20090912) anterior à sanção (20250912)
def pub_ant_ff06d7c8fcd3af79_evidencia_sancao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_sancao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-09-12;3340", sourceId := 95, snapshot := "catalog.json?source_id=95", sha256 := "8250a8a4d57433b42e207b012f2464e0f0616b3e54b3fc7c869b8ff75e7f3e2f", trechoExato := "\"data\":\"2025-09-12\"", inicio := 12, fim := 31, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data" }
def pub_ant_ff06d7c8fcd3af79_evidencia_publicacao : BrLaw.Evidencia.FonteTrecho := { papel := "metadado_publicacao", tipoFonte := .catalogoSapl, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-09-12;3340", sourceId := 95, snapshot := "catalog.json?source_id=95", sha256 := "8250a8a4d57433b42e207b012f2464e0f0616b3e54b3fc7c869b8ff75e7f3e2f", trechoExato := "\"data_publicacao\":\"2009-09-12\"", inicio := 32, fim := 62, linhaInicio := 1, linhaFim := 1, ponteiroJson := "/data_publicacao" }
theorem pub_ant_ff06d7c8fcd3af79 : BrLaw.Evidencia.PublicacaoAnteriorSancaoExtraidaConfere pub_ant_ff06d7c8fcd3af79_evidencia_sancao pub_ant_ff06d7c8fcd3af79_evidencia_publicacao 20250912 20090912 := by decide +kernel

end BrLaw.Achados.Sth
