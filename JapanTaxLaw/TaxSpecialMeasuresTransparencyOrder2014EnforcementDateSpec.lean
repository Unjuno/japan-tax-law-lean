import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrder2014EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 422CO0000000067, revision 422CO0000000067_20260731_508CO0000000101.
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate

def specDate : Nat × Nat × Nat := (2014, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2014) || (d.1 == 2014 && decide (d.2.1 > 4)) ||
  (d.1 == 2014 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2014, 4, 1) = true := by decide
example : specInForce (2014, 3, 31) = false := by decide

def agreeTaxSpecialMeasuresTransparencyOrder2014EnforcementDate : Bool :=
  [(1990,1,1),(2014,3,31),(2014,4,1),(2014,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxSpecialMeasuresTransparencyOrder2014EnforcementDate = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate
