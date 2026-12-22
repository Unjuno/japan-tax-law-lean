import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa61EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa61EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
昭和61年=1986、施行日 1986-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa61EnforcementDate

example : showaToSeireki 61 = 1986 := by decide
example : enforcementDate = (1986, 4, 1) := by decide
example : inForce (1986, 3, 31) = false := by decide
example : inForce (1986, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa61EnforcementDate
