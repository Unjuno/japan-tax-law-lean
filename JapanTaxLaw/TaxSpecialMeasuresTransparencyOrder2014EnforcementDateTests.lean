import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrder2014EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 422CO0000000067 / revision 422CO0000000067_20260731_508CO0000000101.
平成26年=2014、施行日 2014-04-01。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate

example : heiseiToSeireki 26 = 2014 := by decide
example : enforcementDate = (2014, 4, 1) := by decide
example : inForce (2014, 3, 31) = false := by decide
example : inForce (2014, 4, 1) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate
