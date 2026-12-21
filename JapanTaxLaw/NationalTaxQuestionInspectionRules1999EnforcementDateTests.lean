import JapanTaxLaw.NationalTaxQuestionInspectionRules1999EnforcementDate

/-!
# NationalTaxQuestionInspectionRules1999EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成11年=1999、施行日 1999-04-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules1999EnforcementDate

example : heiseiToSeireki 11 = 1999 := by decide
example : enforcementDate = (1999, 4, 1) := by decide
example : inForce (1999, 3, 31) = false := by decide
example : inForce (1999, 4, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules1999EnforcementDate
