import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa63EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa63EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
昭和63年=1988、施行日 1988-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa63EnforcementDate

example : showaToSeireki 63 = 1988 := by decide
example : enforcementDate = (1988, 4, 1) := by decide
example : inForce (1988, 3, 31) = false := by decide
example : inForce (1988, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa63EnforcementDate
