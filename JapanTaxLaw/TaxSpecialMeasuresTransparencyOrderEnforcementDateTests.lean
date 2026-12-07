import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrderEnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 422CO0000000067 / revision 422CO0000000067_20260731_508CO0000000101.
平成22年=2010、施行日 2010-04-01。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrderEnforcementDate

example : heiseiToSeireki 22 = 2010 := by decide
example : enforcementDate = (2010, 4, 1) := by decide
example : inForce (2010, 3, 31) = false := by decide
example : inForce (2010, 4, 1) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrderEnforcementDate
