import JapanTaxLaw.TaxSpecialMeasuresTransparencyOrderEnforcementDate

/-!
# TaxSpecialMeasuresTransparencyOrderEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 422CO0000000067, revision 422CO0000000067_20260731_508CO0000000101.
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrderEnforcementDate

def specDate : Nat × Nat × Nat := (2010, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2010) || (d.1 == 2010 && decide (d.2.1 > 4)) ||
  (d.1 == 2010 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2010, 4, 1) = true := by decide
example : specInForce (2010, 3, 31) = false := by decide

def agreeTaxSpecialMeasuresTransparencyOrderEnforcementDate : Bool :=
  [(1990,1,1),(2010,3,31),(2010,4,1),(2010,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxSpecialMeasuresTransparencyOrderEnforcementDate = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrderEnforcementDate
