import JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount

/-! Independent spec writes the statutory zero floor as an explicit branch. -/
namespace JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount

def specNetAmountYen (scheduleTotalYen previouslyIncludedYen : Nat) : Nat :=
  if scheduleTotalYen ≤ previouslyIncludedYen then 0
  else scheduleTotalYen - previouslyIncludedYen

theorem agreeNetAmountYen (scheduleTotalYen previouslyIncludedYen : Nat) :
    specNetAmountYen scheduleTotalYen previouslyIncludedYen =
      netAmountYen scheduleTotalYen previouslyIncludedYen := by
  unfold specNetAmountYen netAmountYen
  by_cases h : scheduleTotalYen ≤ previouslyIncludedYen
  · simp [h]
  · simp [h]

end JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount
