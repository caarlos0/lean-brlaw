import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Delegacao

/-!
# BrLaw.Achados.Foz

Arquivo gerado automaticamente por `scripts/gen_lean.py`.
Cada achado gera uma proposição para checagem pelo kernel (`decide +kernel`),
distinguindo decodificação verificada no kernel (testemunhas em `BrLaw.Evidencia`) de
regras sobre dados extraídos sem prova da extração (`RegraSobreDadosExtraidos`).
-/
namespace BrLaw.Achados.Foz

-- LC 365/2021 | verificada_no_kernel | Delega a Decreto a atualização da Tabela de Valores do IPTU sem vínculo a índice oficial de correção monetária (CTN art. 97, II; Súmula 160/STJ)
def deleg_dec_5863df0163cdd481_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2021-12-27;365", sourceId := 1198, snapshot := "txt/1198.txt", sha256 := "6fbb44a5fc37fc8f702e1aafeacde18fbaed79cdd2619eeac5af7ffe1eb16e91", trechoExato := "“Art. 9o Os valores da Tabela I – Fator K e Tabelas XXIV a XXXIV-B –\n                                             valores do m² da Construção deverão ser atualizados anualmente, conforme\n                                             a variação da Unidade Fiscal de Foz do Iguaçu – UFFI – e publicados\n                                             mediante Decreto específico.", inicio := 5544, fim := 5917, linhaInicio := 87, linhaFim := 90, ponteiroJson := "" }
theorem deleg_dec_5863df0163cdd481 : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_5863df0163cdd481_clausula { materia := .atualizacaoTabelaIptuSemIndice, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LC 196/2012 | verificada_no_kernel | Delega a Decreto a fixação do valor de multa sem faixa legal (piso/teto) na norma (CF/88 art. 5º, II; CTN art. 97, V)
def deleg_dec_64ebd0e4609c8035_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei.complementar:2012-11-12;196", sourceId := 3686, snapshot := "txt/3686.txt", sha256 := "be760eca23305d4c57720574ea5d845f0431e5b170ba822015d506bb3f090f87", trechoExato := "8 1º As taxas e multas exigidas para resgate serão fixadas por Decreto, adotando\ncomo base de cálculo valor líquido e certo, na forma da legislação municipal em vigor, ou de\noutro indexador que vier a ser adotado pelo Município.", inicio := 15463, fim := 15691, linhaInicio := 352, linhaFim := 354, ponteiroJson := "" }
theorem deleg_dec_64ebd0e4609c8035 : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_64ebd0e4609c8035_clausula { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LO 4956/2020 | verificada_no_kernel | Delega a Decreto a fixação do valor de multa sem faixa legal (piso/teto) na norma (CF/88 art. 5º, II; CTN art. 97, V)
def deleg_dec_7a71290968fffd1f_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2020-12-18;4956", sourceId := 791, snapshot := "txt/791.txt", sha256 := "a158ddf3a18ba6620ab5c0c8c3c45241b57c212caf1ad52c234f9590a57ae0b2", trechoExato := "As condições de aplicação de pena de multa e os seus valores serão fixados por Decreto do\nChefe do Executivo.", inicio := 10983, fim := 11092, linhaInicio := 238, linhaFim := 239, ponteiroJson := "" }
theorem deleg_dec_7a71290968fffd1f : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_7a71290968fffd1f_clausula { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

-- LO 2985/2004 | verificada_no_kernel | Delega a Decreto a fixação do valor de multa sem faixa legal (piso/teto) na norma (CF/88 art. 5º, II; CTN art. 97, V)
def deleg_dec_f1d972a16939ae01_clausula : BrLaw.Evidencia.FonteTrecho := { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "urn:lex:br;parana;foz.do.iguacu:municipal:lei:2004-11-09;2985", sourceId := 4895, snapshot := "txt/4895.txt", sha256 := "a7a10a4e287335e8eed69d2482bee29f89e311c118cb2c0f58a3ac7394ae1b23", trechoExato := "Art. 2Q O descumprimento ao disposto nesta Lei incidirá na aplicação de multa, por\n             veículo que integrar a frota da empresa, em valor a ser definido pelo Decreto Regulamentador da\n             presente lei.", inicio := 1611, fim := 1829, linhaInicio := 38, linhaFim := 40, ponteiroJson := "" }
theorem deleg_dec_f1d972a16939ae01 : BrLaw.Evidencia.DelegacaoDecretoReservaLegalConfere deleg_dec_f1d972a16939ae01_clausula { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel

end BrLaw.Achados.Foz
