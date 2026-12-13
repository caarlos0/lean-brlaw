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

-- LO 2217/2024 | verificada_no_kernel | ANEXO I referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_fa2aba58c556d479_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-03-26;2217", sourceId := 296377779, snapshot := "txt/296377779.txt", sha256 := "2cc72d747ad8aee2f283eb0a85e9d7c984f1cf01bec6ddeeead10d4fe894b530", trechoExato := "Anexo I desta Lei", inicio := 3124, fim := 3141, linhaInicio := 45, linhaFim := 45, ponteiroJson := "" }
def anexo_aus_fa2aba58c556d479_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;nova.santa.rosa:municipal:lei:2024-03-26;2217", sourceId := 296377779, snapshot := "txt/296377779.txt", sha256 := "2cc72d747ad8aee2f283eb0a85e9d7c984f1cf01bec6ddeeead10d4fe894b530", trechoExato := "", inicio := 4768, fim := 6247, linhaInicio := 69, linhaFim := 96, ponteiroJson := "", trechoPartes := ["Art. 4º Esta Lei entra em vigor na data de sua publicação.\n\n                GABINETE DO PREFEITO DO MUNICÍPIO DE NOVA SANTA ROSA, Estado do\nParaná, em 26 de março de 2024.\n\n\n\n", "                                              NORBERTO PINZ\n                                                 Prefeito\n\n\n\n\n", "           Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR • Fone/Fax: (45) 3253-1144\n", "         www.novasantarosa.pr.gov.br • novasantarosa@novasantarosa.pr.gov.br • CNPJ: 77.116.663/0001 -09\n", "\x0c                                                                            ANEXO I\n", "                                                     “Anexo II – Quadro de Vencimentos – Cargos Efetivos da\n", "                                                           Lei nº 1.340, de 27 de dezembro de 2010”\n\n", "                                                                                    Nível 21\n", "NÍVEL      A        B        C        D         E          F         G          H          I          J         K          L         M   N   O    P        Q\n", " 21     2.824,00 2.908,72 2.995,98 3.085,86 3.178,43 3.273,78 3.371,99 3.473,15 3.577,34 3.684,66 3.795,20 3.909,06 4.026,33 4.147,12 4.271,53 4.399,67 4.531,66\n\n\n\n\n", "                                            Avenida Tucunduva, 833 • CEP: 85930-000 • Nova Santa Rosa • PR• Fone/Fax: (45) 3253-1144\n", "                                          www.novasantarosa.pr.gov.br• novasantarosa@novasantarosa.pr.gov.br• CNPJ: 77.116.663/0001-09"] }
theorem anexo_aus_fa2aba58c556d479 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_fa2aba58c556d479_ref anexo_aus_fa2aba58c556d479_fecho ["ANEXO I"] [] "ANEXO I" := by decide +kernel

end BrLaw.Achados.Nsr
