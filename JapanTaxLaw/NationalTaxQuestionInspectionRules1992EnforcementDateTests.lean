import JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate

/-!
# NationalTaxQuestionInspectionRules1992EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成4年=1992、施行日 1992-01-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate

example : heiseiToSeireki 4 = 1992 := by decide
example : enforcementDate = (1992, 1, 1) := by decide
example : inForce (1991, 12, 31) = false := by decide
example : inForce (1992, 1, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate
