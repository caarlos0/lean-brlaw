import BrLaw.Historico

namespace BrLaw.Regras

/-- Data de entrada em vigor da LC 101/2000 (LRF): 05/05/2000. -/
def inicioVigenciaLRF : Dia := 20000505

/-- Data de entrada em vigor da LC 173/2020 (publicação no DOU em 28/05/2020, art. 11), que inseriu os incisos III e IV no art. 21 da LRF. -/
def inicioVigenciaLC173 : Dia := 20200528

/-- Ano de eleição municipal regular (2000, 2004, 2008, ...). -/
def ehAnoEleitoralMunicipal (ano : Nat) : Bool :=
  ano ≥ 2000 && ano % 4 == 0

/-- Último dia do mandato municipal (31/12 do ano eleitoral que encerra o quadriênio contendo `ano`). -/
def fimMandatoMunicipal (ano : Nat) : Dia :=
  let anoFim := ano + ((4 - ano % 4) % 4)
  anoFim * 10000 + 1231

private def diasAntesDoMes (mes ano : Nat) : Nat :=
  let b := if BrLaw.Texto.bissexto ano then 1 else 0
  match mes with
  | 1 => 0
  | 2 => 31
  | 3 => 59 + b
  | 4 => 90 + b
  | 5 => 120 + b
  | 6 => 151 + b
  | 7 => 181 + b
  | 8 => 212 + b
  | 9 => 243 + b
  | 10 => 273 + b
  | 11 => 304 + b
  | 12 => 334 + b
  | _ => 0

/-- Número ordinal gregoriano (em dias) para um `Dia` válido (`aaaammdd`). -/
def diaOrdinal (d : Dia) : Nat :=
  let ano := d / 10000
  let mes := (d / 100) % 100
  let dia := d % 100
  let anosAnt := ano - 1
  let bissextos := anosAnt / 4 - anosAnt / 100 + anosAnt / 400
  anosAnt * 365 + bissextos + diasAntesDoMes mes ano + dia

/-- Mandato do titular de Poder ou órgão referido no art. 20 da LRF.
    `titularReeleito` registra se houve reeleição, mas nunca reinicia nem desloca o prazo legal. -/
structure MandatoTitularLRF where
  inicioMandato : Dia
  fimMandato : Dia
  titularReeleito : Bool := false
deriving Repr, DecidableEq

/-- Mandato quadrienal regular do Chefe do Poder Executivo municipal que contém `ano`. -/
def mandatoExecutivoMunicipal (ano : Nat) (titularReeleito : Bool := false) : MandatoTitularLRF :=
  let anoFim := ano + ((4 - ano % 4) % 4)
  let anoInicio := anoFim - 3
  { inicioMandato := anoInicio * 10000 + 101
    fimMandato := anoFim * 10000 + 1231
    titularReeleito := titularReeleito }

/-- Verifica se o intervalo do mandato possui datas gregorianas válidas e ordenadas. -/
def mandatoValidoLRF (m : MandatoTitularLRF) : Bool :=
  dataValidaDia m.inicioMandato &&
    dataValidaDia m.fimMandato &&
    m.inicioMandato ≤ m.fimMandato

/-- Verifica se `d` é uma data válida contida no mandato `m` (inclusive). -/
def dataNoMandatoLRF (d : Dia) (m : MandatoTitularLRF) : Bool :=
  dataValidaDia d &&
    mandatoValidoLRF m &&
    m.inicioMandato ≤ d &&
    d ≤ m.fimMandato

/-- Verifica se `d` recai nos últimos 180 dias corridos do mandato `m` (inclusive o último dia),
    independentemente de reeleição do titular. -/
def dentroUltimos180DiasDoMandato (d : Dia) (m : MandatoTitularLRF) : Bool :=
  dataNoMandatoLRF d m &&
    diaOrdinal m.fimMandato - diaOrdinal d < 180

/-- Verifica se a data está na janela dos últimos 180 dias do mandato municipal
    (`05/07` a `31/12` de ano eleitoral municipal, inclusive). -/
def dentroUltimos180DiasMandato (d : Dia) : Bool :=
  let ano := d / 10000
  dataValidaDia d &&
    ehAnoEleitoralMunicipal ano &&
    dentroUltimos180DiasDoMandato d (mandatoExecutivoMunicipal ano)

/-- Agente ou órgão aprovador/sancionador tipado para o art. 21 da LRF. -/
inductive AgenteAprovadorLRF where
  | chefeExecutivo
  | mesaLegislativo
  | presidenteTribunal
  | chefeMinisterioPublico
  | outroOrgaoArt20
  | naoQualificado
deriving Repr, DecidableEq

/-- Agentes cobertos pelos incisos II e III (titular de Poder ou órgão referido no art. 20). -/
def agenteQualificadoIncisoIIouIII : AgenteAprovadorLRF → Bool
  | .naoQualificado => false
  | _ => true

/-- Agentes expressamente elencados no caput do inciso IV da LRF art. 21. -/
def agenteQualificadoIncisoIV : AgenteAprovadorLRF → Bool
  | .chefeExecutivo | .mesaLegislativo | .presidenteTribunal | .chefeMinisterioPublico => true
  | .outroOrgaoArt20 | .naoQualificado => false

/-- Papel jurídico da data comprovada do ato (`publicacao` e `naoComprovado` não provam expedição/sanção). -/
inductive PapelDataAtoLRF where
  | sancao
  | promulgacao
  | edicao
  | aprovacao
  | publicacao
  | naoComprovado
deriving Repr, DecidableEq

/-- Escopo material do ato de pessoal no art. 21 da LRF. -/
inductive EscopoAtoPessoalLRF where
  | subsidioAgentePolitico
  | planoCarreira
  | nomeacaoConcurso
  | criacaoVagaSemNomeacao
  | reorganizacaoSemCustoComprovado
  | outroAtoDespesaPessoal
deriving Repr, DecidableEq

def papelDataValidoExpedicao : PapelDataAtoLRF → Bool
  | .sancao | .promulgacao | .edicao | .aprovacao => true
  | .publicacao | .naoComprovado => false

def papelDataValidoIncisoIV (escopo : EscopoAtoPessoalLRF) (papel : PapelDataAtoLRF) : Bool :=
  match escopo, papel with
  | .planoCarreira, .sancao
  | .planoCarreira, .promulgacao
  | .planoCarreira, .edicao
  | .planoCarreira, .aprovacao => true
  | .nomeacaoConcurso, .edicao => true
  | _, _ => false

def escopoQualificadoIncisoIIouIII : EscopoAtoPessoalLRF → Bool
  | .subsidioAgentePolitico | .planoCarreira | .nomeacaoConcurso | .outroAtoDespesaPessoal => true
  | .criacaoVagaSemNomeacao | .reorganizacaoSemCustoComprovado => false

def escopoQualificadoIncisoIV : EscopoAtoPessoalLRF → Bool
  | .planoCarreira | .nomeacaoConcurso => true
  | _ => false

/-- Identidade remuneratória comparável (cargo/carreira, nível/referência e carga horária semanal). -/
structure IdentidadeRemuneratoriaLRF where
  cargoOuCarreira : String
  nivelOuReferencia : String
  cargaHorariaSemanal : Nat
deriving Repr, DecidableEq

def identidadeRemuneratoriaValida (id : IdentidadeRemuneratoriaLRF) : Bool :=
  !id.cargoOuCarreira.isEmpty &&
    !id.nivelOuReferencia.isEmpty &&
    id.cargaHorariaSemanal > 0

def identidadeRemuneratoriaCompativel (anterior novo : IdentidadeRemuneratoriaLRF) : Bool :=
  identidadeRemuneratoriaValida anterior &&
    identidadeRemuneratoriaValida novo &&
    anterior == novo

/-- Base comprobatória do aumento de despesa com pessoal. -/
inductive BaseAumentoPessoalLRF where
  /-- Preferencial: impacto financeiro ou aumento de despesa com pessoal expressamente declarado. -/
  | custoDeclarado (valorAumentoCentavos : Nat)
  /-- Comparação de vencimento no mesmo cargo/carreira, nível/referência e carga horária
      contra norma anterior eficaz. -/
  | comparacaoRemuneratoria
      (anterior novo : IdentidadeRemuneratoriaLRF)
      (predecessorEficaz : Bool)
      (valorAnteriorCentavos valorNovoCentavos : Nat)
  /-- Comparação de subsídio de agente político contra norma anterior eficaz. -/
  | comparacaoSubsidioPolitico
      (cargoAnterior cargoNovo : String)
      (predecessorEficaz : Bool)
      (valorAnteriorCentavos valorNovoCentavos : Nat)
  /-- Ausência de aumento comprovado (inclui custo zero ou redução declarados). -/
  | semAumentoComprovado
deriving Repr, DecidableEq

def comprovaAumentoDespesaPessoal (escopo : EscopoAtoPessoalLRF) : BaseAumentoPessoalLRF → Bool
  | .custoDeclarado valor =>
    escopo != .criacaoVagaSemNomeacao &&
      escopo != .reorganizacaoSemCustoComprovado &&
      valor > 0
  | .comparacaoRemuneratoria ant novo predEficaz vAnt vNovo =>
    escopo == .planoCarreira &&
      predEficaz &&
      identidadeRemuneratoriaCompativel ant novo &&
      vNovo > vAnt
  | .comparacaoSubsidioPolitico cAnt cNovo predEficaz vAnt vNovo =>
    escopo == .subsidioAgentePolitico &&
      predEficaz &&
      !cAnt.isEmpty &&
      cAnt == cNovo &&
      vNovo > vAnt
  | .semAumentoComprovado => false

/-- Verifica se ao menos uma parcela válida do aumento é implementada após `fimMandato`. -/
def possuiParcelaPosMandato (datasParcelas : List Dia) (fimMandato : Dia) : Bool :=
  dataValidaDia fimMandato &&
    datasParcelas.any (fun d => dataValidaDia d && d > fimMandato)

/-- Verifica se o aumento produz efeitos financeiros nos últimos 180 dias do mandato `m`.
    Sem parcelas expressas, o efeito é concomitante à data do ato; com parcelas expressas,
    verifica se alguma parcela recai nos últimos 180 dias de `m`. -/
def efeitoFinanceiroNosUltimos180Dias (dataAto : Dia) (datasParcelas : List Dia)
    (m : MandatoTitularLRF) : Bool :=
  if datasParcelas.isEmpty then
    dentroUltimos180DiasDoMandato dataAto m
  else
    datasParcelas.any (fun d => dentroUltimos180DiasDoMandato d m)

/-- Fatos estruturados de ato normativo de pessoal avaliado sob o art. 21, II, III e IV da LRF. -/
structure AtoPessoalLRF where
  dataAto : Dia
  papelData : PapelDataAtoLRF
  agente : AgenteAprovadorLRF
  escopo : EscopoAtoPessoalLRF
  /-- Mandato do titular de Poder ou órgão (marco dos incisos II e III). -/
  mandatoTitular : Option MandatoTitularLRF
  /-- Mandato do Chefe do Poder Executivo (marco do inciso IV, alíneas `a` e `b`). -/
  mandatoExecutivo : Option MandatoTitularLRF
  /-- Cronograma de datas de implementação das parcelas do aumento (`aaaammdd`). -/
  datasParcelas : List Dia
  /-- Base comprobatória do aumento de despesa com pessoal. -/
  baseAumento : BaseAumentoPessoalLRF
  /-- Quando `true` em subsídio de agente eletivo, exclui o inciso III por anterioridade
      constitucional (CF art. 29, VI), sem afastar o inciso II. -/
  anterioridadeConstitucionalEletiva : Bool := false
deriving Repr, DecidableEq

/-- LRF (LC 101/2000), art. 21, II (redação original, vigência 05/05/2000):
    nulidade de pleno direito de ato que resulte em aumento da despesa com pessoal
    expedido nos 180 dias anteriores ao final do mandato do titular de Poder ou órgão. -/
def violaLrfArt21IncisoII (ato : AtoPessoalLRF) : Bool :=
  match ato.mandatoTitular with
  | none => false
  | some m =>
    dataValidaDia ato.dataAto &&
      ato.dataAto ≥ inicioVigenciaLRF &&
      papelDataValidoExpedicao ato.papelData &&
      agenteQualificadoIncisoIIouIII ato.agente &&
      escopoQualificadoIncisoIIouIII ato.escopo &&
      dentroUltimos180DiasDoMandato ato.dataAto m &&
      comprovaAumentoDespesaPessoal ato.escopo ato.baseAumento

/-- LRF (LC 101/2000), art. 21, III (redação da LC 173/2020, vigência 28/05/2020):
    nulidade de pleno direito de ato de aumento da despesa com pessoal que preveja parcelas a
    serem implementadas em períodos posteriores ao final do mandato do titular de Poder ou órgão. -/
def violaLrfArt21IncisoIII (ato : AtoPessoalLRF) : Bool :=
  match ato.mandatoTitular with
  | none => false
  | some m =>
    dataValidaDia ato.dataAto &&
      ato.dataAto ≥ inicioVigenciaLC173 &&
      papelDataValidoExpedicao ato.papelData &&
      agenteQualificadoIncisoIIouIII ato.agente &&
      escopoQualificadoIncisoIIouIII ato.escopo &&
      dataNoMandatoLRF ato.dataAto m &&
      !(ato.escopo == .subsidioAgentePolitico && ato.anterioridadeConstitucionalEletiva) &&
      possuiParcelaPosMandato ato.datasParcelas m.fimMandato &&
      comprovaAumentoDespesaPessoal ato.escopo ato.baseAumento

/-- LRF (LC 101/2000), art. 21, IV, `a` (redação da LC 173/2020, vigência 28/05/2020):
    aprovação, edição ou sanção, por agente qualificado no inciso IV, de plano de carreira ou
    nomeação de concursados que resulte em aumento da despesa com pessoal nos 180 dias
    anteriores ao final do mandato do Chefe do Poder Executivo. -/
def violaLrfArt21IncisoIVa (ato : AtoPessoalLRF) : Bool :=
  match ato.mandatoExecutivo with
  | none => false
  | some mExec =>
    dataValidaDia ato.dataAto &&
      ato.dataAto ≥ inicioVigenciaLC173 &&
      papelDataValidoIncisoIV ato.escopo ato.papelData &&
      agenteQualificadoIncisoIV ato.agente &&
      escopoQualificadoIncisoIV ato.escopo &&
      dataNoMandatoLRF ato.dataAto mExec &&
      efeitoFinanceiroNosUltimos180Dias ato.dataAto ato.datasParcelas mExec &&
      comprovaAumentoDespesaPessoal ato.escopo ato.baseAumento

/-- LRF (LC 101/2000), art. 21, IV, `b` (redação da LC 173/2020, vigência 28/05/2020):
    aprovação, edição ou sanção, por agente qualificado no inciso IV, de plano de carreira ou
    nomeação de concursados que preveja parcelas a serem implementadas em períodos posteriores
    ao final do mandato do Chefe do Poder Executivo. -/
def violaLrfArt21IncisoIVb (ato : AtoPessoalLRF) : Bool :=
  match ato.mandatoExecutivo with
  | none => false
  | some mExec =>
    dataValidaDia ato.dataAto &&
      ato.dataAto ≥ inicioVigenciaLC173 &&
      papelDataValidoIncisoIV ato.escopo ato.papelData &&
      agenteQualificadoIncisoIV ato.agente &&
      escopoQualificadoIncisoIV ato.escopo &&
      dataNoMandatoLRF ato.dataAto mExec &&
      possuiParcelaPosMandato ato.datasParcelas mExec.fimMandato &&
      comprovaAumentoDespesaPessoal ato.escopo ato.baseAumento

/-- LRF (LC 101/2000), art. 21, IV (alíneas `a` ou `b`). -/
def violaLrfArt21IncisoIV (ato : AtoPessoalLRF) : Bool :=
  violaLrfArt21IncisoIVa ato || violaLrfArt21IncisoIVb ato

/-- Violação combinada do art. 21, II, III ou IV da LRF (LC 101/2000). -/
def violaLrfArt21 (ato : AtoPessoalLRF) : Bool :=
  violaLrfArt21IncisoII ato || violaLrfArt21IncisoIII ato || violaLrfArt21IncisoIV ato

inductive DestinoAlienacaoLRF where
  | despesaCorrente
  | despesaCapital
  | rgpsPorLei
  | rppsPorLei
  | naoComprovado
deriving Repr, DecidableEq

structure AtoAlienacaoLRF where
  dataSancao : Dia
  receitaAlienacaoPatrimonioPublico : Bool
  destino : DestinoAlienacaoLRF
deriving Repr, DecidableEq

/-- LRF, art. 44: destinação normativa de receita de alienação patrimonial, sem afirmar execução. -/
def violaLrfArt44 (ato : AtoAlienacaoLRF) : Bool :=
  dataValidaDia ato.dataSancao &&
  ato.dataSancao ≥ inicioVigenciaLRF &&
  ato.receitaAlienacaoPatrimonioPublico &&
  ato.destino == .despesaCorrente

example : violaLrfArt44 ⟨20000505, true, .despesaCorrente⟩ = true := by decide +kernel
example : violaLrfArt44 ⟨20000504, true, .despesaCorrente⟩ = false := by decide +kernel
example : violaLrfArt44 ⟨20000505, false, .despesaCorrente⟩ = false := by decide +kernel
example : violaLrfArt44 ⟨20000505, true, .despesaCapital⟩ = false := by decide +kernel
example : violaLrfArt44 ⟨20000505, true, .rgpsPorLei⟩ = false := by decide +kernel
example : violaLrfArt44 ⟨20000505, true, .rppsPorLei⟩ = false := by decide +kernel
example : violaLrfArt44 ⟨20000505, true, .naoComprovado⟩ = false := by decide +kernel

/-- Data de início da produção de efeitos do art. 14-A da LRF (LC 224/2025): 01/01/2026. -/
def inicioVigenciaLRFArt14A : Dia := 20260101

/-- Natureza fiscal do benefício ou programa normativo para fins dos arts. 14 e 14-A da LRF. -/
inductive NaturezaBeneficioLRF where
  | beneficioTributarioComRenuncia
  | creditoNaoTributario
  | parcelamentoPuro
  | compensacaoCreditoPrivado
  | naoComprovado
deriving Repr, DecidableEq

/-- Exceções legais expressas que afastam a incidência da contradição do art. 14/14-A. -/
inductive ExcecaoLRFArt14 where
  | nenhuma
  | cancelamentoAbaixoCustoCobranca
  | calamidadeOuEmergenciaPublica
deriving Repr, DecidableEq

/-- Via de cumprimento do art. 14 expressamente invocada no texto da norma. -/
inductive ViaLRFArt14 where
  | naoEspecificada
  | incisoI
  | incisoII
  | incisosIeII
deriving Repr, DecidableEq

/-- Contradição textual positiva observável sob o art. 14 da LRF (LC 101/2000).
    Não modela silêncio nem ausência de demonstrativo externo. -/
inductive ContradicaoLRFArt14 where
  | cronogramaExerciciosIncorreto (dataInicioBeneficio : Dia) (ano1 ano2 ano3 : Nat)
  | dispensaExpressaArt14
  | vigenciaAnteriorCompensacaoIncisoII (dataInicioBeneficio dataCompensacao : Dia)
deriving Repr, DecidableEq

structure AtoBeneficioLRFArt14 where
  dataSancao : Dia
  natureza : NaturezaBeneficioLRF
  excecao : ExcecaoLRFArt14
  via : ViaLRFArt14
  contradicao : ContradicaoLRFArt14
deriving Repr, DecidableEq

/-- Verifica se três exercícios distintos formam exatamente o triênio `[anoBase, anoBase + 1, anoBase + 2]`. -/
def cronogramaTrienioCompativel (anoBase ano1 ano2 ano3 : Nat) : Bool :=
  let anos := [ano1, ano2, ano3]
  anoBase > 0 &&
  ano1 != ano2 && ano1 != ano3 && ano2 != ano3 &&
  anos.contains anoBase &&
  anos.contains (anoBase + 1) &&
  anos.contains (anoBase + 2)

/-- LRF (LC 101/2000), art. 14: contradição textual positiva em benefício tributário com renúncia de receita. -/
def violaLrfArt14 (ato : AtoBeneficioLRFArt14) : Bool :=
  dataValidaDia ato.dataSancao &&
  ato.dataSancao ≥ inicioVigenciaLRF &&
  ato.natureza == .beneficioTributarioComRenuncia &&
  ato.excecao == .nenhuma &&
  match ato.contradicao with
  | .cronogramaExerciciosIncorreto dataInicio ano1 ano2 ano3 =>
    dataValidaDia dataInicio &&
    ano1 ≥ 1000 && ano1 ≤ 9999 &&
    ano2 ≥ 1000 && ano2 ≤ 9999 &&
    ano3 ≥ 1000 && ano3 ≤ 9999 &&
    ano1 != ano2 && ano1 != ano3 && ano2 != ano3 &&
    !cronogramaTrienioCompativel (dataInicio / 10000) ano1 ano2 ano3
  | .dispensaExpressaArt14 =>
    true
  | .vigenciaAnteriorCompensacaoIncisoII dataInicio dataCompensacao =>
    ato.via == .incisoII &&
    dataValidaDia dataInicio &&
    dataValidaDia dataCompensacao &&
    dataInicio < dataCompensacao

/-- Escopo subjetivo de beneficiário expressamente declarado para fins do art. 14-A da LRF. -/
inductive BeneficiarioLRFArt14A where
  | pessoaJuridica
  | pessoaFisica
  | naoEspecificado
deriving Repr, DecidableEq

/-- Natureza do prazo declarado no dispositivo para fins do art. 14-A da LRF. -/
inductive TipoPrazoLRFArt14A where
  | vigenciaBeneficio
  | parcelamentoPagamento
  | diferimentoTributario
  | naoComprovado
deriving Repr, DecidableEq

/-- Ressalvas do art. 14-A da LRF (LC 224/2025, §§ 1º e 5º). -/
inductive RessalvaLRFArt14A where
  | nenhuma
  | investimentoLongoPrazo
  | diferimentoAte60Meses
  | diferimentoCalamidadeOuEmergencia
deriving Repr, DecidableEq

structure AtoBeneficioLRFArt14A where
  dataSancao : Dia
  natureza : NaturezaBeneficioLRF
  excecaoArt14 : ExcecaoLRFArt14
  beneficiario : BeneficiarioLRFArt14A
  tipoPrazo : TipoPrazoLRFArt14A
  prazoMeses : Nat
  ressalva : RessalvaLRFArt14A
deriving Repr, DecidableEq

/-- LRF (LC 101/2000), art. 14-A, II, §§ 1º e 5º (LC 224/2025, efeitos desde 01/01/2026):
    benefício tributário concedido a pessoa jurídica com prazo de vigência declarado superior
    a 5 anos (60 meses), distinto de prazo de parcelamento e respeitadas as ressalvas legais.
    Aplica-se a todos os entes federados, inclusive Municípios (LRF art. 1º, § 2º). -/
def violaLrfArt14A (ato : AtoBeneficioLRFArt14A) : Bool :=
  dataValidaDia ato.dataSancao &&
  ato.dataSancao ≥ inicioVigenciaLRFArt14A &&
  ato.natureza == .beneficioTributarioComRenuncia &&
  ato.excecaoArt14 == .nenhuma &&
  ato.beneficiario == .pessoaJuridica &&
  (ato.tipoPrazo == .vigenciaBeneficio || ato.tipoPrazo == .diferimentoTributario) &&
  ato.prazoMeses > 60 &&
  ato.ressalva == .nenhuma

example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .cronogramaExerciciosIncorreto 20250310 2022 2023 2024⟩ = true := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .cronogramaExerciciosIncorreto 20250310 2025 2026 2027⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .cronogramaExerciciosIncorreto 20250310 2027 2026 2025⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .cronogramaExerciciosIncorreto 20250310 2025 2025 2026⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20010505, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .cronogramaExerciciosIncorreto 19990701 1999 2000 2001⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20000505, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .dispensaExpressaArt14⟩ = true := by decide +kernel
example : violaLrfArt14
    ⟨20000504, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificada,
      .dispensaExpressaArt14⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .incisoII,
      .vigenciaAnteriorCompensacaoIncisoII 20250401 20260101⟩ = true := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .incisoI,
      .vigenciaAnteriorCompensacaoIncisoII 20250401 20260101⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .incisosIeII,
      .vigenciaAnteriorCompensacaoIncisoII 20250401 20260101⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .nenhuma, .incisoII,
      .vigenciaAnteriorCompensacaoIncisoII 20260101 20260101⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .creditoNaoTributario, .nenhuma, .naoEspecificada,
      .dispensaExpressaArt14⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .parcelamentoPuro, .nenhuma, .naoEspecificada,
      .dispensaExpressaArt14⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .compensacaoCreditoPrivado, .nenhuma, .naoEspecificada,
      .dispensaExpressaArt14⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .cancelamentoAbaixoCustoCobranca, .naoEspecificada,
      .dispensaExpressaArt14⟩ = false := by decide +kernel
example : violaLrfArt14
    ⟨20250310, .beneficioTributarioComRenuncia, .calamidadeOuEmergenciaPublica, .naoEspecificada,
      .dispensaExpressaArt14⟩ = false := by decide +kernel

example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .pessoaJuridica,
      .vigenciaBeneficio, 61, .nenhuma⟩ = true := by decide +kernel
example : violaLrfArt14A
    ⟨20251231, .beneficioTributarioComRenuncia, .nenhuma, .pessoaJuridica,
      .vigenciaBeneficio, 72, .nenhuma⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .pessoaJuridica,
      .vigenciaBeneficio, 60, .nenhuma⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .pessoaJuridica,
      .parcelamentoPagamento, 120, .nenhuma⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .pessoaJuridica,
      .diferimentoTributario, 60, .diferimentoAte60Meses⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .pessoaJuridica,
      .vigenciaBeneficio, 120, .investimentoLongoPrazo⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .pessoaFisica,
      .vigenciaBeneficio, 72, .nenhuma⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .nenhuma, .naoEspecificado,
      .vigenciaBeneficio, 72, .nenhuma⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .creditoNaoTributario, .nenhuma, .pessoaJuridica,
      .vigenciaBeneficio, 72, .nenhuma⟩ = false := by decide +kernel
example : violaLrfArt14A
    ⟨20260101, .beneficioTributarioComRenuncia, .calamidadeOuEmergenciaPublica, .pessoaJuridica,
      .vigenciaBeneficio, 72, .nenhuma⟩ = false := by decide +kernel

/-! ### LRF art. 26 (destinação de recursos ao setor privado e subvenções) -/

/-- Natureza jurídica da destinação de recursos sob o art. 26 e § 2º da LRF (LC 101/2000). -/
inductive NaturezaDestinacaoLRFArt26 where
  /-- Subvenção social ou econômica, auxílio financeiro ou contribuição a entidade privada (§ 2º). -/
  | subvencaoOuAuxilioPrivado
  /-- Cobertura direta ou indireta de necessidades de pessoas físicas ou déficits de pessoas jurídicas (caput). -/
  | coberturaDeficitOuNecessidade
  /-- Concessão de empréstimo, financiamento, refinanciamento, prorrogação ou composição de dívida (§ 2º). -/
  | emprestimoOuFinanciamento
  /-- Participação em constituição ou aumento de capital (§ 2º). -/
  | participacaoCapital
  /-- Contratação pública bilateral (licitação, pregão, compra, prestação de serviços ou obra). -/
  | contratacaoPublica
  /-- Transferência intergovernamental ou outra despesa fora do escopo do art. 26. -/
  | transferenciaForaEscopo
  | naoComprovado
deriving Repr, DecidableEq

/-- Destinações de recursos cobertas pelo art. 26, caput e § 2º da LRF. -/
def destinacaoCobertaLrfArt26 : NaturezaDestinacaoLRFArt26 → Bool
  | .subvencaoOuAuxilioPrivado
  | .coberturaDeficitOuNecessidade
  | .emprestimoOuFinanciamento
  | .participacaoCapital => true
  | .contratacaoPublica | .transferenciaForaEscopo | .naoComprovado => false

/-- Natureza jurídica do beneficiário da destinação sob o art. 26 da LRF. -/
inductive NaturezaBeneficiarioLRFArt26 where
  | entidadePrivada
  | pessoaFisica
  | enteOuOrgaoPublico
  | naoComprovado
deriving Repr, DecidableEq

/-- Beneficiários alcançados pelo art. 26 da LRF (setor privado: entidades privadas ou pessoas físicas). -/
def beneficiarioCobertoLrfArt26 : NaturezaBeneficiarioLRFArt26 → Bool
  | .entidadePrivada | .pessoaFisica => true
  | .enteOuOrgaoPublico | .naoComprovado => false

/-- Requisito de autorização por lei específica do art. 26, caput da LRF. -/
inductive AutorizacaoEspecificaLRFArt26 where
  | leiEspecificaComIdentificacao
  | genericaOuNaoComprovada
deriving Repr, DecidableEq

/-- Exceção expressa do art. 26, § 1º da LRF: instituições financeiras e Banco Central do Brasil
    enquanto entes concedentes no exercício de suas atribuições precípuas. -/
inductive ExcecaoLRFArt26 where
  | nenhuma
  | instituicaoFinanceiraAtribuicaoPrecipua
  | bancoCentralAtribuicaoPrecipua
deriving Repr, DecidableEq

/-- Domínios fechados de finalidade material de subvenção ou dotação orçamentária
    para verificação conservadora de incompatibilidade sob o art. 26 da LRF. -/
inductive FinalidadeSubvencaoLRFArt26 where
  | saude
  | educacao
  | assistenciaSocial
  | esporte
  | cultura
  | agricultura
  | habitacao
  | saneamento
  | eventosFestivos
  | infraestruturaViaria
deriving Repr, DecidableEq

/-- Alvo expresso de vedação na LDO do mesmo exercício (condição subjetiva do beneficiário
    ou finalidade material vedada). -/
inductive AlvoVedacaoLdoLRFArt26 where
  | entidadeComFinsLucrativos
  | finalidadeVedada (finalidade : FinalidadeSubvencaoLRFArt26)
deriving Repr, DecidableEq

/-- Verifica se uma cadeia representa uma raiz CNPJ válida de 8 dígitos ASCII não nula. -/
def raizCnpjValidaLrfArt26 (s : String) : Bool :=
  let cs := BrLaw.Texto.stringToChars s
  cs.length == 8 && cs.all BrLaw.Texto.ehDigitoAscii && cs.any (fun c => c != '0')

/-- Verifica se uma cadeia representa chave orçamentária programática de 6 segmentos
    (`OO.UU[U].FF.SSS.PPPP.AAAA`), rejeitando códigos nus de natureza da despesa. -/
def chaveDotacaoValidaLrfArt26 (s : String) : Bool :=
  let rec splitDot (cs cur : List Char) (acc : List (List Char)) : List (List Char) :=
    match cs with
    | [] => (cur.reverse :: acc).reverse
    | c :: rest =>
      if c == '.' then splitDot rest [] (cur.reverse :: acc)
      else splitDot rest (c :: cur) acc
  match splitDot (BrLaw.Texto.stringToChars s) [] [] with
  | [s1, s2, s3, s4, s5, s6] =>
    s1.length == 2 && (s2.length == 2 || s2.length == 3) &&
    s3.length == 2 && s4.length == 3 && s5.length == 4 && s6.length == 4 &&
    [s1, s2, s3, s4, s5, s6].all (fun seg => seg.all BrLaw.Texto.ehDigitoAscii)
  | _ => false

/-- Contradição textual positiva sob o art. 26 da LRF (LC 101/2000).
    Não modela ausência de texto nem anomalias meramente contábeis de código de natureza. -/
inductive ContradicaoLRFArt26 where
  /-- LDO do mesmo exercício fixa teto financeiro expresso superado pelo valor concedido. -/
  | tetoValorLdoExcedido
      (exercicioLdo tetoLdoCentavos : Nat)
  /-- LDO do mesmo exercício veda expressamente condição subjetiva do beneficiário ou
      finalidade adotada expressamente pelo ato concessivo. -/
  | vedacaoExpressaLdo
      (exercicioLdo : Nat)
      (alvoAto alvoVedadoLdo : AlvoVedacaoLdoLRFArt26)
  /-- Dotação orçamentária (LOA ou crédito adicional) citada pelo ato vincula exclusivamente
      a mesma chave orçamentária, no mesmo exercício, a beneficiário de raiz CNPJ distinta. -/
  | dotacaoBeneficiarioDivergente
      (exercicioOrcamento : Nat)
      (chaveDotacaoAto chaveDotacaoOrcamento raizCnpjAto raizCnpjOrcamento : String)
      (vinculacaoExclusiva : Bool)
  /-- Dotação orçamentária (LOA ou crédito adicional) citada pelo ato restringe exclusivamente
      a mesma chave orçamentária, no mesmo exercício, a finalidade material distinta. -/
  | dotacaoFinalidadeDivergente
      (exercicioOrcamento : Nat)
      (chaveDotacaoAto chaveDotacaoOrcamento : String)
      (finalidadeAto finalidadeOrcamento : FinalidadeSubvencaoLRFArt26)
      (vinculacaoExclusiva : Bool)
deriving Repr, DecidableEq

/-- Fatos estruturados de destinação de recursos ao setor privado avaliada sob o art. 26 da LRF. -/
structure AtoSubvencaoLRFArt26 where
  dataSancao : Dia
  dataReferencia : Dia
  exercicio : Nat
  natureza : NaturezaDestinacaoLRFArt26
  beneficiario : NaturezaBeneficiarioLRFArt26
  autorizacao : AutorizacaoEspecificaLRFArt26
  excecao : ExcecaoLRFArt26
  valorCentavos : Nat
  contradicao : ContradicaoLRFArt26
deriving Repr, DecidableEq

/-- LRF (LC 101/2000), art. 26, caput, §§ 1º e 2º: destinação de recursos ao setor privado
    (incluindo subvenções) que contradiz expressamente condição da LDO do mesmo exercício
    ou dotação orçamentária/crédito adicional expressamente citada no ato. -/
def violaLrfArt26 (ato : AtoSubvencaoLRFArt26) : Bool :=
  dataValidaDia ato.dataSancao &&
  dataValidaDia ato.dataReferencia &&
  ato.dataReferencia ≤ ato.dataSancao &&
  ato.dataSancao ≥ inicioVigenciaLRF &&
  ato.exercicio ≥ 2000 &&
  destinacaoCobertaLrfArt26 ato.natureza &&
  beneficiarioCobertoLrfArt26 ato.beneficiario &&
  ato.autorizacao == .leiEspecificaComIdentificacao &&
  ato.excecao == .nenhuma &&
  ato.valorCentavos > 0 &&
  match ato.contradicao with
  | .tetoValorLdoExcedido exercLdo tetoLdo =>
    ato.exercicio == exercLdo &&
    tetoLdo > 0 &&
    ato.valorCentavos > tetoLdo
  | .vedacaoExpressaLdo exercLdo alvoAto alvoVedado =>
    ato.exercicio == exercLdo &&
    alvoAto == alvoVedado
  | .dotacaoBeneficiarioDivergente exercOrc chaveAto chaveOrc raizAto raizOrc exclusiva =>
    ato.exercicio == exercOrc &&
    exclusiva &&
    chaveDotacaoValidaLrfArt26 chaveAto &&
    chaveAto == chaveOrc &&
    raizCnpjValidaLrfArt26 raizAto &&
    raizCnpjValidaLrfArt26 raizOrc &&
    raizAto != raizOrc
  | .dotacaoFinalidadeDivergente exercOrc chaveAto chaveOrc finAto finOrc exclusiva =>
    ato.exercicio == exercOrc &&
    exclusiva &&
    chaveDotacaoValidaLrfArt26 chaveAto &&
    chaveAto == chaveOrc &&
    finAto != finOrc

example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 10000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2026 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250310, 20251210, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20000504, 19990615, 2000, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2000 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20000505, 19990615, 2000, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2000 10000000⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 5000000,
      .vedacaoExpressaLdo 2025 .entidadeComFinsLucrativos .entidadeComFinsLucrativos⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 5000000,
      .vedacaoExpressaLdo 2025 (.finalidadeVedada .eventosFestivos) (.finalidadeVedada .eventosFestivos)⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 5000000,
      .vedacaoExpressaLdo 2025 (.finalidadeVedada .saude) (.finalidadeVedada .eventosFestivos)⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20241210, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoBeneficiarioDivergente 2025 "02.008.12.367.0020.2045" "02.008.12.367.0020.2045"
        "11111111" "22222222" true⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20241210, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoBeneficiarioDivergente 2025 "3.1.50.43.0000" "3.1.50.43.0000"
        "11111111" "22222222" true⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20241210, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoBeneficiarioDivergente 2025 "02.008.12.367.0020.2045" "02.008.12.367.0020.2045"
        "11111111" "11111111" true⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20241210, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoBeneficiarioDivergente 2025 "02.008.12.367.0020.2045" "02.008.12.367.0020.2045"
        "11111111" "22222222" false⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20250215, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoFinalidadeDivergente 2025 "02.008.12.367.0020.2045" "02.008.12.367.0020.2045"
        .esporte .saude true⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20250215, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoFinalidadeDivergente 2025 "3.1.50.43.0000" "3.1.50.43.0000"
        .esporte .saude true⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20250215, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 12000000,
      .dotacaoFinalidadeDivergente 2025 "02.008.12.367.0020.2045" "02.008.12.367.0020.2045"
        .saude .saude true⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .contratacaoPublica, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .transferenciaForaEscopo, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .enteOuOrgaoPublico,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .genericaOuNaoComprovada, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .instituicaoFinanceiraAtribuicaoPrecipua, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .subvencaoOuAuxilioPrivado, .entidadePrivada,
      .leiEspecificaComIdentificacao, .bancoCentralAtribuicaoPrecipua, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = false := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .emprestimoOuFinanciamento, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = true := by decide +kernel
example : violaLrfArt26
    ⟨20250510, 20240615, 2025, .participacaoCapital, .entidadePrivada,
      .leiEspecificaComIdentificacao, .nenhuma, 15000000,
      .tetoValorLdoExcedido 2025 10000000⟩ = true := by decide +kernel

end BrLaw.Regras
