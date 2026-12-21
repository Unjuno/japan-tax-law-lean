import JapanTaxLaw.TaxTreatyImplementationSpecialAct1998EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct1998EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成10年=1998、施行日 1998-12-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct1998EnforcementDate

example : heiseiToSeireki 10 = 1998 := by decide
example : enforcementDate = (1998, 12, 1) := by decide
example : inForce (1998, 11, 30) = false := by decide
example : inForce (1998, 12, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct1998EnforcementDate
