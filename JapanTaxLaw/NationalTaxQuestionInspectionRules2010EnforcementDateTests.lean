import JapanTaxLaw.NationalTaxQuestionInspectionRules2010EnforcementDate

/-!
# NationalTaxQuestionInspectionRules2010EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 340M50000040049 / revision 340M50000040049_20260101_506M60000040048.
平成22年=2010、施行日 2010-06-01。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2010EnforcementDate

example : heiseiToSeireki 22 = 2010 := by decide
example : enforcementDate = (2010, 6, 1) := by decide
example : inForce (2010, 5, 31) = false := by decide
example : inForce (2010, 6, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2010EnforcementDate
