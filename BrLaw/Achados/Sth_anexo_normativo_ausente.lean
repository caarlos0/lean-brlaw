import BrLaw.Evidencia.Anexos
import BrLaw.Evidencia.Base

/-!
# BrLaw.Achados.Sth

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Sth

-- LO 3363/2025 | verificada_no_kernel | ANEXO UNICO referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_105c4e4c1e9a2cc9_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-11-14;3363", sourceId := 118, snapshot := "txt/118.txt", sha256 := "0002049818aa690589affe23bf9da8776d6c2065558531bebe4e91e9c50bf272", trechoExato := "Anexo Único desta Lei", inicio := 1301, fim := 1322, linhaInicio := 29, linhaFim := 29, ponteiroJson := "" }
def anexo_aus_105c4e4c1e9a2cc9_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-11-14;3363", sourceId := 118, snapshot := "txt/118.txt", sha256 := "0002049818aa690589affe23bf9da8776d6c2065558531bebe4e91e9c50bf272", trechoExato := "", inicio := 2014, fim := 2360, linhaInicio := 50, linhaFim := 59, ponteiroJson := "", trechoPartes := ["Art. 5º Esta Lei entra em vigor na data de sua publicação.\n\nGabinete do Prefeito Municipal de Santa Helena, aos quatorze dias\n\ndo mês de novembro do ano de dois mil e vinte e cinco.\n\n", "PREFEITO MUNICIPAL\n\nRua Paraguai, 1401 - Caixa Postal 03 - Fone (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\nHome Page: http://www .santahelena.pr.gov.br"] }
theorem anexo_aus_105c4e4c1e9a2cc9 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_105c4e4c1e9a2cc9_ref anexo_aus_105c4e4c1e9a2cc9_fecho ["ANEXO UNICO"] [] "ANEXO UNICO" := by decide +kernel

-- LO 3331/2025 | verificada_no_kernel | ANEXO UNICO referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_314f9cf9721a4a33_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-07-29;3331", sourceId := 86, snapshot := "txt/86.txt", sha256 := "1dc3687e4281e58752be238abeb2b1bc7846bcd1a693e31e6f60d9edc8304cd1", trechoExato := "Anexo Único desta lei", inicio := 695, fim := 716, linhaInicio := 24, linhaFim := 24, ponteiroJson := "" }
def anexo_aus_314f9cf9721a4a33_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-07-29;3331", sourceId := 86, snapshot := "txt/86.txt", sha256 := "1dc3687e4281e58752be238abeb2b1bc7846bcd1a693e31e6f60d9edc8304cd1", trechoExato := "", inicio := 719, fim := 1090, linhaInicio := 26, linhaFim := 36, ponteiroJson := "", trechoPartes := ["Art. 2º Esta Lei entra em vigor na data de sua publicação.\n\nGabinete do Prefeito Municipal de Santa Helena, aos vinte e nove dias\n\ndo mês de julho ano de dois mil e vinte e cinco.\n\n", "CLADEMAR JOÃO MARASKIN\nPREFEITO MUNICIPAL\n\nRua Paraguai, 1401 - Caixa Postal 03 - Fone/Fax (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\nHome Page: http://www .santahelena.pr.gov.br"] }
theorem anexo_aus_314f9cf9721a4a33 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_314f9cf9721a4a33_ref anexo_aus_314f9cf9721a4a33_fecho ["ANEXO UNICO"] [] "ANEXO UNICO" := by decide +kernel

-- LO 3357/2025 | verificada_no_kernel | ANEXO UNICO referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_daba3d7b22795f65_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-10-28;3357", sourceId := 112, snapshot := "txt/112.txt", sha256 := "efa1124f4888211c3de2faad1b53cbdcd6ddc6487a15686ce7f453e6498c3147", trechoExato := "Anexo Único desta Lei", inicio := 646, fim := 667, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }
def anexo_aus_daba3d7b22795f65_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;santa.helena:municipal:lei:2025-10-28;3357", sourceId := 112, snapshot := "txt/112.txt", sha256 := "efa1124f4888211c3de2faad1b53cbdcd6ddc6487a15686ce7f453e6498c3147", trechoExato := "", inicio := 670, fim := 1037, linhaInicio := 23, linhaFim := 36, ponteiroJson := "", trechoPartes := ["Art. 2º Esta Lei entra em vigor na data de sua publicação.\n\nGabinete do Prefeito Municipal de Santa Helena, aos vinte e oito dias\ndo mês de outubro do ano de dois mil e vinte e cinco.\n\nE\n", "CLADEMAR KIN\n\nPREFEITO MUNICIPAL\n\nRua Paraguai, 1401 - Caixa Postal 03 - Fone (45) 3268-8200 - CEP 85892-000 - Santa Helena - Paraná\nHome Page: http://www.santahelena.pr.gov.br\n\nDP"] }
theorem anexo_aus_daba3d7b22795f65 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_daba3d7b22795f65_ref anexo_aus_daba3d7b22795f65_fecho ["ANEXO UNICO"] [] "ANEXO UNICO" := by decide +kernel

end BrLaw.Achados.Sth
