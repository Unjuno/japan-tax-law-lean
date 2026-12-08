import JapanTaxLaw.CorporateSpecialTaxRuleEnforcementDate

/-!
# CorporateSpecialTaxRuleEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 404M50000040015, revision 404M50000040015_20030106_414M60000040072.
-/

namespace JapanTaxLaw.CorporateSpecialTaxRuleEnforcementDate

def specDate : Nat × Nat × Nat := (2003, 1, 6)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2003) || (d.1 == 2003 && decide (d.2.1 > 1)) ||
  (d.1 == 2003 && d.2.1 == 1 && decide (d.2.2 >= 6))

example : specInForce (2003, 1, 6) = true := by decide
example : specInForce (2003, 1, 5) = false := by decide

def agreeCorporateSpecialTaxRuleEnforcementDate : Bool :=
  [(1990,1,1),(2003,1,5),(2003,1,6),(2003,1,7),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeCorporateSpecialTaxRuleEnforcementDate = true := by decide

end JapanTaxLaw.CorporateSpecialTaxRuleEnforcementDate
