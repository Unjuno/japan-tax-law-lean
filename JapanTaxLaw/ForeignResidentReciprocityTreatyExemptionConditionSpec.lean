import JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition

/-! Independent proposition specification for the three listed alternatives. -/

namespace JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition

def specRecordsListedAlternative (facts : TreatyExemptionConditionFacts) : Prop :=
  facts.noDomesticEstablishment = true ∨
    facts.notAttributableToEstablishment = true ∨
    facts.amountWithinTreatyLimit = true

theorem agreesWithIndependentSpec (facts : TreatyExemptionConditionFacts) :
    recordsListedAlternative facts = true ↔ specRecordsListedAlternative facts := by
  cases facts with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp [recordsListedAlternative, specRecordsListedAlternative]

end JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition
