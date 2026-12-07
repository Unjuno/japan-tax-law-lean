import JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate

/-!
# PetroleumCoalTaxEnforcementOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 353CO0000000132, revision 353CO0000000132_20250401_507CO0000000006.
-/

namespace JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate

def specDate : Nat × Nat × Nat := (1997, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1997) || (d.1 == 1997 && decide (d.2.1 > 4)) ||
  (d.1 == 1997 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1997, 4, 1) = true := by decide
example : specInForce (1997, 3, 31) = false := by decide

def agreePetroleumCoalTaxEnforcementOrderEnforcementDate : Bool :=
  [(1990,1,1),(1997,3,31),(1997,4,1),(1997,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreePetroleumCoalTaxEnforcementOrderEnforcementDate = true := by decide

end JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate
