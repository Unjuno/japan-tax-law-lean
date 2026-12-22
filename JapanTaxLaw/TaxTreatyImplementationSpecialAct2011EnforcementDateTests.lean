import JapanTaxLaw.TaxTreatyImplementationSpecialAct2011EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2011EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成23年=2011、施行日 2011-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2011EnforcementDate

example : heiseiToSeireki 23 = 2011 := by decide
example : enforcementDate = (2011, 4, 1) := by decide
example : inForce (2011, 3, 31) = false := by decide
example : inForce (2011, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2011EnforcementDate
