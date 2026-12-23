import JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate

/-!
# EprocCustomsProcedureCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 420CO0000000210, revision 420CO0000000210_20081001_000000000000000.
-/

namespace JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2008, 10, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2008) || (d.1 == 2008 && decide (d.2.1 > 10)) ||
  (d.1 == 2008 && d.2.1 == 10 && decide (d.2.2 >= 1))

example : specInForce (2008, 10, 1) = true := by decide
example : specInForce (2008, 9, 30) = false := by decide

def agreeEprocCustomsProcedureCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2008,9,30),(2008,10,1),(2008,10,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeEprocCustomsProcedureCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate
