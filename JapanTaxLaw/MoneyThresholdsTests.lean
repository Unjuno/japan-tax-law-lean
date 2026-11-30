import JapanTaxLaw.MoneyThresholdsSpec

/-! Regression tests — threshold boundary equivalence. -/

namespace JapanTaxLaw.MoneyThresholds

example : atLeast 700_000 700_000 = specAtLeast 700_000 700_000 :=
  atLeast_agrees 700_000 700_000
example : atLeast 699_999 700_000 = specAtLeast 699_999 700_000 :=
  atLeast_agrees 699_999 700_000
example : exceeds 500_000 500_000 = specExceeds 500_000 500_000 :=
  exceeds_agrees 500_000 500_000
example : exceeds 500_001 500_000 = specExceeds 500_001 500_000 :=
  exceeds_agrees 500_001 500_000

example : atMost 500 500 = true := atMost_boundary 500
example : below 500 500 = false := below_boundary 500
example : below 499 500 = true := by decide
example : atMost 499 500 = true := by decide
example : atMost 501 500 = false := by decide

end JapanTaxLaw.MoneyThresholds
