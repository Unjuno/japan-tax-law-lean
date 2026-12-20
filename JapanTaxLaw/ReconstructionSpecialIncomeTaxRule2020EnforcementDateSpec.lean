import JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate

/-!
# ReconstructionSpecialIncomeTaxRule2020EnforcementDate spec — 施行日の独立定式
Sources (pinned): law 424M60000040006, revision 424M60000040006_20260901_506M60000040028.
-/

namespace JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate

def specDate : Nat × Nat × Nat := (2020, 4, 1)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2020) || (d.1 == 2020 && decide (d.2.1 > 4)) ||
  (d.1 == 2020 && d.2.1 == 4 && decide (d.2.2 >= 1))

example : specInForce (2020, 4, 1) = true := by decide
example : specInForce (2020, 3, 31) = false := by decide

def agreeReconstructionSpecialIncomeTaxRule2020EnforcementDate : Bool :=
  [(1990,1,1),(2020,3,31),(2020,4,1),(2020,4,2),(2030,1,1)].all fun d => inForce d == specInForce d

example : agreeReconstructionSpecialIncomeTaxRule2020EnforcementDate = true := by decide

end JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate
