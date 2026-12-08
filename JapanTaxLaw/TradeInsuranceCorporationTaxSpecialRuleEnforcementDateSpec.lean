import JapanTaxLaw.TradeInsuranceCorporationTaxSpecialRuleEnforcementDate

/-!
# TradeInsuranceCorporationTaxSpecialRuleEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 429M60000040031, revision 429M60000040031_20260731_508M60000040053.
-/

namespace JapanTaxLaw.TradeInsuranceCorporationTaxSpecialRuleEnforcementDate

def specDate : Nat × Nat × Nat := (2022, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2022) || (d.1 == 2022 && decide (d.2.1 > 4)) ||
  (d.1 == 2022 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2022, 4, 1) = true := by decide
example : specInForce (2022, 3, 31) = false := by decide

def agreeTradeInsuranceCorporationTaxSpecialRuleEnforcementDate : Bool :=
  [(1990,1,1),(2022,3,31),(2022,4,1),(2022,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTradeInsuranceCorporationTaxSpecialRuleEnforcementDate = true := by decide

end JapanTaxLaw.TradeInsuranceCorporationTaxSpecialRuleEnforcementDate
