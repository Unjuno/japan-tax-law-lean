import JapanTaxLaw.TaxTreatyImplementationSpecialAct2014EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2014EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成26年=2014、施行日 2014-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2014EnforcementDate

example : heiseiToSeireki 26 = 2014 := by decide
example : enforcementDate = (2014, 4, 1) := by decide
example : inForce (2014, 3, 31) = false := by decide
example : inForce (2014, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2014EnforcementDate
