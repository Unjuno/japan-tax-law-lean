import JapanTaxLaw.CustomsJointDocumentDemand

/-
Independent restatement of the p1-p3 demand structure for 429CO0000000324 art.3.
The `spec*` definitions below never call `demands`, `demandCount` or `cappedCount`.
LEGAL_REVIEW_PENDING. No sorry, admit, axiom or Classical.choice.
-/

namespace JapanTaxLaw.CustomsJointDocumentDemand

/-- p1-p3 for 大韓民国 origin: origin cert (may), material cert (may), decision docs (may),
production cert (must), rate docs (must). -/
def specDemandsKorea : List (Doc × Mode) :=
  [(Doc.originCert, Mode.may), (Doc.materialCert, Mode.may), (Doc.decisionDocs, Mode.may),
   (Doc.productionCert, Mode.must), (Doc.rateDocs, Mode.must)]

/-- p1-p2 for 中国 origin. -/
def specDemandsChina : List (Doc × Mode) :=
  [(Doc.originCert, Mode.may), (Doc.materialCert, Mode.may), (Doc.decisionDocs, Mode.may)]

/-- p1 only for any other origin. -/
def specDemandsOther : List (Doc × Mode) :=
  [(Doc.originCert, Mode.may)]

/-- Independent demand table by origin. -/
def specDemands (origin : Origin) : List (Doc × Mode) :=
  match origin with
  | .korea => specDemandsKorea
  | .china => specDemandsChina
  | .other => specDemandsOther

def specDemandCount (origin : Origin) : Nat := (specDemands origin).length

/-- Truncation written as a conditional, not as `min`. -/
def specCappedCount (origin : Origin) (cap : Nat) : Nat :=
  if cap < specDemandCount origin then cap else specDemandCount origin

theorem agreeDemands (origin : Origin) : demands origin = specDemands origin := by
  cases origin <;> rfl

theorem agreeDemandCount (origin : Origin) : demandCount origin = specDemandCount origin := by
  cases origin <;> rfl

private theorem min_eq_if (a b : Nat) : min a b = if b < a then b else a := by
  rw [Nat.min_def]
  by_cases h : a ≤ b
  · have h' : ¬ b < a := Nat.not_lt.mpr h
    simp [h, h']
  · have h' : b < a := Nat.lt_of_not_le h
    simp [h, h']

theorem agreeCappedCount (origin : Origin) (cap : Nat) :
    cappedCount origin cap = specCappedCount origin cap := by
  unfold cappedCount specCappedCount
  rw [agreeDemandCount, min_eq_if]

end JapanTaxLaw.CustomsJointDocumentDemand
