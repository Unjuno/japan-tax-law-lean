import JapanTaxLaw.IntlReconstructionBondExclusionCabinetOrderEnforcementDate

/-!
# IntlReconstructionBondExclusionCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340CO0000000084 / revision 340CO0000000084_20171001_429CO0000000106.
平成27年=2015、施行日 2015-04-01。
-/

namespace JapanTaxLaw.IntlReconstructionBondExclusionCabinetOrderEnforcementDate

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 4, 1) := by decide
example : inForce (2015, 3, 31) = false := by decide
example : inForce (2015, 4, 1) = true := by decide

end JapanTaxLaw.IntlReconstructionBondExclusionCabinetOrderEnforcementDate
