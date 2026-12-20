import JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRuleEnforcementDate

/-!
# FukushimaRevivalLocalTaxExemptionRuleEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 425M60000008049 / revision 425M60000008049_20260401_508M60000008052.
令和3年=2021、施行日 2021-04-01。
-/

namespace JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRuleEnforcementDate

example : reiwaToSeireki 3 = 2021 := by decide
example : enforcementDate = (2021, 4, 1) := by decide
example : inForce (2021, 3, 31) = false := by decide
example : inForce (2021, 4, 1) = true := by decide

end JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRuleEnforcementDate
