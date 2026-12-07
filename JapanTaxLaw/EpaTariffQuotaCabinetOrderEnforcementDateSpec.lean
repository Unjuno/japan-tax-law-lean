import JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate

/-!
# EpaTariffQuotaCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 417CO0000000035, revision 417CO0000000035_20220401_504CO0000000135.
-/

namespace JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2006, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2006) || (d.1 == 2006 && decide (d.2.1 > 4)) ||
  (d.1 == 2006 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2006, 4, 1) = true := by decide
example : specInForce (2006, 3, 31) = false := by decide

def agreeEpaTariffQuotaCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2006,3,31),(2006,4,1),(2006,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeEpaTariffQuotaCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate
