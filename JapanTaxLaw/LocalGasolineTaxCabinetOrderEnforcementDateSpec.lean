import JapanTaxLaw.LocalGasolineTaxCabinetOrderEnforcementDate

/-!
# LocalGasolineTaxCabinetOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 330CO0000000151, revision 330CO0000000151_20241001_506CO0000000148.
-/

namespace JapanTaxLaw.LocalGasolineTaxCabinetOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2009, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2009) || (d.1 == 2009 && decide (d.2.1 > 4)) ||
  (d.1 == 2009 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2009, 4, 1) = true := by decide
example : specInForce (2009, 3, 31) = false := by decide

def agreeLocalGasolineTaxCabinetOrderEnforcementDate : Bool :=
  [(1990,1,1),(2009,3,31),(2009,4,1),(2009,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeLocalGasolineTaxCabinetOrderEnforcementDate = true := by decide

end JapanTaxLaw.LocalGasolineTaxCabinetOrderEnforcementDate
