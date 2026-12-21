import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2013EnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrder2013EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 422CO0000000067 / revision 422CO0000000067_20260731_508CO0000000101.
平成25年=2013、施行日 2013-04-01。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2013EnforcementDate

example : heiseiToSeireki 25 = 2013 := by decide
example : enforcementDate = (2013, 4, 1) := by decide
example : inForce (2013, 3, 31) = false := by decide
example : inForce (2013, 4, 1) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2013EnforcementDate
