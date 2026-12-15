import BrLaw.Evidencia.Anexos
import BrLaw.Evidencia.Base

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LC 276/2017 | verificada_no_kernel | ANEXO M referenciado como parte integrante do ato não consta no texto publicado (CF/88 art. 37, caput; LINDB art. 1º; LC 95/1998 art. 3º). Pode indicar omissão na publicação oficial ou arquivamento separado do anexo fora do PDF principal no portal SAPL.
def anexo_aus_7bb322b262e77972_ref : BrLaw.Evidencia.FonteTrecho := { papel := "referencia_anexo", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-11-06;276", sourceId := 210, snapshot := "txt/210.txt", sha256 := "b26fac2c6a0f13e25e901b25b559d1896b768244355cf7511f952f3f94824302", trechoExato := "Anexo m, desta Lei Complementar", inicio := 64245, fim := 64276, linhaInicio := 1318, linhaFim := 1318, ponteiroJson := "" }
def anexo_aus_7bb322b262e77972_fecho : BrLaw.Evidencia.FonteTrecho := { papel := "fecho_norma", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2017-11-06;276", sourceId := 210, snapshot := "txt/210.txt", sha256 := "b26fac2c6a0f13e25e901b25b559d1896b768244355cf7511f952f3f94824302", trechoExato := "", inicio := 96968, fim := 97797, linhaInicio := 1982, linhaFim := 2004, ponteiroJson := "", trechoPartes := ["Art. 79. Esta Lei Complementar entra em vigor na data de sua publicação, ficando\n revogadas as Leis Complementares nllli 124, de 20 de julho de 2007; 129, de 9 de outubro de 2007;\n", " 162, de 9 de dezembro de 2010; 171, de 9 de junho de 2011; 190, de 16 de fevereiro de 2012; 211,\n", " de 20 de setembro de 2013; 216, de 17 de dezembro de 2013; 224, de lº de setembro de 2014; 248,\n de 22 de dezembro de 2015 e 250, de 22 de dezembro de 2015.\n\n\n", " Gabinete do Prefeito Municipal de Foz do Iguaçu, Estado do Paraná, em 6 de novembro de 2017.\n\n\n\n\n                                FrS::~sileiro\n", "                                     Prefeito Municipal\n\n\n\n\nEISídi~~cante              ~\nSecretário Municipal Planejamento     e\nCaptação de Reeursos\n", "\x0c                                           ESTADO DO PARANÁ\n.. .ILei Complementar   nº 276 - nAI"] }
theorem anexo_aus_7bb322b262e77972 : BrLaw.Evidencia.AnexoNormativoAusenteConfere anexo_aus_7bb322b262e77972_ref anexo_aus_7bb322b262e77972_fecho ["ANEXO IV", "ANEXO V", "ANEXO 11", "ANEXO M", "ANEXO I"] ["ANEXO I", "ANEXO 11", "TABELA 1", "TABELA 2", "TABELA 3", "TABELA 4", "TABELA 5", "ANEXO III", "ANEXO IV", "ANEXO V"] "ANEXO M" := by decide +kernel

end BrLaw.Achados.Foz
