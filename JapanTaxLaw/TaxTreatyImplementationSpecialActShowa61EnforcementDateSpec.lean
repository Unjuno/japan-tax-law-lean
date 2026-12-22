import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa61EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa61EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa61EnforcementDate

def specDate : Nat × Nat × Nat := (1986, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1986) || (d.1 == 1986 && decide (d.2.1 > 4)) ||
  (d.1 == 1986 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (1986, 4, 1) = true := by decide
example : specInForce (1986, 3, 31) = false := by decide

def agreeTaxTreatyImplementationSpecialActShowa61EnforcementDate : Bool :=
  [(1990,1,1),(1986,3,31),(1986,4,1),(1986,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialActShowa61EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa61EnforcementDate
