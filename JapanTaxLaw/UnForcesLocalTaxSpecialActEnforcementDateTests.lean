import JapanTaxLaw.UnForcesLocalTaxSpecialActEnforcementDate

/-!
# UnForcesLocalTaxSpecialActEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 329AC0000000188 / revision 329AC0000000188_20260401_508AC0000000002.
平成31年=2019、施行日 2019-04-01。
-/

namespace JapanTaxLaw.UnForcesLocalTaxSpecialActEnforcementDate

example : heiseiToSeireki 31 = 2019 := by decide
example : enforcementDate = (2019, 4, 1) := by decide
example : inForce (2019, 3, 31) = false := by decide
example : inForce (2019, 4, 1) = true := by decide

end JapanTaxLaw.UnForcesLocalTaxSpecialActEnforcementDate
