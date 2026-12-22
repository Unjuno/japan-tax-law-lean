import JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2015EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate

def specDate : Nat × Nat × Nat := (2015, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2015) || (d.1 == 2015 && decide (d.2.1 > 4)) ||
  (d.1 == 2015 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2015, 4, 1) = true := by decide
example : specInForce (2015, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2015EnforcementDate : Bool :=
  [(1990,1,1),(2015,3,31),(2015,4,1),(2015,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2015EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate
