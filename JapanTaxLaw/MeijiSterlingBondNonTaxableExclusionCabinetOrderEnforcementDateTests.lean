import JapanTaxLaw.MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate

/-!
# MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 338CO0000000275 / revision 338CO0000000275_20171001_429CO0000000106.
平成27年=2015、施行日 2015-04-01。
-/

namespace JapanTaxLaw.MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 4, 1) := by decide
example : inForce (2015, 3, 31) = false := by decide
example : inForce (2015, 4, 1) = true := by decide

end JapanTaxLaw.MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate
