import JapanTaxLaw.TaxTreatyImplementationSpecialAct1998EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct1998EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct1998EnforcementDate

def specDate : Nat × Nat × Nat := (1998, 12, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1998) || (d.1 == 1998 && decide (d.2.1 > 12)) ||
  (d.1 == 1998 && d.2.1 == 12 && decide (d.2.2 >= 1))

example : specInForce (1998, 12, 1) = true := by decide
example : specInForce (1998, 11, 30) = false := by decide

def agreeTaxTreatyImplementationSpecialAct1998EnforcementDate : Bool :=
  [(1990,1,1),(1998,11,30),(1998,12,1),(1998,12,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct1998EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct1998EnforcementDate
