import JapanTaxLaw.TaxTreatyImplementationSpecialAct2004EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2004EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成16年=2004、施行日 2004-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2004EnforcementDate

example : heiseiToSeireki 16 = 2004 := by decide
example : enforcementDate = (2004, 4, 1) := by decide
example : inForce (2004, 3, 31) = false := by decide
example : inForce (2004, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2004EnforcementDate
