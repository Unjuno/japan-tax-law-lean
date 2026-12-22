import JapanTaxLaw.TaxTreatyImplementationSpecialAct2021EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2021EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2021EnforcementDate

def specDate : Nat × Nat × Nat := (2021, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2021) || (d.1 == 2021 && decide (d.2.1 > 4)) ||
  (d.1 == 2021 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2021, 4, 1) = true := by decide
example : specInForce (2021, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2021EnforcementDate : Bool :=
  [(1990,1,1),(2021,3,31),(2021,4,1),(2021,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2021EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2021EnforcementDate
