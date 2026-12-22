import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa62EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
昭和62年=1987、施行日 1987-10-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate

example : showaToSeireki 62 = 1987 := by decide
example : enforcementDate = (1987, 10, 1) := by decide
example : inForce (1987, 9, 30) = false := by decide
example : inForce (1987, 10, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate
