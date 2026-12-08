import JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate

/-!
# NationalTaxQuestionInspectionRulesEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成2年=1990、施行日 1990-10-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate

example : heiseiToSeireki 2 = 1990 := by decide
example : enforcementDate = (1990, 10, 1) := by decide
example : inForce (1990, 9, 31) = false := by decide
example : inForce (1990, 10, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate
