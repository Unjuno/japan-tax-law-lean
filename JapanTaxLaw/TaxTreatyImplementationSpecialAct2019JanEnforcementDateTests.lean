import JapanTaxLaw.TaxTreatyImplementationSpecialAct2019JanEnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2019JanEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成31年=2019、施行日 2019-01-07。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2019JanEnforcementDate

example : heiseiToSeireki 31 = 2019 := by decide
example : enforcementDate = (2019, 1, 7) := by decide
example : inForce (2019, 1, 6) = false := by decide
example : inForce (2019, 1, 7) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2019JanEnforcementDate
