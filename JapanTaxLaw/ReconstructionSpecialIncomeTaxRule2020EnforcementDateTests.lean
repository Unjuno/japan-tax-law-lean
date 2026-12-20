import JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate

/-!
# ReconstructionSpecialIncomeTaxRule2020EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 424M60000040006 / revision 424M60000040006_20260901_506M60000040028.
令和2年=2020、施行日 2020-04-01。
-/

namespace JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate

example : reiwaToSeireki 2 = 2020 := by decide
example : enforcementDate = (2020, 4, 1) := by decide
example : inForce (2020, 3, 31) = false := by decide
example : inForce (2020, 4, 1) = true := by decide

end JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate
