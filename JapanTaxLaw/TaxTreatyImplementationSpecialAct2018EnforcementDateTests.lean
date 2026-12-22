import JapanTaxLaw.TaxTreatyImplementationSpecialAct2018EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2018EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成30年=2018、施行日 2018-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2018EnforcementDate

example : heiseiToSeireki 30 = 2018 := by decide
example : enforcementDate = (2018, 4, 1) := by decide
example : inForce (2018, 3, 31) = false := by decide
example : inForce (2018, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2018EnforcementDate
