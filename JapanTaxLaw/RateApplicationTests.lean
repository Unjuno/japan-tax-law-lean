import JapanTaxLaw.RateApplicationSpec

/-! Regression tests — rate identity, zero, quotient uniqueness. -/

namespace JapanTaxLaw.RateApplication

example : scaled 1000 100 100 = 1000 := scaled_identity 1000 100 (by decide)
example : scaled 1000 0 100 = 0 := scaled_zero 1000 100
example : scaled 1000 5 100 = 50 := by decide

end JapanTaxLaw.RateApplication
