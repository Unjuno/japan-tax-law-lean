import JapanTaxLaw.TaxTreatyImplementationSpecialAct2021EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2021EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
令和3年=2021、施行日 2021-04-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2021EnforcementDate

example : reiwaToSeireki 3 = 2021 := by decide
example : enforcementDate = (2021, 4, 1) := by decide
example : inForce (2021, 3, 31) = false := by decide
example : inForce (2021, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2021EnforcementDate
