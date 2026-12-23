import JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate

/-!
# AtaConventionCustomsSpecialActEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 348AC0000000070 / revision 348AC0000000070_20060301_417AC0000000022.
平成17年=2005、施行日 2005-04-01。
-/

namespace JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate

example : heiseiToSeireki 17 = 2005 := by decide
example : enforcementDate = (2005, 4, 1) := by decide
example : inForce (2005, 3, 31) = false := by decide
example : inForce (2005, 4, 1) = true := by decide

end JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate
