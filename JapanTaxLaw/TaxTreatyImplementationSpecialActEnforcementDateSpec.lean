import JapanTaxLaw.TaxTreatyImplementationSpecialActEnforcementDate

/-!
# TaxTreatyImplementationSpecialActEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActEnforcementDate

def specDate : Nat × Nat × Nat := (1992, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1992) || (d.1 == 1992 && decide (d.2.1 > 4)) ||
  (d.1 == 1992 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1992, 4, 1) = true := by decide
example : specInForce (1992, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialActEnforcementDate : Bool :=
  [(1990,1,1),(1992,3,31),(1992,4,1),(1992,4,2),(2020,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialActEnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActEnforcementDate
