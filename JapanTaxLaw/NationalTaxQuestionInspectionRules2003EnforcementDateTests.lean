import JapanTaxLaw.NationalTaxQuestionInspectionRules2003EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2003EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成15年=2003、施行日 2003-01-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2003EnforcementDate

example : heiseiToSeireki 15 = 2003 := by decide
example : enforcementDate = (2003, 1, 1) := by decide
example : inForce (2002, 12, 31) = false := by decide
example : inForce (2003, 1, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2003EnforcementDate
