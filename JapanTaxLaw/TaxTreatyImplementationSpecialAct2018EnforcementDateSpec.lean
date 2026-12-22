import JapanTaxLaw.TaxTreatyImplementationSpecialAct2018EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2018EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2018EnforcementDate

def specDate : Nat × Nat × Nat := (2018, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2018) || (d.1 == 2018 && decide (d.2.1 > 4)) ||
  (d.1 == 2018 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2018, 4, 1) = true := by decide
example : specInForce (2018, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2018EnforcementDate : Bool :=
  [(1990,1,1),(2018,3,31),(2018,4,1),(2018,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2018EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2018EnforcementDate
