import JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate

/-!
# UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 329CO0000000103, revision 329CO0000000103_20250401_507CO0000000006.
-/

namespace JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2001, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2001) || (d.1 == 2001 && decide (d.2.1 > 4)) ||
  (d.1 == 2001 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2001, 4, 1) = true := by decide
example : specInForce (2001, 3, 31) = false := by decide

def agreeUsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2001,3,31),(2001,4,1),(2001,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeUsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate
