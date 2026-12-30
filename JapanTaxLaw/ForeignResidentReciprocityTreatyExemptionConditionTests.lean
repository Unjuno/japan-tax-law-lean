import JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionConditionSpec

namespace JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition

example : recordsListedAlternative ⟨false, false, false⟩ = false := by decide
example : recordsListedAlternative ⟨true, false, false⟩ = true := by decide
example : recordsListedAlternative ⟨false, true, false⟩ = true := by decide
example : recordsListedAlternative ⟨false, false, true⟩ = true := by decide
example (facts : TreatyExemptionConditionFacts) :
    recordsListedAlternative facts = true ↔ specRecordsListedAlternative facts :=
  agreesWithIndependentSpec facts

end JapanTaxLaw.ForeignResidentReciprocityTreatyExemptionCondition
