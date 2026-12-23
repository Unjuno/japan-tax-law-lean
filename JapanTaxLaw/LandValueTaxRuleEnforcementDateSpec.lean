import JapanTaxLaw.LandValueTaxRuleEnforcementDate

/-!
# LandValueTaxRuleEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 403M50000040031, revision 403M50000040031_20260401_508M60000040010.
-/

namespace JapanTaxLaw.LandValueTaxRuleEnforcementDate

def specDate : Nat × Nat × Nat := (1992, 1, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1992) || (d.1 == 1992 && decide (d.2.1 > 1)) ||
  (d.1 == 1992 && d.2.1 == 1 && decide (d.2.2 >= 1))

example : specInForce (1992, 1, 1) = true := by decide
example : specInForce (1991, 12, 31) = false := by decide

def agreeLandValueTaxRuleEnforcementDate : Bool :=
  [(1990,1,1),(1991,12,31),(1992,1,1),(1992,1,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeLandValueTaxRuleEnforcementDate = true := by decide

end JapanTaxLaw.LandValueTaxRuleEnforcementDate
