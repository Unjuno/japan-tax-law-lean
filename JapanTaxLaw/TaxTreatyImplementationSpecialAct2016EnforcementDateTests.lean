import JapanTaxLaw.TaxTreatyImplementationSpecialAct2016EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2016EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成28年=2016、施行日 2016-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2016EnforcementDate

example : heiseiToSeireki 28 = 2016 := by decide
example : enforcementDate = (2016, 4, 1) := by decide
example : inForce (2016, 3, 31) = false := by decide
example : inForce (2016, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2016EnforcementDate
