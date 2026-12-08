import JapanTaxLaw.UsForcesNationalTaxGeneralSpecialActEnforcementDate

/-!
# UsForcesNationalTaxGeneralSpecialActEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 327AC0000000113, revision 327AC0000000113_20260401_508AC0000000012.
-/

namespace JapanTaxLaw.UsForcesNationalTaxGeneralSpecialActEnforcementDate

def specDate : Nat × Nat × Nat := (2001, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2001) || (d.1 == 2001 && decide (d.2.1 > 4)) ||
  (d.1 == 2001 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2001, 4, 1) = true := by decide
example : specInForce (2001, 3, 31) = false := by decide

def agreeUsForcesNationalTaxGeneralSpecialActEnforcementDate : Bool :=
  [(1990,1,1),(2001,3,31),(2001,4,1),(2001,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeUsForcesNationalTaxGeneralSpecialActEnforcementDate = true := by decide

end JapanTaxLaw.UsForcesNationalTaxGeneralSpecialActEnforcementDate
