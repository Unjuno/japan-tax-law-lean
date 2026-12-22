import JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate

/-!
# TaxTreatyImplementationSpecialActShowa62EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate

def specDate : Nat × Nat × Nat := (1987, 10, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 1987) || (d.1 == 1987 && decide (d.2.1 > 10)) ||
  (d.1 == 1987 && d.2.1 == 10 && decide (d.2.2 >= 1))

example : specInForce (1987, 10, 1) = true := by decide
example : specInForce (1987, 9, 30) = false := by decide

def agreeTaxTreatyImplementationSpecialActShowa62EnforcementDate : Bool :=
  [(1990,1,1),(1987,9,30),(1987,10,1),(1987,10,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialActShowa62EnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate
