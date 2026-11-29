import JapanTaxLaw.DecimalPlaceRoundingSpec

/-! Regression tests — remainder-based independent specs and boundary cases. -/

namespace JapanTaxLaw.DecimalPlaceRounding

example : roundDown 1234 1000 = specRoundDown 1234 1000 := roundDown_agrees 1234 1000
example : roundHalfUp 1500 1000 = specRoundHalfUp 1500 1000 := halfUp_agrees 1500 1000
example : roundDown 1234 1000 ≤ 1234 := roundDown_le 1234 1000
example : roundDown (roundDown 1234 1000) 1000 = roundDown 1234 1000 :=
  roundDown_idempotent 1234 1000 (by decide)
example : roundUp 1201 1000 = specRoundUp 1201 1000 := roundUp_agrees 1201 1000 (by decide)
example : roundUp 2000 1000 = specRoundUp 2000 1000 := roundUp_agrees 2000 1000 (by decide)

end JapanTaxLaw.DecimalPlaceRounding
