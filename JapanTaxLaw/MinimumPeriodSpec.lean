import JapanTaxLaw.MinimumPeriod

/-! Independent spec: a zero-case conditional, plus positivity and idempotence
    of the minimum-one-month adjustment. -/

namespace JapanTaxLaw.MinimumPeriod

def specEffectiveMonths (n : Nat) : Nat := if n = 0 then 1 else n

theorem effectiveMonths_agrees (n : Nat) :
    effectiveMonths n = specEffectiveMonths n := by
  unfold effectiveMonths specEffectiveMonths
  cases n <;> simp

theorem effectiveMonths_positive (n : Nat) : 0 < effectiveMonths n := by
  unfold effectiveMonths
  have h : 1 ≤ max 1 n := Nat.le_max_left 1 n
  omega

theorem effectiveMonths_idempotent (n : Nat) :
    effectiveMonths (effectiveMonths n) = effectiveMonths n := by
  unfold effectiveMonths
  cases n <;> simp

end JapanTaxLaw.MinimumPeriod
