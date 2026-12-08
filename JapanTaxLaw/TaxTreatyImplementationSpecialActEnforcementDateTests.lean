import JapanTaxLaw.TaxTreatyImplementationSpecialActEnforcementDate

/-!
# TaxTreatyImplementationSpecialActEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成4年=1992、施行日 1992-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActEnforcementDate

example : heiseiToSeireki 4 = 1992 := by decide
example : enforcementDate = (1992, 4, 1) := by decide
example : inForce (1992, 3, 31) = false := by decide
example : inForce (1992, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActEnforcementDate
