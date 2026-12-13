import BrLaw.Evidencia.Anexos
import BrLaw.Evidencia.Base

/-!
# BrLaw.Achados.Mer

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Mer

-- LO 535/2006 | verificada_no_kernel | ANEXO I referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_00182a3c3c97eed1_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2006-07-03;535", sourceId := 98224774876, snapshot := "txt/98224774876.txt", sha256 := "5f3b1d2973dc14c5db9732801dd662d2ca5cd94ac413f88890331bbdb23b55bd", trechoExato := "Anexo I desta Lei", inicio := 21717, fim := 21734, linhaInicio := 415, linhaFim := 415, ponteiroJson := "" }
def anexo_aus_00182a3c3c97eed1_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2006-07-03;535", sourceId := 98224774876, snapshot := "txt/98224774876.txt", sha256 := "5f3b1d2973dc14c5db9732801dd662d2ca5cd94ac413f88890331bbdb23b55bd", trechoExato := "", inicio := 29879, fim := 30198, linhaInicio := 558, linhaFim := 565, ponteiroJson := "", trechoPartes := ["Art. 45. Esta Lei entra em vigor na data de sua publica,ao.\nGabinete do Prefeito do Municipio de Mercedes, Estado do Paranci, em 03 de\njulho de 2006.\n_-y\nVilson Schwantes\nPREFElTO\n", "Rua Dr. Oswaldo Cruz, 555 - FoneIFax (45) 3258-1241 - CEP 85.998-000 - Mercedes - Pr.\nE-mail: mercedeS@mJmelcom.br • cnpj95.719.373JOOO1.23"] }
theorem anexo_aus_00182a3c3c97eed1 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_00182a3c3c97eed1_ref anexo_aus_00182a3c3c97eed1_fecho ["ANEXO 1", "ANEXO I"] [] "ANEXO I" := by decide +kernel

-- LO 437/2005 | verificada_no_kernel | ANEXO II referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_cb81ad88e1d15e6e_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-06-16;437", sourceId := 618159090477, snapshot := "txt/618159090477.txt", sha256 := "dd5e40e4cb0b3daf700547092be419cd5d3aab13ae0e72b750d007769ee31f16", trechoExato := "Anexo II da presente Lei", inicio := 17437, fim := 17461, linhaInicio := 332, linhaFim := 332, ponteiroJson := "" }
def anexo_aus_cb81ad88e1d15e6e_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;mercedes:municipal:lei:2005-06-16;437", sourceId := 618159090477, snapshot := "txt/618159090477.txt", sha256 := "dd5e40e4cb0b3daf700547092be419cd5d3aab13ae0e72b750d007769ee31f16", trechoExato := "", inicio := 29962, fim := 30351, linhaInicio := 544, linhaFim := 551, ponteiroJson := "", trechoPartes := ["Art. 45. Esta Lei entra em vigor na data de sua publicatyao. revogadas as\ndisposiyoes em contrario.\nGabinete do Prefeito do Municipio de Mercedes, Estado do Parana, aos 16 dias do\n", "mes de junho de 2005.\nVilson Schwantes\nPREFEITO OO MUNICiplO OE MERCEOES\nRua Dr. Oswaldo Cruz, 555. Fone/Fax (45) 3256-1241 - CEP 85998-000 - Mercedes - Pr.\n", "E-mail: mercedes@mjmel.com.br-cnpj95.719.3731ooo1-23"] }
theorem anexo_aus_cb81ad88e1d15e6e : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_cb81ad88e1d15e6e_ref anexo_aus_cb81ad88e1d15e6e_fecho ["ANEXO IV", "ANEXO II"] [] "ANEXO II" := by decide +kernel

end BrLaw.Achados.Mer
