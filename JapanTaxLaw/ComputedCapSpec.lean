import JapanTaxLaw.ComputedCap

/-! Independent spec: a comparison form, plus the upper-bound and monotonicity
    laws for the computed limit. -/

namespace JapanTaxLaw.ComputedCap

def specComputedCap (amount factor base : Nat) : Nat :=
  if factor * base ≤ amount then factor * base else amount

theorem computedCap_agrees (amount factor base : Nat) :
    computedCap amount factor base = specComputedCap amount factor base := by
  unfold computedCap specComputedCap
  by_cases h : factor * base ≤ amount
  · have hm : min amount (factor * base) = factor * base := Nat.min_eq_right h
    simp [h, hm]
  · have hm : min amount (factor * base) = amount := Nat.min_eq_left (by omega)
    simp [h, hm]

theorem computedCap_le_limit (amount factor base : Nat) :
    computedCap amount factor base ≤ factor * base := by
  unfold computedCap
  exact Nat.min_le_right amount (factor * base)

theorem computedCap_le_amount (amount factor base : Nat) :
    computedCap amount factor base ≤ amount := by
  unfold computedCap
  exact Nat.min_le_left amount (factor * base)

theorem computedCap_mono_amount (a b factor base : Nat) (h : a ≤ b) :
    computedCap a factor base ≤ computedCap b factor base := by
  unfold computedCap
  apply Nat.le_min.mpr
  constructor
  · exact Nat.le_trans (Nat.min_le_left a (factor * base)) h
  · exact Nat.min_le_right a (factor * base)

end JapanTaxLaw.ComputedCap
