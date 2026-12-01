import JapanTaxLaw.UnevenTaxRateClamp

/-! Independent spec checks the upper clamp before the lower clamp, the reverse
of the implementation's order. The universal bridge uses only case splits and
elementary linear facts; `#print axioms` reports no axioms. -/
namespace JapanTaxLaw.UnevenTaxRateClamp

def specClampedRate (r k : Nat) : Nat :=
  if 10 * k < r then 10 * k else if r < k then k else r

theorem agreeClampedRate (r k : Nat) :
    clampedRate r k = specClampedRate r k := by
  unfold clampedRate specClampedRate
  by_cases h1 : r < k
  · have h2 : ¬ 10 * k < r := by omega
    simp [h1, h2]
  · by_cases h2 : 10 * k < r
    · simp [h1, h2]
    · simp [h1, h2]

end JapanTaxLaw.UnevenTaxRateClamp
