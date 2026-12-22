import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa52EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa52EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
昭和52年=1977、施行日 1977-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa52EnforcementDate

example : showaToSeireki 52 = 1977 := by decide
example : enforcementDate = (1977, 4, 1) := by decide
example : inForce (1977, 3, 31) = false := by decide
example : inForce (1977, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa52EnforcementDate
