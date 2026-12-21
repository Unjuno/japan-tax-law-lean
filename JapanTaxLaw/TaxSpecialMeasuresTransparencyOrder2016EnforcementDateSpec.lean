import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2016EnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrder2016EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 422CO0000000067, revision 422CO0000000067_20260731_508CO0000000101.
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2016EnforcementDate

def specDate : Nat × Nat × Nat := (2016, 1, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2016) || (d.1 == 2016 && decide (d.2.1 > 1)) ||
  (d.1 == 2016 && d.2.1 == 1 && decide (d.2.2 >= 1))

example : specInForce (2016, 1, 1) = true := by decide
example : specInForce (2015, 12, 31) = false := by decide

def agreeTaxSpecialMeasuresTransparencyOrder2016EnforcementDate : Bool :=
  [(1990,1,1),(2016,3,31),(2016,4,1),(2016,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxSpecialMeasuresTransparencyOrder2016EnforcementDate = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2016EnforcementDate
