import JapanTaxLaw.LandValueTaxRuleEnforcementDate

/-!
# LandValueTaxRuleEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 403M50000040031 / revision 403M50000040031_20260401_508M60000040010.
平成4年=1992、施行日 1992-01-01。
-/

namespace JapanTaxLaw.LandValueTaxRuleEnforcementDate

example : heiseiToSeireki 4 = 1992 := by decide
example : enforcementDate = (1992, 1, 1) := by decide
example : inForce (1991, 12, 31) = false := by decide
example : inForce (1992, 1, 1) = true := by decide

end JapanTaxLaw.LandValueTaxRuleEnforcementDate
