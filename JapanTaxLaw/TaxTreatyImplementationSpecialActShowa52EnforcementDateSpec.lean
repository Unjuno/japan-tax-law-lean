import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa52EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa52EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa52EnforcementDate

def specDate : Nat × Nat × Nat := (1977, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1977) || (d.1 == 1977 && decide (d.2.1 > 4)) ||
  (d.1 == 1977 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1977, 4, 1) = true := by decide
example : specInForce (1977, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialActShowa52EnforcementDate : Bool :=
  [(1990,1,1),(1977,3,31),(1977,4,1),(1977,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialActShowa52EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa52EnforcementDate
