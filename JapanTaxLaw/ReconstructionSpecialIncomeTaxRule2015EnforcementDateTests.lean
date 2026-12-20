import JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate

/-!
# ReconstructionSpecialIncomeTaxRule2015EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 424M60000040006 / revision 424M60000040006_20260901_506M60000040028.
平成27年=2015、施行日 2015-10-01。
-/

namespace JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 10, 1) := by decide
example : inForce (2015, 9, 30) = false := by decide
example : inForce (2015, 10, 1) = true := by decide

end JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate
