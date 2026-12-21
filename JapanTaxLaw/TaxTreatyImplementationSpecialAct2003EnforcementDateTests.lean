import JapanTaxLaw.TaxTreatyImplementationSpecialAct2003EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2003EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成15年=2003、施行日 2003-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2003EnforcementDate

example : heiseiToSeireki 15 = 2003 := by decide
example : enforcementDate = (2003, 4, 1) := by decide
example : inForce (2003, 3, 31) = false := by decide
example : inForce (2003, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2003EnforcementDate
