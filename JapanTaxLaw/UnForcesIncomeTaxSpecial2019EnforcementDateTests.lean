import JapanTaxLaw.UnForcesIncomeTaxSpecial2019EnforcementDate

/-!
# UnForcesIncomeTaxSpecial2019EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 329CO0000000128 / revision 329CO0000000128_20190107_430CO0000000161.
平成31年=2019、施行日 2019-01-07。
-/

namespace JapanTaxLaw.UnForcesIncomeTaxSpecial2019EnforcementDate

example : heiseiToSeireki 31 = 2019 := by decide
example : enforcementDate = (2019, 1, 7) := by decide
example : inForce (2019, 1, 6) = false := by decide
example : inForce (2019, 1, 7) = true := by decide

end JapanTaxLaw.UnForcesIncomeTaxSpecial2019EnforcementDate
