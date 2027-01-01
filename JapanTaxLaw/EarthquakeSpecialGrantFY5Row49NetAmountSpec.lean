import JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount

namespace JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount

def specResidualGrantAmount (calculatedAggregate includedPriorAmount : Nat) : Nat :=
  if includedPriorAmount ≤ calculatedAggregate then
    calculatedAggregate - includedPriorAmount else 0

theorem agreesWithSpec (calculatedAggregate includedPriorAmount : Nat) :
    residualGrantAmount calculatedAggregate includedPriorAmount =
      specResidualGrantAmount calculatedAggregate includedPriorAmount := by
  unfold residualGrantAmount specResidualGrantAmount
  by_cases h : includedPriorAmount ≤ calculatedAggregate
  · simp [h]
  · have h' : calculatedAggregate ≤ includedPriorAmount := Nat.le_of_not_ge h
    simp [h, Nat.sub_eq_zero_of_le h']

end JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmount
