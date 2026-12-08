import JapanTaxLaw.TaxSpecialMeasuresTransparencyActEnforcementDate

/-!
# TaxSpecialMeasuresTransparencyActEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 422AC0000000008, revision 422AC0000000008_20260401_507AC0000000013.
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyActEnforcementDate

def specDate : Nat × Nat × Nat := (2019, 1, 7)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2019) || (d.1 == 2019 && decide (d.2.1 > 1)) ||
  (d.1 == 2019 && d.2.1 == 1 && decide (d.2.2 >= 7))

example : specInForce (2019, 1, 7) = true := by decide
example : specInForce (2019, 1, 6) = false := by decide

def agreeTaxSpecialMeasuresTransparencyActEnforcementDate : Bool :=
  [(1990,1,1),(2019,1,6),(2019,1,7),(2019,1,8),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxSpecialMeasuresTransparencyActEnforcementDate = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyActEnforcementDate
