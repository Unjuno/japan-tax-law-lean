import JapanTaxLaw.NationalTaxQuestionInspectionRules2004EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2004EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成16年=2004、施行日 2004-04-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2004EnforcementDate

example : heiseiToSeireki 16 = 2004 := by decide
example : enforcementDate = (2004, 4, 1) := by decide
example : inForce (2004, 3, 31) = false := by decide
example : inForce (2004, 4, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2004EnforcementDate
