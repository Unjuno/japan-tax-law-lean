import JapanTaxLaw.TaxTreatyImplementationSpecialAct2012EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2012EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成24年=2012、施行日 2012-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2012EnforcementDate

example : heiseiToSeireki 24 = 2012 := by decide
example : enforcementDate = (2012, 4, 1) := by decide
example : inForce (2012, 3, 31) = false := by decide
example : inForce (2012, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2012EnforcementDate
