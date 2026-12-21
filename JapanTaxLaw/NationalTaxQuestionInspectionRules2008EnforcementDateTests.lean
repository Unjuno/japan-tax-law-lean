import JapanTaxLaw.NationalTaxQuestionInspectionRules2008EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2008EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成20年=2008、施行日 2008-01-04。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2008EnforcementDate

example : heiseiToSeireki 20 = 2008 := by decide
example : enforcementDate = (2008, 1, 4) := by decide
example : inForce (2008, 1, 3) = false := by decide
example : inForce (2008, 1, 4) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2008EnforcementDate
