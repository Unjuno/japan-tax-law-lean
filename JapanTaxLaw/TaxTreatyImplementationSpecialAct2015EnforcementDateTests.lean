import JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2015EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成27年=2015、施行日 2015-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 4, 1) := by decide
example : inForce (2015, 3, 31) = false := by decide
example : inForce (2015, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate
