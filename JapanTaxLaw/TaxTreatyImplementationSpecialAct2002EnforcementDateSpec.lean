import JapanTaxLaw.TaxTreatyImplementationSpecialAct2002EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2002EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2002EnforcementDate

def specDate : Nat × Nat × Nat := (2002, 8, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2002) || (d.1 == 2002 && decide (d.2.1 > 8)) ||
  (d.1 == 2002 && d.2.1 == 8 && decide (d.2.2 >= 1))

example : specInForce (2002, 8, 1) = true := by decide
example : specInForce (2002, 7, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2002EnforcementDate : Bool :=
  [(1990,1,1),(2002,7,31),(2002,8,1),(2002,8,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2002EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2002EnforcementDate
