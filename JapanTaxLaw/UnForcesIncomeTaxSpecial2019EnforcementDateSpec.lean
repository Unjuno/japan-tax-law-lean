import JapanTaxLaw.UnForcesIncomeTaxSpecial2019EnforcementDate

/-!
# UnForcesIncomeTaxSpecial2019EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 329CO0000000128, revision 329CO0000000128_20190107_430CO0000000161.
-/

namespace JapanTaxLaw.UnForcesIncomeTaxSpecial2019EnforcementDate

def specDate : Nat × Nat × Nat := (2019, 1, 7)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2019) || (d.1 == 2019 && decide (d.2.1 > 1)) ||
  (d.1 == 2019 && d.2.1 == 1 && decide (d.2.2 >= 7))

example : specInForce (2019, 1, 7) = true := by decide
example : specInForce (2019, 1, 6) = false := by decide

def agreeUnForcesIncomeTaxSpecial2019EnforcementDate : Bool :=
  [(1990,1,1),(2019,3,31),(2019,4,1),(2019,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeUnForcesIncomeTaxSpecial2019EnforcementDate = true := by decide

end JapanTaxLaw.UnForcesIncomeTaxSpecial2019EnforcementDate
