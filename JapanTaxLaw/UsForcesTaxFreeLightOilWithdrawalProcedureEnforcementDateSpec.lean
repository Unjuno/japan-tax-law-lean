import JapanTaxLaw.UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate

/-!
# UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 331M50000002047, revision 331M50000002047_20090401_421M60000008036.
-/

namespace JapanTaxLaw.UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate

def specDate : Nat × Nat × Nat := (2009, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2009) || (d.1 == 2009 && decide (d.2.1 > 4)) ||
  (d.1 == 2009 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2009, 4, 1) = true := by decide
example : specInForce (2009, 3, 31) = false := by decide

def agreeUsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate : Bool :=
  [(1990,1,1),(2009,3,31),(2009,4,1),(2009,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeUsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate = true := by decide

end JapanTaxLaw.UsForcesTaxFreeLightOilWithdrawalProcedureEnforcementDate
