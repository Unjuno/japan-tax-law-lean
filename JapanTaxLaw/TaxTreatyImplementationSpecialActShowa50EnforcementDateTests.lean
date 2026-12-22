import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa50EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa50EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
昭和50年=1975、施行日 1975-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa50EnforcementDate

example : showaToSeireki 50 = 1975 := by decide
example : enforcementDate = (1975, 4, 1) := by decide
example : inForce (1975, 3, 31) = false := by decide
example : inForce (1975, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa50EnforcementDate
