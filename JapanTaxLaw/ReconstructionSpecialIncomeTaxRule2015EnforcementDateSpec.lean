import JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate

/-!
# ReconstructionSpecialIncomeTaxRule2015EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 424M60000040006, revision 424M60000040006_20260901_506M60000040028.
-/

namespace JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate

def specDate : Nat × Nat × Nat := (2015, 10, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2015) || (d.1 == 2015 && decide (d.2.1 > 10)) ||
  (d.1 == 2015 && d.2.1 == 10 && decide (d.2.2 >= 1))

example : specInForce (2015, 10, 1) = true := by decide
example : specInForce (2015, 9, 30) = false := by decide

def agreeReconstructionSpecialIncomeTaxRule2015EnforcementDate : Bool :=
  [(1990,1,1),(2015,3,31),(2015,4,1),(2015,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeReconstructionSpecialIncomeTaxRule2015EnforcementDate = true := by decide

end JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate
