import JapanTaxLaw.TradeInsuranceCorporationTaxSpecialRuleEnforcementDate

/-!
# TradeInsuranceCorporationTaxSpecialRuleEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 429M60000040031 / revision 429M60000040031_20260731_508M60000040053.
令和4年=2022、施行日 2022-04-01。
-/

namespace JapanTaxLaw.TradeInsuranceCorporationTaxSpecialRuleEnforcementDate

example : reiwaToSeireki 4 = 2022 := by decide
example : enforcementDate = (2022, 4, 1) := by decide
example : inForce (2022, 3, 31) = false := by decide
example : inForce (2022, 4, 1) = true := by decide

end JapanTaxLaw.TradeInsuranceCorporationTaxSpecialRuleEnforcementDate
