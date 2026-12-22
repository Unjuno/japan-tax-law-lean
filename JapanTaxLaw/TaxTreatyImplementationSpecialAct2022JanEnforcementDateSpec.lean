import JapanTaxLaw.TaxTreatyImplementationSpecialAct2022JanEnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2022JanEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2022JanEnforcementDate

def specDate : Nat × Nat × Nat := (2022, 1, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2022) || (d.1 == 2022 && decide (d.2.1 > 1)) ||
  (d.1 == 2022 && d.2.1 == 1 && decide (d.2.2 >= 1))

example : specInForce (2022, 1, 1) = true := by decide
example : specInForce (2021, 12, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2022JanEnforcementDate : Bool :=
  [(1990,1,1),(2021,12,31),(2022,1,1),(2022,1,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2022JanEnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2022JanEnforcementDate
