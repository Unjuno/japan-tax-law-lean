import JapanTaxLaw.UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate

/-!
# UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 329CO0000000128 / revision 329CO0000000128_20190107_430CO0000000161.
平成21年=2009、施行日 2009-04-01。
-/

namespace JapanTaxLaw.UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate

example : heiseiToSeireki 21 = 2009 := by decide
example : enforcementDate = (2009, 4, 1) := by decide
example : inForce (2009, 3, 31) = false := by decide
example : inForce (2009, 4, 1) = true := by decide

end JapanTaxLaw.UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate
