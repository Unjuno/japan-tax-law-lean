import JapanTaxLaw.TaxTreatyImplementationSpecialAct2022JanEnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2022JanEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
令和4年=2022、施行日 2022-01-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2022JanEnforcementDate

example : reiwaToSeireki 4 = 2022 := by decide
example : enforcementDate = (2022, 1, 1) := by decide
example : inForce (2021, 12, 31) = false := by decide
example : inForce (2022, 1, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2022JanEnforcementDate
