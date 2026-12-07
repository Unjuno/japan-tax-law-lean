import JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate

/-!
# IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 420CO0000000164, revision 420CO0000000164_20090401_421CO0000000107.
-/

namespace JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2009, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2009) || (d.1 == 2009 && decide (d.2.1 > 4)) ||
  (d.1 == 2009 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2009, 4, 1) = true := by decide
example : specInForce (2009, 3, 31) = false := by decide

def agreeIncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2009,3,31),(2009,4,1),(2009,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeIncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate
