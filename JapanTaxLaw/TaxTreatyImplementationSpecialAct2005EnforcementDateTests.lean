import JapanTaxLaw.TaxTreatyImplementationSpecialAct2005EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2005EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成17年=2005、施行日 2005-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2005EnforcementDate

example : heiseiToSeireki 17 = 2005 := by decide
example : enforcementDate = (2005, 4, 1) := by decide
example : inForce (2005, 3, 31) = false := by decide
example : inForce (2005, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2005EnforcementDate
