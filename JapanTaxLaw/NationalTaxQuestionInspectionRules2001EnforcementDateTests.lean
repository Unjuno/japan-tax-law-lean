import JapanTaxLaw.NationalTaxQuestionInspectionRules2001EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2001EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成13年=2001、施行日 2001-04-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2001EnforcementDate

example : heiseiToSeireki 13 = 2001 := by decide
example : enforcementDate = (2001, 4, 1) := by decide
example : inForce (2001, 3, 31) = false := by decide
example : inForce (2001, 4, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2001EnforcementDate
