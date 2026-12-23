import JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate

/-!
# AtaConventionCustomsSpecialActEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 348AC0000000070, revision 348AC0000000070_20060301_417AC0000000022.
-/

namespace JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate

def specDate : Nat × Nat × Nat := (2005, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2005) || (d.1 == 2005 && decide (d.2.1 > 4)) ||
  (d.1 == 2005 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2005, 4, 1) = true := by decide
example : specInForce (2005, 3, 31) = false := by decide

def agreeAtaConventionCustomsSpecialActEnforcementDate : Bool :=
  [(1990,1,1),(2005,3,31),(2005,4,1),(2005,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeAtaConventionCustomsSpecialActEnforcementDate = true := by decide

end JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate
