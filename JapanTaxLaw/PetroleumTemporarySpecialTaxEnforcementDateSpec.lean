import JapanTaxLaw.PetroleumTemporarySpecialTaxEnforcementDate

/-!
# PetroleumTemporarySpecialTaxEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 403CO0000000036, revision 403CO0000000036_20010106_412CO0000000307.
-/

namespace JapanTaxLaw.PetroleumTemporarySpecialTaxEnforcementDate

def specDate : Nat × Nat × Nat := (1991, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1991) || (d.1 == 1991 && decide (d.2.1 > 4)) ||
  (d.1 == 1991 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1991, 4, 1) = true := by decide
example : specInForce (1991, 3, 31) = false := by decide

def agreePetroleumTemporarySpecialTaxEnforcementDate : Bool :=
  [(1980,1,1),(1991,3,31),(1991,4,1),(1991,4,2),(1995,1,1)].all fun d => inForce d == specInForce d

example : agreePetroleumTemporarySpecialTaxEnforcementDate = true := by decide

end JapanTaxLaw.PetroleumTemporarySpecialTaxEnforcementDate
