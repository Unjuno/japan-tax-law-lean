import JapanTaxLaw.ZeroFloorSpec

/-! Regression tests — floor at zero, independent conditional spec, idempotence. -/

namespace JapanTaxLaw.ZeroFloor

example : clampZero (-5) = specClampZero (-5) := clampZero_agrees (-5)
example : clampZero 7 = specClampZero 7 := clampZero_agrees 7
example : 0 ≤ clampZero (-5) := clampZero_nonneg (-5)
example : clampZero (clampZero (-5)) = clampZero (-5) := clampZero_idempotent (-5)

end JapanTaxLaw.ZeroFloor
