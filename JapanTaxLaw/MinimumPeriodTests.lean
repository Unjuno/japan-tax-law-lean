import JapanTaxLaw.MinimumPeriodSpec

/-! Regression tests — minimum, identity and idempotence. -/

namespace JapanTaxLaw.MinimumPeriod

example : effectiveMonths 0 = 1 := by decide
example : effectiveMonths 7 = 7 := by decide
example : effectiveMonths 0 = specEffectiveMonths 0 := effectiveMonths_agrees 0
example : effectiveMonths (effectiveMonths 0) = effectiveMonths 0 :=
  effectiveMonths_idempotent 0

end JapanTaxLaw.MinimumPeriod
