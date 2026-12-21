import JapanTaxLaw.TaxTreatyImplementationSpecialAct2019JanEnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2019JanEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2019JanEnforcementDate

def specDate : Nat × Nat × Nat := (2019, 1, 7)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2019) || (d.1 == 2019 && decide (d.2.1 > 1)) ||
  (d.1 == 2019 && d.2.1 == 1 && decide (d.2.2 >= 7))

example : specInForce (2019, 1, 7) = true := by decide
example : specInForce (2019, 1, 6) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2019JanEnforcementDate : Bool :=
  [(1990,1,1),(2019,1,6),(2019,1,7),(2019,1,8),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2019JanEnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2019JanEnforcementDate
