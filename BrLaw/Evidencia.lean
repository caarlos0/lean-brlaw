import BrLaw.Evidencia.Base
import BrLaw.Evidencia.Estrutura
import BrLaw.Evidencia.Tecnica
import BrLaw.Evidencia.Delegacao
import BrLaw.Evidencia.Salario
import BrLaw.Evidencia.Valores
import BrLaw.Evidencia.Remissoes
import BrLaw.Evidencia.Anexos
import BrLaw.Evidencia.Lrf
import BrLaw.Evidencia.Tributario
import BrLaw.Regras

/-!
# BrLaw.Evidencia: vínculo entre achados formais e texto-fonte exato

Cada achado pode carregar trechos exatos da fonte (`FonteTrecho`) com localização
(offsets em codepoints, linhas ou ponteiro JSON) e hash SHA-256 do snapshot analisado.

Fronteira explícita de verificação:
* O kernel do Lean (`decide +kernel`) prova a decodificação lexical dos trechos citados
  em `FonteTrecho` e o resultado da regra formal sobre os valores decodificados.
* O kernel NÃO busca arquivos externos, NÃO valida SHA-256 nem offsets contra o texto
  completo em disco (isso permanece no pipeline Python), NÃO prova completude da busca
  em toda a norma nem fidelidade de OCR ao documento oficial.
* `DataExtraidaConfere` verifica data por extenso impossível no calendário.
* `PalavraRepetidaExtraidaConfere`, `DuplicadoExtraidoConfere`, `SaltoExtraidoConfere`,
  `CoexistenciaParagrafoUnicoConfere` e `ParagrafoUnicoNumeradoConfere` verificam no
  kernel do Lean a extração a partir de recortes contíguos limitados de `FonteTrecho`.
* `ArtigoFormatacaoLC95Confere` verifica o cabeçalho de artigo (`decodificarCabecalhoArtigoLC95`)
  e o campo canônico `/data` (`decodificarDataSancao`) do mesmo registro de origem com
  violação de `formatacaoArtigoLC95Valida` a partir de `inicioVigenciaLC95`.
* `ClausulaRevogacaoGenericaConfere` verifica a cláusula genérica de revogação no texto-fonte
  (`ehClausulaRevogacaoGenerica`) e o campo canônico `/data` (`decodificarDataSancao`) da mesma
  norma com `clausulaRevogacaoGenericaProibida = true` (LC 107/2001).
* `AnexoNormativoAusenteConfere` verifica a referência expressa ao anexo da própria norma
  (`ehReferenciaAnexoProprio`), o fecho completo com cláusula de vigência e assinatura sem
  marcador de truncamento (`ehFechoNormaCompletoPartes`) e `BrLaw.Regras.anexoAusente`.
* `ComandoAlteradorDivergenteConfere` verifica que ambos os trechos exatos (`textoComando` e
  `textoTranscrito`) ocorrem no mesmo recorte da lei alteradora com `posComando < posTranscrito`,
  sem `Art.` não citado da lei alteradora no intervalo, com comando de artigo singular e prefixo
  explícito `Art.`/`Artigo` na linha transcrita, provando `comandoDivergente`.
* `PublicacaoAnteriorSancaoExtraidaConfere` verifica par canônico `/data` e `/data_publicacao`
  do mesmo registro de catálogo e `publicacaoAnteriorSancao`.
* `PrazoVencidoExtraidoConfere` verifica frase de prazo com verbo gatilho + `/data_publicacao`
  da mesma norma e `prazoVencidoNaPublicacao`.
* `NumeralExtensoDivergenteExtraidoConfere` verifica par numeral/extenso (com `/data` da
  mesma norma quando a moeda histórica depende da janela temporal) e divergência numérica.
* `CreditoAdicionalSomaIncorretaExtraidaConfere` verifica bloco contíguo de crédito adicional
  (cabeçalho, dotações ordenadas e TOTAL igual ao declarado) e `somaConfere = false`.
* `CreditoAdicionalPositivoExtraidoConfere` verifica no kernel observações positivas de
  `credito_adicional_sem_fonte_ou_ilimitado` (cobertura insuficiente no art. 43 com fronteira
  de fechamento, delegação explícita a Decreto com teto monetário decodificado, ou cláusula
  vinculada de dotação genérica), ligadas ao catálogo SAPL (excluindo LOM/LOA) e ao par
  contíguo `(credito_autorizacao, credito_fonte)`.
* `CreditoAdicionalAusenciaExtraidoConfere` verifica no kernel a ausência fechada de modalidade de
  fonte de recursos do art. 43 / dotação orçamentária / custeio / transferência (e opcionalmente de
  teto) sobre o snapshot integral (`credito_norma_completa`) de Leis Ordinárias (`LO`) pós-CF/88
  (≥ 1988-10-05), exigindo fecho completo sem truncamento, sem anexo operativo, sem outra cláusula
  operativa mencionando `crédito` nem cobertura tardia, diferenciando teto monetário, teto por
  fórmula/remissão e teto ausente.
* `FaixaMultaInvertidaExtraidaConfere` verifica faixa de multa ancorada (extremos e unidade)
  e `faixaOrdenada = false`.
* `FaixasMultaIncompativeisExtraidasConfere` verifica no kernel duas cláusulas distintas
  ligadas aos seus registros de catálogo que decodificam faixas de multa ordenadas disjuntas
  na mesma unidade para descritores explícitos coincidentes (infração, sujeito e qualificadores).
* `RemissaoNormaRevogadaConfere`, `RemissaoCabecalhoRevogacaoConfere`, `RemissaoFuturaConfere`,
  `RevogacaoDuplicadaConfere`, `RemissaoArtigoRevogadoConfere`,
  `RemissaoArtigoInexistenteConfere`, `HierarquiaNormativaConfere`, `ColisaoMesmaDataConfere` e
  `AutocontradicaoMesmoAtoConfere` decodificam os trechos-fonte e campos de catálogo diretamente
  no kernel antes de avaliar a regra; `RemissaoCabecalhoRevogacaoConfere` limita-se a certificar
  o aviso pré-artigo no cabeçalho consolidado da norma-alvo sem alegar revogação operativa nem
  data; `RemissaoArtigoInexistenteConfere` varre ainda o snapshot textual completo da norma-alvo
  para provar ausência sob `BrLaw.avaliar ... = .artigoInexistente`.
* `RegraSobreDadosExtraidos` explicita que o kernel verificou apenas a regra formal
  sobre os dados extraídos, sem prova formal da extração textual.
-/
namespace BrLaw.Evidencia

example : ehFechoNormaCompletoPartes ["Entra em vi", "gor. Prefei", "ta"] = true := by decide +kernel
example : ehFechoNormaCompletoPartes ["Entra em vigor. Prefeita. Down", "load anexo"] = false := by decide +kernel

example : decodificarCitacaoDispositivo "art. 1º desta Lei" =
    some { modo := .internaExplicita, caminho := { artigo := 100, paragrafo := 0, inciso := 0, alinea := 0 } } := by decide
example : decodificarCitacaoDispositivo "parágrafo único do art. 2º da Lei nº 100/2020" =
    some { modo := .nomeada { tipo := .lo, numero := 100, ano := 2020 } none,
           caminho := { artigo := 200, paragrafo := 1, inciso := 0, alinea := 0 } } := by decide
example : decodificarCitacaoDispositivo "inciso II-A do caput do art. 3º da presente Lei" =
    some { modo := .internaExplicita, caminho := { artigo := 300, paragrafo := 0, inciso := 201, alinea := 0 } } := by decide
example : decodificarCitacaoDispositivo "alínea \"a\" do inciso II do § 1º do art. 4º desta Lei" =
    some { modo := .internaExplicita, caminho := { artigo := 400, paragrafo := 100, inciso := 200, alinea := 100 } } := by decide
example : decodificarCitacaoDispositivo "alínea a do art. 4º desta Lei" = none := by decide
example : decodificarCitacaoDispositivo "inciso IIV do art. 4º desta Lei" = none := by decide
example : decodificarCitacaoDispositivo "art. 2º da mesma Lei" = none := by decide

example : decodificarDataExtenso "31 de abril de 2024" = some (31, 4, 2024) := by decide
example : decodificarDataExtenso "31 de Março de 2024" = some (31, 3, 2024) := by decide
example : decodificarDataExtenso "31º de abril de 2024" = some (31, 4, 2024) := by decide
example : decodificarDataExtenso "31/04/2024" = none := by decide
example : decodificarCabecalhoArtigo "Art. 1º Dispõe sobre o tema." = some 100 := by decide
example : decodificarCabecalhoArtigo "Art.\u00a01º Um." = some 100 := by decide
example : decodificarCabecalhoArtigo "Art. 14-A. Texto incluído." = some 1401 := by decide
example : decodificarCabecalhoArtigo "Art. 12-l. Malformado." = none := by decide
example : decodificarCabecalhoArtigo "Art. 1º--A texto." = none := by decide
example : decodificarCabecalhoArtigo "Art. 2º, Par. 1º, Alínea I da Lei 4.320/64" = none := by decide
example : decodificarCabecalhoParagrafo "§ 1º Primeiro." = some 100 := by decide
example : decodificarCabecalhoParagrafo "§ 1º--A texto." = none := by decide
example : decodificarCabecalhoParagrafo "Parágrafo único. Único." = some 1 := by decide
example : decodificarCabecalhoParagrafo "Parágrafo único do art. 2º." = none := by decide
example : decodificarRomanoCanonico "XIV" = some 14 := by decide
example : decodificarRomanoCanonico "CCLXXXVIII" = some 288 := by decide
example : decodificarRomanoCanonico "MMMDCCCLXXXVIII" = some 3888 := by decide
example : decodificarRomanoCanonico "IIV" = none := by decide
example : decodificarCabecalhoInciso "IV - quarto;" = some 400 := by decide
example : decodificarCabecalhoInciso "V- ações;" = some 500 := by decide
example : decodificarCabecalhoInciso "VII-" = some 700 := by decide
example : decodificarCabecalhoInciso "XI- 25 cargos;" = some 1100 := by decide
example : decodificarCabecalhoInciso "V– ações;" = some 500 := by decide
example : decodificarCabecalhoInciso "II-A - acrescido;" = some 201 := by decide
example : decodificarCabecalhoInciso "II-A- acrescido;" = some 201 := by decide
example : decodificarCabecalhoInciso "V-a malformado;" = none := by decide
example : decodificarCabecalhoInciso "V-1 malformado;" = none := by decide
example : decodificarCabecalhoInciso "V-Ab malformado;" = none := by decide
example : decodificarCabecalhoInciso "V-- malformado;" = none := by decide
example : decodificarCabecalhoInciso "IIV- inválido;" = none := by decide
example : decodificarCabecalhoInciso "IIV - inválido;" = none := by decide
example : decodificarCabecalhoInciso "D) ambíguo;" = none := by decide
example : decodificarCabecalhoAlinea "a) primeira;" = some 100 := by decide
example : decodificarCabecalhoAlinea "b-A) segunda;" = some 201 := by decide
example : decodificarCabecalhoAlinea "b- texto;" = none := by decide
example : decodificarCabecalhoAlinea "b-a) malformado;" = none := by decide
example : ¬ SaltoExtraidoConfere
    { papel := "recorte_estrutural", tipoFonte := .textoExtraido, urn := "", sourceId := 1,
      snapshot := "", sha256 := "", inicio := 0, fim := 33, linhaInicio := 1, linhaFim := 4,
      trechoExato := "I - item:\na) Um;\nb)Dois;\nc) Três." }
    .alinea 100 300 := by decide
example : decodificarCabecalhoArtigoLC95 "Art. 10º Dez." = some (10, true, true) := by decide
example : decodificarCabecalhoArtigoLC95 "Art. 1 ° Um." = some (1, true, true) := by decide
example : decodificarCabecalhoArtigoLC95 "Artigo\n7º Quebra." = some (7, false, true) := by decide
example : decodificarCabecalhoArtigoLC95 "Artigo 41- Os recursos" = some (41, false, false) := by decide
example : decodificarClausulaDelegacao
    "Art. 3º A fixação do valor e do procedimento para fiscalização e aplicação da multa serão definidos pelo Poder Executivo Municipal através de Decreto." =
    some { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel
example : decodificarClausulaDelegacao
    "§ 4° O Poder Executivo fica autorizado a estabelecer, por Decreto, redução sobre o ISSQN Fixo limitada a 20% (vinte por cento) do tributo." =
    some { materia := .reducaoTributaria, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 20 A atualização do Anexo 11 e Anexo 111 - Tabela de Valores por m2 se fará através de Decreto do Executivo Municipal." =
    some { materia := .atualizacaoTabelaIptuSemIndice, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 2º A atualização monetária da Tabela de Valores por m² se fará por Decreto, limitada ao INPC." =
    some { materia := .atualizacaoTabelaIptuSemIndice, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := true } := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 5º O valor da multa será fixado por Decreto, observados o mínimo de 10 UFM e o máximo de 100 UFM." =
    some { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := true } := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 1º O valor da multa será fixado por Decreto entre 0,5% e 2,5% do valor da operação." =
    some { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := true } := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 4º Fica o Poder Executivo autorizado a regulamentar esta Lei por Decreto no prazo de 90 dias." = none := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 1º É vedado ao Poder Executivo fixar por Decreto o valor da multa." = none := by decide +kernel
example : decodificarClausulaDelegacao
    "Art. 1º O Poder Executivo não poderá fixar por Decreto o valor da multa." = none := by decide +kernel
example : DelegacaoDecretoReservaLegalConfere
    { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "", sourceId := 10992,
      snapshot := "txt/10992.txt", sha256 := "", inicio := 0, fim := 150, linhaInicio := 1, linhaFim := 2,
      trechoExato := "Art. 3º A fixação do valor e do procedimento para fiscalização e aplicação da multa serão definidos pelo Poder Executivo Municipal através de Decreto." }
    { materia := .fixacaoMultaSemFaixa, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := false } := by decide +kernel
example : ¬ DelegacaoDecretoReservaLegalConfere
    { papel := "clausula_delegacao_decreto", tipoFonte := .textoExtraido, urn := "", sourceId := 10028,
      snapshot := "txt/10028.txt", sha256 := "", inicio := 0, fim := 99, linhaInicio := 1, linhaFim := 1,
      trechoExato := "Art. 2º A atualização monetária da Tabela de Valores por m² se fará por Decreto, limitada ao INPC." }
    { materia := .atualizacaoTabelaIptuSemIndice, instrumento := .decreto, possuiLimiteInflacaoOuFaixaLegal := true } := by decide +kernel
example : decodificarCabecalhoArtigoLC95 "Art. 9º-A Nove A." = some (9, true, true) := by decide
example : decodificarCabecalhoArtigoLC95 "Art. 1o OCR." = none := by decide
example : decodificarCabecalhoArtigoLC95 "Art 9. Bare." = none := by decide

example : decodificarDataSancao "\"data\":\"1998-05-28\"" = some 19980528 := by decide
example : decodificarDataSancao "\"data\":\"2024-02-30\"" = none := by decide

example : ehFormulaSancao "sanciono a seguinte LEI" = true := by decide
example : ehFormulaSancao "sanciono seguinte LEI" = true := by decide
example : ehFormulaSancao "promulgo a seguinte LEI" = true := by decide
example : ehFormulaSancao "aprovou a seguinte LEI" = false := by decide
example : decodificarValorBrl "R$ 26.535,60" = some 2653560 := by decide
example : decodificarValorBrl "R$\n26.000,00" = some 2600000 := by decide
example : decodificarValorBrl "R$7.654,50" = some 765450 := by decide
example : decodificarValorBrl "26.535,60" = none := by decide
example : decodificarDataExtensoDia "1º de janeiro de 2021" = some 20210101 := by decide
example : decodificarDataExtensoDia "1 ° de janeiro de 2021" = some 20210101 := by decide
example : decodificarDataExtensoDia "31 de fevereiro de 2021" = none := by decide

example : decodificarClausulaHierarquia "Fica revogada a Lei Complementar nº 10/2010." =
    some { operacao := .revoga, alvo := { tipo := .lc, numero := 10, ano := 2010 },
           artigo := 0, paragrafo := 0, dataEscrita := none } := by decide +kernel
example : decodificarClausulaHierarquia "Altera a Lei Complementar nº 10/2010." =
    some { operacao := .altera, alvo := { tipo := .lc, numero := 10, ano := 2010 },
           artigo := 0, paragrafo := 0, dataEscrita := none } := by decide +kernel
example : decodificarClausulaHierarquia "O art. 5º da Lei Complementar nº 10/2010 passa a vigorar com a seguinte redação:" =
    some { operacao := .altera, alvo := { tipo := .lc, numero := 10, ano := 2010 },
           artigo := 500, paragrafo := 0, dataEscrita := none } := by decide +kernel
example : decodificarClausulaHierarquia "Acrescenta o § 2º ao art. 5º da Lei Orgânica nº 1/1990." =
    some { operacao := .altera, alvo := { tipo := .lom, numero := 1, ano := 1990 },
           artigo := 500, paragrafo := 200, dataEscrita := none } := by decide +kernel
example : decodificarClausulaHierarquia "\"Altera a Lei Complementar nº 10/2010.\"" = none := by decide +kernel
example : decodificarClausulaHierarquia "Fica alterada pela Lei Complementar nº 10/2010." = none := by decide +kernel
example : decodificarClausulaHierarquia "Altera a Lei Complementar nº 10/2010" = none := by decide +kernel
example : decodificarClausulaHierarquia "Não altera a Lei Complementar nº 10/2010." = none := by decide +kernel
example : decodificarClausulaHierarquia "Altera a Lei Complementar nº 10/2010, salvo disposição em contrário." = none := by decide +kernel

example : somarDiasDia 20240228 1 = some 20240229 := by decide +kernel
example : somarDiasDia 20230228 1 = some 20230301 := by decide +kernel
example : somarDiasDia 20240131 30 = some 20240301 := by decide +kernel
example : somarDiasDia 20231215 30 = some 20240114 := by decide +kernel
example : somarDiasDia 20230229 1 = none := by decide +kernel

example : decodificarClausulaAcaoDispositivo "Fica alterado o art. 10 da Lei Complementar nº 10/2010." =
    some { operacao := .altera, alvo := { tipo := .lc, numero := 10, ano := 2010 },
           dispositivo := "art.10", dataEscrita := none } := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica revogado o § 2º do art. 5º-A da Lei Complementar nº 10/2010." =
    some { operacao := .revoga, alvo := { tipo := .lc, numero := 10, ano := 2010 },
           dispositivo := "art.5-A:par.2", dataEscrita := none } := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica alterada a redação da alínea \"a\" do inciso III do § 1º do art. 10 da Lei Complementar nº 10/2010:" =
    some { operacao := .altera, alvo := { tipo := .lc, numero := 10, ano := 2010 },
           dispositivo := "art.10:par.1:inc.III:al.a", dataEscrita := none } := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica alterado o Livro Segundo, Título II, Capítulo III, da Lei Complementar nº 026/2002, que passa a vigorar com a seguinte redação:" =
    some { operacao := .altera, alvo := { tipo := .lc, numero := 26, ano := 2002 },
           dispositivo := "livro.2:titulo.II:capitulo.III", dataEscrita := none } := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica alterado o Livro Segundo, Título Il, Capítulo Ill, da Lei Complementar nº 026/2002, que passa a vigorar com a seguinte redação:" = none := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica alterado o art. 10 da Lei Complementar nº 10/2010" = none := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica revogado o art. 10 da Lei Complementar nº 10/2010, salvo disposição em contrário." = none := by decide +kernel
example : decodificarClausulaAcaoDispositivo "Fica alterada pela Lei Complementar nº 10/2010." = none := by decide +kernel

example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor na data de sua publicação." =
    some .naPublicacao := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei Complementar entra em vigor na data de sua publicação, revogadas as disposições em contrário." =
    some .naPublicacao := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor decorridos 30 (trinta) dias de sua publicação." =
    some (.diasPosPublicacao 30) := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor em 1º de janeiro de 2022." =
    some (.dataExplicita 20220101) := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor a partir de 15/03/2022." =
    some (.dataExplicita 20220315) := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor decorridos 30 (sessenta) dias de sua publicação." = none := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor decorridos 30 dias úteis de sua publicação." = none := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor na data de sua publicação; exceto o art. 1º." = none := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor na data de sua publicação, produzindo efeitos em 1º de janeiro." = none := by decide +kernel
example : decodificarClausulaVigenciaColisao "Esta Lei entra em vigor na data de sua publicação" = none := by decide +kernel

example : decodificarCitacao "§ 1º do art. 99, § 2º, da Lei nº 100/2020" = none := by decide +kernel

example :
    let evAlvo : FonteTrecho := {
      papel := "texto_completo_alvo", tipoFonte := .textoExtraido,
      urn := "urn:lex:br;pr;marechal.candido.rondon:municipal:lei.complementar:2020-05-10;40",
      sourceId := 40, snapshot := "txt/40.txt",
      sha256 := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
      trechoExato := "Lei Complementar nº 40/2020\nArt. 1º Primeira disposição.\nArt. 2º Segunda disposição.\nArt. 3º Esta lei entra em vigor na data de sua publicação.\n",
      inicio := 0, fim := 144, linhaInicio := 1, linhaFim := 4, ponteiroJson := ""
    }
    (match escanearTextoCompletoAlvo evAlvo with
     | some (st, linhas) => verificarTextoCompletoAlvoLinhas st linhas evAlvo 9900 0
     | none => false) = true := by decide +kernel

example :
    let evAlvo : FonteTrecho := {
      papel := "texto_completo_alvo", tipoFonte := .textoExtraido,
      urn := "urn:lex:br;pr;marechal.candido.rondon:municipal:lei:2010-05-10;40",
      sourceId := 40, snapshot := "txt/40.txt",
      sha256 := "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
      trechoExato := "Lei nº 40/2010\nArt. 1º Primeira.\nArt. 2º Segunda.\nArt. 3º Terceira.\nART. 4º Esta Lei entra em vigor na data de sua publicação.\n",
      inicio := 0, fim := 127, linhaInicio := 1, linhaFim := 5, ponteiroJson := ""
    }
    escanearTextoCompletoAlvo evAlvo = none := by decide +kernel

end BrLaw.Evidencia
