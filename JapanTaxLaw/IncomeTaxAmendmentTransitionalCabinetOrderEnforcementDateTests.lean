import JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate

/-!
# IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 420CO0000000164 / revision 420CO0000000164_20090401_421CO0000000107.
平成21年=2009、施行日 2009-04-01。
-/

namespace JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate

example : heiseiToSeireki 21 = 2009 := by decide
example : enforcementDate = (2009, 4, 1) := by decide
example : inForce (2009, 3, 31) = false := by decide
example : inForce (2009, 4, 1) = true := by decide

end JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate
