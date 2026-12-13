import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Delegacao

/-!
# BrLaw.Achados.Gua

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Gua

-- LC 1/2006 | verificada_no_kernel | Autoriza o Executivo a conceder ou estabelecer redução tributária por Decreto (CF/88 art. 150, I e § 6º; CTN art. 97, VI)
def deleg_dec_122610897026290a_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2006-12-22;1", sourceId := 1958, snapshot := "txt/1958.txt", sha256 := "2011e7a9aafc66a47580846ae5c9a36b90c5fc317c38b1d61579f965e3772f45", trechoExato := "§ 3º Poderá o Decreto descrito no caput, estabelecer um desconto para o pagamento a vista do tributo do exercício vigente, limitado a 15% (quinze por cento).", inicio := 169571, fim := 169728, linhaInicio := 1172, linhaFim := 1172, ponteiroJson := "" }
theorem deleg_dec_122610897026290a : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_122610897026290a_clausula { materia := .reducaoTributaria, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LC 1/2006 | verificada_no_kernel | Delega a Decreto a atualização da Tabela de Valores do IPTU sem vínculo a índice oficial de correção monetária (CTN art. 97, II; Súmula 160/STJ)
def deleg_dec_7d2faa361fafb4bc_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2006-12-22;1", sourceId := 1958, snapshot := "txt/1958.txt", sha256 := "2011e7a9aafc66a47580846ae5c9a36b90c5fc317c38b1d61579f965e3772f45", trechoExato := "§ 5º Para o lançamento do IPTU de determinado exercício, o Poder Executivo, mediante decreto, poderá atualizar monetariamente os valores venais definidos na Planta Genérica de Valores vigente no exercício anterior, de acordo com a variação do índice de preços definido no artigo 260.", inicio := 9976, fim := 10259, linhaInicio := 90, linhaFim := 90, ponteiroJson := "" }
theorem deleg_dec_7d2faa361fafb4bc : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_7d2faa361fafb4bc_clausula { materia := .atualizacaoTabelaIptuSemIndice, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LC 1/2025 | verificada_no_kernel | Autoriza o Executivo a conceder ou estabelecer redução tributária por Decreto (CF/88 art. 150, I e § 6º; CTN art. 97, VI)
def deleg_dec_8c73931d2a8b47bc_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-03-27;1", sourceId := 1403, snapshot := "txt/1403.txt", sha256 := "36e0ccb1a49d5f3cd9305d4c234e29cb8451243764353abf499d3b332f539816", trechoExato := "Altera a redação dos § 1º, § 3º, alínea \"c\", § 5º e § 6º, do artigo 188, da Lei Complementar nº 1/2006:\n\"§ 1º Na cobrança da dívida ativa, a autoridade administrativa poderá proceder o parcelamento do valor total do débito em até 24 (vinte e quatro) parcelas mensais e consecutivas, obedecendo ao disposto em regulamento.\"\n\"§ 3º Poderá o Decreto descrito no caput, estabelecer um desconto para o pagamento a vista do tributo do exercício vigente, limitado a 15% (quinze por cento).", inicio := 4511, fim := 4992, linhaInicio := 26, linhaFim := 28, ponteiroJson := "" }
theorem deleg_dec_8c73931d2a8b47bc : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_8c73931d2a8b47bc_clausula { materia := .reducaoTributaria, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LC 1/2006 | verificada_no_kernel | Autoriza o Executivo a conceder ou estabelecer redução tributária por Decreto (CF/88 art. 150, I e § 6º; CTN art. 97, VI)
def deleg_dec_907dd2d32afc23c9_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2006-12-22;1", sourceId := 1958, snapshot := "txt/1958.txt", sha256 := "2011e7a9aafc66a47580846ae5c9a36b90c5fc317c38b1d61579f965e3772f45", trechoExato := "§ 3º Poderá o Decreto descrito no caput, estabelecer um desconto para o pagamento a vista do tributo do exercício vigente, limitado a 15% (quinze por cento).", inicio := 23241, fim := 23398, linhaInicio := 176, linhaFim := 176, ponteiroJson := "" }
theorem deleg_dec_907dd2d32afc23c9 : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_907dd2d32afc23c9_clausula { materia := .reducaoTributaria, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LC 1/2025 | verificada_no_kernel | Autoriza o Executivo a conceder ou estabelecer redução tributária por Decreto (CF/88 art. 150, I e § 6º; CTN art. 97, VI)
def deleg_dec_af76d32e355732da_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;guaira:municipal:lei.complementar:2025-03-27;1", sourceId := 1403, snapshot := "txt/1403.txt", sha256 := "36e0ccb1a49d5f3cd9305d4c234e29cb8451243764353abf499d3b332f539816", trechoExato := "O § 3º do artigo 32 da Lei Complementar nº 1/2006, passa a vigorar com as seguintes alterações:\n\"§ 3º Poderá o Decreto descrito no caput, estabelecer um desconto para o pagamento a vista do tributo do exercício vigente, limitado a 15% (quinze por cento).", inicio := 224, fim := 478, linhaInicio := 3, linhaFim := 4, ponteiroJson := "" }
theorem deleg_dec_af76d32e355732da : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_af76d32e355732da_clausula { materia := .reducaoTributaria, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

end BrLaw.Achados.Gua
