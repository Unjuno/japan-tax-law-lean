import JapanTaxLaw.TaxTreatyImplementationSpecialAct2023EnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2023EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2023EnforcementDate

def specDate : Nat × Nat × Nat := (2023, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2023) || (d.1 == 2023 && decide (d.2.1 > 4)) ||
  (d.1 == 2023 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2023, 4, 1) = true := by decide
example : specInForce (2023, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2023EnforcementDate : Bool :=
  [(1990,1,1),(2023,3,31),(2023,4,1),(2023,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2023EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2023EnforcementDate
