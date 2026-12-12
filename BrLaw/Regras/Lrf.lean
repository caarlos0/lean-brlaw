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

/-- Verifica se a data está na janela dos últimos 180 dias do mandato municipal
    (`05/07` a `31/12` de ano eleitoral municipal, inclusive). -/
def dentroUltimos180DiasMandato (d : Dia) : Bool :=
  let ano := d / 10000
  dataValidaDia d &&
    ehAnoEleitoralMunicipal ano &&
    d ≥ ano * 10000 + 705 &&
    d ≤ ano * 10000 + 1231

/-- Fatos estruturados de ato normativo que fixa ou majora despesa com pessoal (subsídios). -/
structure AtoPessoalLRF where
  dataSancao : Dia
  dataEficacia : Dia
  valorAnteriorCentavos : Nat
  valorNovoCentavos : Nat
deriving Repr, DecidableEq

/-- LRF (LC 101/2000), art. 21, II (redação original, vigência 05/05/2000):
    nulidade de pleno direito de ato que resulte em aumento da despesa com pessoal
    expedido nos 180 dias anteriores ao final do mandato do titular de Poder ou órgão. -/
def violaLrfArt21IncisoII (ato : AtoPessoalLRF) : Bool :=
  dataValidaDia ato.dataSancao &&
    ato.dataSancao ≥ inicioVigenciaLRF &&
    dentroUltimos180DiasMandato ato.dataSancao &&
    ato.valorNovoCentavos > ato.valorAnteriorCentavos

/-- LRF (LC 101/2000), art. 21, III e IV (redação da LC 173/2020, vigência 28/05/2020):
    nulidade de pleno direito de ato de aumento de despesa com pessoal que preveja parcelas ou
    eficácia em períodos posteriores ao final do mandato. -/
def violaLrfArt21IncisosIIIeIV (ato : AtoPessoalLRF) : Bool :=
  dataValidaDia ato.dataSancao &&
    dataValidaDia ato.dataEficacia &&
    ato.dataSancao ≥ inicioVigenciaLC173 &&
    ato.dataEficacia > fimMandatoMunicipal (ato.dataSancao / 10000) &&
    ato.valorNovoCentavos > ato.valorAnteriorCentavos

/-- Violação combinada do art. 21, II, III e IV da LRF (LC 101/2000). -/
def violaLrfArt21 (ato : AtoPessoalLRF) : Bool :=
  violaLrfArt21IncisoII ato || violaLrfArt21IncisosIIIeIV ato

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

end BrLaw.Regras
