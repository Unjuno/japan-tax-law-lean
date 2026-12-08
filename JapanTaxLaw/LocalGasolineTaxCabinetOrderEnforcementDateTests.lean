import JapanTaxLaw.LocalGasolineTaxCabinetOrderEnforcementDate

/-!
# LocalGasolineTaxCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 330CO0000000151 / revision 330CO0000000151_20241001_506CO0000000148.
平成21年=2009、施行日 2009-04-01。
-/

namespace JapanTaxLaw.LocalGasolineTaxCabinetOrderEnforcementDate

example : heiseiToSeireki 21 = 2009 := by decide
example : enforcementDate = (2009, 4, 1) := by decide
example : inForce (2009, 3, 31) = false := by decide
example : inForce (2009, 4, 1) = true := by decide

end JapanTaxLaw.LocalGasolineTaxCabinetOrderEnforcementDate
