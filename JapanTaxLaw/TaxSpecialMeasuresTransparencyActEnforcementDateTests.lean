import JapanTaxLaw.TaxSpecialMeasuresTransparencyActEnforcementDate

/-!
# TaxSpecialMeasuresTransparencyActEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 422AC0000000008 / revision 422AC0000000008_20260401_507AC0000000013.
平成31年=2019、施行日 2019-01-07。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyActEnforcementDate

example : heiseiToSeireki 31 = 2019 := by decide
example : enforcementDate = (2019, 1, 7) := by decide
example : inForce (2019, 1, 6) = false := by decide
example : inForce (2019, 1, 7) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyActEnforcementDate
