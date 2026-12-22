import JapanTaxLaw.TaxTreatyImplementationSpecialAct2001MarEnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2001MarEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 344AC0000000046 / revision 344AC0000000046_20260521_508AC0000000012.
平成13年=2001、施行日 2001-03-31。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2001MarEnforcementDate

example : heiseiToSeireki 13 = 2001 := by decide
example : enforcementDate = (2001, 3, 31) := by decide
example : inForce (2001, 3, 30) = false := by decide
example : inForce (2001, 3, 31) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2001MarEnforcementDate
