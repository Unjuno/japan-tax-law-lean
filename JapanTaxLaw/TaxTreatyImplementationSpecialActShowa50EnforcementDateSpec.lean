import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa50EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa50EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa50EnforcementDate

def specDate : Nat × Nat × Nat := (1975, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1975) || (d.1 == 1975 && decide (d.2.1 > 4)) ||
  (d.1 == 1975 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1975, 4, 1) = true := by decide
example : specInForce (1975, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialActShowa50EnforcementDate : Bool :=
  [(1990,1,1),(1975,3,31),(1975,4,1),(1975,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialActShowa50EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa50EnforcementDate
