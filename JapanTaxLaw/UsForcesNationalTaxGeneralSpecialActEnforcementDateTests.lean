import JapanTaxLaw.UsForcesNationalTaxGeneralSpecialActEnforcementDate

/-!
# UsForcesNationalTaxGeneralSpecialActEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 327AC0000000113 / revision 327AC0000000113_20260401_508AC0000000012.
平成13年=2001、施行日 2001-04-01。
-/

namespace JapanTaxLaw.UsForcesNationalTaxGeneralSpecialActEnforcementDate

example : heiseiToSeireki 13 = 2001 := by decide
example : enforcementDate = (2001, 4, 1) := by decide
example : inForce (2001, 3, 31) = false := by decide
example : inForce (2001, 4, 1) = true := by decide

end JapanTaxLaw.UsForcesNationalTaxGeneralSpecialActEnforcementDate
