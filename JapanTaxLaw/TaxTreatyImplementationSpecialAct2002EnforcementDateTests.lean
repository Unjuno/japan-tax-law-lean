import JapanTaxLaw.TaxTreatyImplementationSpecialAct2002EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2002EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成14年=2002、施行日 2002-08-01。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2002EnforcementDate

example : heiseiToSeireki 14 = 2002 := by decide
example : enforcementDate = (2002, 8, 1) := by decide
example : inForce (2002, 7, 31) = false := by decide
example : inForce (2002, 8, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2002EnforcementDate
