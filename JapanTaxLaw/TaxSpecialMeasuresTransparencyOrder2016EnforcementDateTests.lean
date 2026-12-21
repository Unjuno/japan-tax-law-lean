import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2016EnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrder2016EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 422CO0000000067 / revision 422CO0000000067_20260731_508CO0000000101.
平成28年=2016、施行日 2016-01-01。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2016EnforcementDate

example : heiseiToSeireki 28 = 2016 := by decide
example : enforcementDate = (2016, 1, 1) := by decide
example : inForce (2015, 12, 31) = false := by decide
example : inForce (2016, 1, 1) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2016EnforcementDate
