import JapanTaxLaw.UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate

/-!
# UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 329CO0000000128, revision 329CO0000000128_20190107_430CO0000000161.
-/

namespace JapanTaxLaw.UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2009, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2009) || (d.1 == 2009 && decide (d.2.1 > 4)) ||
  (d.1 == 2009 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2009, 4, 1) = true := by decide
example : specInForce (2009, 3, 31) = false := by decide

def agreeUnForcesIncomeTaxSpecialCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2009,3,31),(2009,4,1),(2009,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeUnForcesIncomeTaxSpecialCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.UnForcesIncomeTaxSpecialCabinetOrderEnforcementDate
