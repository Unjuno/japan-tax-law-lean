import JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate

/-!
# PrivateCarTemporaryImportCustomsTreatyEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 339AC0000000101, revision 339AC0000000101_20010106_411AC0000000160.
-/

namespace JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate

def specDate : Nat × Nat × Nat := (1991, 10, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1991) || (d.1 == 1991 && decide (d.2.1 > 10)) ||
  (d.1 == 1991 && d.2.1 == 10 && decide (d.2.2 >= 1))

example : specInForce (1991, 10, 1) = true := by decide
example : specInForce (1991, 9, 31) = false := by decide

def agreePrivateCarTemporaryImportCustomsTreatyEnforcementDate : Bool :=
  [(1990,1,1),(1991,9,31),(1991,10,1),(1991,10,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreePrivateCarTemporaryImportCustomsTreatyEnforcementDate = true := by decide

end JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate
