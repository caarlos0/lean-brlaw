import BrLaw.Evidencia.Anexos
import BrLaw.Evidencia.Base

/-!
# BrLaw.Achados.Nsr

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Nsr

-- LO 2118/2021 | verificada_no_kernel | ANEXO I referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_25a0280bc8f36130_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-12-22;2118", sourceId := 105249479, snapshot := "txt/105249479.txt", sha256 := "038e23b67b6c21226fcaf5652d5b480594829bd5776a530ea7d3dce703633493", trechoExato := "Anexo I desta Lei", inicio := 3673, fim := 3690, linhaInicio := 63, linhaFim := 63, ponteiroJson := "" }
def anexo_aus_25a0280bc8f36130_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2021-12-22;2118", sourceId := 105249479, snapshot := "txt/105249479.txt", sha256 := "038e23b67b6c21226fcaf5652d5b480594829bd5776a530ea7d3dce703633493", trechoExato := "", inicio := 6534, fim := 7037, linhaInicio := 109, linhaFim := 128, ponteiroJson := "", trechoPartes := ["Art. 9. Esta Lei entra em vigor na data de sua publicação, revogando a Lei nº\n2.091/2020.\n\n\n\n\n            GABINETE DO PREFEITO DE NOVA SANTA ROSA, Estado do Paraná, em\n", "22 de dezembro de 2021.\n\n\n\n\n                                         NORBERTO PINZ\n                                            Prefeito\n\n\n\n\n", "        Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n", "      www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09"] }
theorem anexo_aus_25a0280bc8f36130 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_25a0280bc8f36130_ref anexo_aus_25a0280bc8f36130_fecho ["ANEXO I", "ANEXO II", "ANEXO III"] [] "ANEXO I" := by decide +kernel

-- LO 758/2002 | verificada_no_kernel | ANEXO I referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_ba8011f551337d46_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2002-08-07;758", sourceId := 1627844228, snapshot := "txt/1627844228.txt", sha256 := "ff3fbb0e02ba3fd3c323e53f56bd03c587264406eddd044e95755c4a1493c654", trechoExato := "Anexo I desta Lei", inicio := 588, fim := 605, linhaInicio := 21, linhaFim := 21, ponteiroJson := "" }
def anexo_aus_ba8011f551337d46_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2002-08-07;758", sourceId := 1627844228, snapshot := "txt/1627844228.txt", sha256 := "ff3fbb0e02ba3fd3c323e53f56bd03c587264406eddd044e95755c4a1493c654", trechoExato := "", inicio := 949, fim := 1495, linhaInicio := 30, linhaFim := 48, ponteiroJson := "", trechoPartes := ["Art. 3º - Esta Lei entrará em vigor na data de sua publicação, revogadas as\ndisposições em contrário.\n\n\n\n\n                        Gabinete do Prefeito, 07 de agosto de 2002\n\n\n\n", "                                      ANTONIO CALDEIRA DE MOURA\n                                          Prefeito Municipal\n\n\n\n\n", "             ____________________________________________________________\n        Av. Tucunduva, 833 – 85930-000 - Nova Santa Rosa - PR - Fone/Fax: (045) 253-1144\n", "               http://www.rondonet.com.br/~pmnsr e-mail: pmnsr@rondonet.com.br"] }
theorem anexo_aus_ba8011f551337d46 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_ba8011f551337d46_ref anexo_aus_ba8011f551337d46_fecho ["ANEXO I"] [] "ANEXO I" := by decide +kernel

end BrLaw.Achados.Nsr
