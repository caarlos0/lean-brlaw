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

-- LO 703/2001 | verificada_no_kernel | ANEXO I referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_f7ea21bc707b0ee1_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2001-05-10;703", sourceId := 19649644, snapshot := "txt/19649644.txt", sha256 := "6cb56854d659418f9317a8a3c6b2f424768347655efd8065538fa9c18de38b9c", trechoExato := "Anexo I desta Lei", inicio := 16288, fim := 16305, linhaInicio := 316, linhaFim := 316, ponteiroJson := "" }
def anexo_aus_f7ea21bc707b0ee1_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2001-05-10;703", sourceId := 19649644, snapshot := "txt/19649644.txt", sha256 := "6cb56854d659418f9317a8a3c6b2f424768347655efd8065538fa9c18de38b9c", trechoExato := "", inicio := 16331, fim := 16872, linhaInicio := 318, linhaFim := 335, ponteiroJson := "", trechoPartes := ["Art. 29 – Esta Lei entrará em vigor na data de sua publicação.\n\n\n\n             GABINETE DO PREFEITO MUNICIPAL DE NOVA SANTA ROSA,\nem 10 de Maio de 2001.\n\n\n\n", "                                                    Antonio Caldeira de Moura\n                                                    PREFEITO MUNICIPAL\n\n\n\n\n", "          ____________________________________________________________\n     Av. Tucunduva, 833 – 85930-000 - Nova Santa Rosa - PR - Fone/Fax: (045) 253-1144\n", "            http://www.rondonet.com.br/~pmnsr e-mail: pmnsr@rondonet.com.br"] }
theorem anexo_aus_f7ea21bc707b0ee1 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_f7ea21bc707b0ee1_ref anexo_aus_f7ea21bc707b0ee1_fecho ["ANEXO I"] [] "ANEXO I" := by decide +kernel

end BrLaw.Achados.Nsr
