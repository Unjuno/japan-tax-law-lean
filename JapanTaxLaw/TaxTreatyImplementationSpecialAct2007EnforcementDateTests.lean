import JapanTaxLaw.TaxTreatyImplementationSpecialAct2007EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2007EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成19年=2007、施行日 2007-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2007EnforcementDate

example : heiseiToSeireki 19 = 2007 := by decide
example : enforcementDate = (2007, 4, 1) := by decide
example : inForce (2007, 3, 31) = false := by decide
example : inForce (2007, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2007EnforcementDate
