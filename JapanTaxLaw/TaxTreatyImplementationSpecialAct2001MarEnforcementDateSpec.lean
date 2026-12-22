import JapanTaxLaw.TaxTreatyImplementationSpecialAct2001MarEnforcementDate

/-!
# TaxTreatyImplementationSpecialAct2001MarEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 344AC0000000046, revision 344AC0000000046_20260521_508AC0000000012.
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2001MarEnforcementDate

def specDate : Nat × Nat × Nat := (2001, 3, 31)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2001) || (d.1 == 2001 && decide (d.2.1 > 3)) ||
  (d.1 == 2001 && d.2.1 == 3 && decide (d.2.2 >= 31))

example : specInForce (2001, 3, 31) = true := by decide
example : specInForce (2001, 3, 30) = false := by decide

def agreeTaxTreatyImplementationSpecialAct2001MarEnforcementDate : Bool :=
  [(1990,1,1),(2001,3,30),(2001,3,31),(2001,4,1),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeTaxTreatyImplementationSpecialAct2001MarEnforcementDate = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2001MarEnforcementDate
