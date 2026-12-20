import JapanTaxLaw.TaxTreatyImplementationSpecialAct1995EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct1995EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成7年=1995、施行日 1995-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct1995EnforcementDate

example : heiseiToSeireki 7 = 1995 := by decide
example : enforcementDate = (1995, 4, 1) := by decide
example : inForce (1995, 3, 31) = false := by decide
example : inForce (1995, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct1995EnforcementDate
