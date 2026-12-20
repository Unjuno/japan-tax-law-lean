import JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRuleEnforcementDate

/-!
# FukushimaRevivalLocalTaxExemptionRuleEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 425M60000008049, revision 425M60000008049_20260401_508M60000008052.
-/

namespace JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRuleEnforcementDate

def specDate : Nat × Nat × Nat := (2021, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2021) || (d.1 == 2021 && decide (d.2.1 > 4)) ||
  (d.1 == 2021 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2021, 4, 1) = true := by decide
example : specInForce (2021, 3, 31) = false := by decide

def agreeFukushimaRevivalLocalTaxExemptionRuleEnforcementDate : Bool :=
  [(1990,1,1),(2021,3,31),(2021,4,1),(2021,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeFukushimaRevivalLocalTaxExemptionRuleEnforcementDate = true := by decide

end JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRuleEnforcementDate
