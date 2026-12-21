import JapanTaxLaw.TaxTreatyImplementationSpecialAct1999EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct1999EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成11年=1999、施行日 1999-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct1999EnforcementDate

example : heiseiToSeireki 11 = 1999 := by decide
example : enforcementDate = (1999, 4, 1) := by decide
example : inForce (1999, 3, 31) = false := by decide
example : inForce (1999, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct1999EnforcementDate
