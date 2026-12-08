import JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate

/-!
# UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 329CO0000000103 / revision 329CO0000000103_20250401_507CO0000000006.
平成13年=2001、施行日 2001-04-01。
-/

namespace JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate

example : heiseiToSeireki 13 = 2001 := by decide
example : enforcementDate = (2001, 4, 1) := by decide
example : inForce (2001, 3, 31) = false := by decide
example : inForce (2001, 4, 1) = true := by decide

end JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate
