/-!
# BrLaw.Relationships: proveniência de relações normativas e candidatos não verificados

Modela explicitamente a separação entre:

* **Relações registradas (`RecordedRelationship`)**, sempre rotuladas por proveniência
  (`explicitText` vs `saplNormaRelacionada`), tipo de relação e escopo (`norma` vs `dispositivo`);
* **Cláusulas de revogação genérica (`GenericRevocation`)**, que nunca criam arestas de revogação
  sem alvo expresso; e
* **Possíveis conflitos não verificados (`CandidateConflict`)**, mantidos em tipo distinto sem
  coerção para revogação confirmada.
-/
namespace BrLaw.Relationships

/-- Proveniência de uma relação normativa registrada. -/
inductive Provenance where
  | explicitText
  | saplNormaRelacionada
deriving Repr, DecidableEq

/-- Tipo de operação jurídica registrada entre duas normas. -/
inductive RelationshipKind where
  | revogaIntegral
  | revogaParcial
  | altera
  | acrescenta
  | regulamenta
  | outro
deriving Repr, DecidableEq

/-- Escopo da relação registrada: norma inteira ou dispositivo específico. -/
inductive RelationshipScope where
  | norma
  | dispositivo
deriving Repr, DecidableEq

/-- Relação normativa registrada a partir de texto expresso ou cadastro SAPL. -/
structure RecordedRelationship where
  sourceUrn : String
  targetUrn : Option String
  kind : RelationshipKind
  scope : RelationshipScope
  dispositivo : String := ""
  provenance : Provenance
deriving Repr, DecidableEq

/-- Cláusula de revogação genérica detectada no texto expresso da norma. -/
structure GenericRevocation where
  sourceUrn : String
  clause : String
  hasExplicitNamedTargets : Bool := false
deriving Repr, DecidableEq

/-- Possível conflito associado a revogação genérica, ainda não verificado. -/
structure CandidateConflict where
  sourceUrn : String
  targetUrn : String
  reason : String
deriving Repr, DecidableEq

/-- União explícita entre relação registrada e candidato não verificado. -/
inductive NormRelationEntry where
  | recorded (rel : RecordedRelationship)
  | candidate (cand : CandidateConflict)
deriving Repr, DecidableEq

/-- Predicado estrito para revogação integral de norma inteira com alvo resolvido. -/
def isConfirmedWholeNormRepeal (r : RecordedRelationship) : Bool :=
  r.kind == .revogaIntegral && r.scope == .norma && r.targetUrn.isSome

/-- Predicado para relações restritas a dispositivo específico. -/
def isDeviceLevelRelation (r : RecordedRelationship) : Bool :=
  r.scope == .dispositivo

/-- Um candidato não verificado nunca conta como revogação confirmada. -/
def entryIsConfirmedRepeal : NormRelationEntry → Bool
  | .recorded r => isConfirmedWholeNormRepeal r
  | .candidate _ => false

/-- Relações de saída registradas para `urn`. -/
def outboundFrom (urn : String) (rels : List RecordedRelationship) : List RecordedRelationship :=
  rels.filter (fun r => r.sourceUrn == urn)

/-- Relações de entrada registradas para `urn`. -/
def inboundTo (urn : String) (rels : List RecordedRelationship) : List RecordedRelationship :=
  rels.filter (fun r => r.targetUrn == some urn)

/-- Filtra relações registradas por proveniência exata. -/
def recordedOfProvenance (p : Provenance) (rels : List RecordedRelationship) :
    List RecordedRelationship :=
  rels.filter (fun r => r.provenance == p)

/-- Extrai apenas revogações integrais confirmadas, ignorando candidatos não verificados. -/
def confirmedRepeals (entries : List NormRelationEntry) : List RecordedRelationship :=
  entries.filterMap fun
    | .recorded r => if isConfirmedWholeNormRepeal r then some r else none
    | .candidate _ => none

/-! ## Teoremas estruturais de separação -/

theorem candidate_never_confirmed_repeal (c : CandidateConflict) :
    entryIsConfirmedRepeal (.candidate c) = false :=
  rfl

theorem confirmedRepeals_ignores_candidate (c : CandidateConflict)
    (rest : List NormRelationEntry) :
    confirmedRepeals (.candidate c :: rest) = confirmedRepeals rest :=
  rfl

theorem amendment_never_confirmed_repeal (r : RecordedRelationship)
    (h : r.kind = .altera) :
    isConfirmedWholeNormRepeal r = false := by
  simp [isConfirmedWholeNormRepeal, h]

theorem addition_never_confirmed_repeal (r : RecordedRelationship)
    (h : r.kind = .acrescenta) :
    isConfirmedWholeNormRepeal r = false := by
  simp [isConfirmedWholeNormRepeal, h]

theorem partial_repeal_never_confirmed_whole_repeal (r : RecordedRelationship)
    (h : r.kind = .revogaParcial) :
    isConfirmedWholeNormRepeal r = false := by
  simp [isConfirmedWholeNormRepeal, h]

theorem device_scope_never_confirmed_whole_repeal (r : RecordedRelationship)
    (h : r.scope = .dispositivo) :
    isConfirmedWholeNormRepeal r = false := by
  simp [isConfirmedWholeNormRepeal, h]

theorem unresolved_target_never_confirmed_repeal (r : RecordedRelationship)
    (h : r.targetUrn = none) :
    isConfirmedWholeNormRepeal r = false := by
  simp [isConfirmedWholeNormRepeal, h]

/-! ## Fixtures concretas verificadas no núcleo (`decide +kernel`) -/

private def urnLo4907 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2016-12-16;4907"

private def urnLo4879 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2016-09-29;4879"

private def urnLo4903 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2016-12-08;4903"

private def urnLo4663 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2014-05-08;4663"

private def urnLc14 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:1997-12-30;14"

private def urnLc4 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei.complementar:1996-07-08;4"

private def urnLo5492 : String :=
  "urn:lex:br;parana;marechal.candido.rondon:municipal:lei:2024-06-05;5492"

private def fixtureRelLo4907Text : RecordedRelationship :=
  { sourceUrn := urnLo4907
    targetUrn := some urnLo4879
    kind := .acrescenta
    scope := .dispositivo
    dispositivo := "art.4:par.6"
    provenance := .explicitText }

private def fixtureRelLo4907Sapl : RecordedRelationship :=
  { sourceUrn := urnLo4907
    targetUrn := some urnLo4879
    kind := .altera
    scope := .norma
    provenance := .saplNormaRelacionada }

private def fixtureRelLo4903Text : RecordedRelationship :=
  { sourceUrn := urnLo4903
    targetUrn := some urnLo4663
    kind := .revogaIntegral
    scope := .norma
    provenance := .explicitText }

private def fixtureRelLo4903Sapl : RecordedRelationship :=
  { sourceUrn := urnLo4903
    targetUrn := some urnLo4663
    kind := .revogaIntegral
    scope := .norma
    provenance := .saplNormaRelacionada }

private def fixtureLc14Mixed : List RecordedRelationship :=
  [ { sourceUrn := urnLc14
      targetUrn := none
      kind := .revogaIntegral
      scope := .norma
      provenance := .explicitText },
    { sourceUrn := urnLc14
      targetUrn := none
      kind := .revogaIntegral
      scope := .norma
      provenance := .explicitText },
    { sourceUrn := urnLc14
      targetUrn := some urnLc4
      kind := .revogaParcial
      scope := .dispositivo
      dispositivo := "art.3"
      provenance := .explicitText } ]

private def fixtureCandidateLo5492 : CandidateConflict :=
  { sourceUrn := urnLo5492
    targetUrn := urnLo4879
    reason := "generic_revocation_topic_overlap_unverified" }

theorem fixture_amendment_not_repeal_and_provenance_distinct :
    let rels := [fixtureRelLo4907Text, fixtureRelLo4907Sapl]
    isConfirmedWholeNormRepeal fixtureRelLo4907Text = false ∧
    isConfirmedWholeNormRepeal fixtureRelLo4907Sapl = false ∧
    (outboundFrom urnLo4907 rels).length = 2 ∧
    (inboundTo urnLo4879 rels).length = 2 ∧
    (recordedOfProvenance .explicitText rels).length = 1 ∧
    (recordedOfProvenance .saplNormaRelacionada rels).length = 1 := by
  decide +kernel

theorem fixture_whole_repeal_confirmed_with_separate_provenance :
    let rels := [fixtureRelLo4903Text, fixtureRelLo4903Sapl]
    isConfirmedWholeNormRepeal fixtureRelLo4903Text = true ∧
    isConfirmedWholeNormRepeal fixtureRelLo4903Sapl = true ∧
    (recordedOfProvenance .explicitText rels).length = 1 ∧
    (recordedOfProvenance .saplNormaRelacionada rels).length = 1 := by
  decide +kernel

theorem fixture_mixed_clause_separates_whole_from_device_repeal :
    let entries := fixtureLc14Mixed.map NormRelationEntry.recorded
    (confirmedRepeals entries).length = 0 ∧
    (fixtureLc14Mixed.filter (fun r => r.kind == .revogaIntegral && r.scope == .norma)).length = 2 ∧
    (fixtureLc14Mixed.filter isDeviceLevelRelation).length = 1 := by
  decide +kernel

theorem fixture_candidate_conflict_never_promotes_to_repeal :
    let entries : List NormRelationEntry :=
      [.candidate fixtureCandidateLo5492, .recorded fixtureRelLo4907Text]
    confirmedRepeals entries = [] ∧
    entryIsConfirmedRepeal (.candidate fixtureCandidateLo5492) = false := by
  decide +kernel

end BrLaw.Relationships
