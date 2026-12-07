import JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate

/-!
# PetroleumCoalTaxEnforcementOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 353CO0000000132 / revision 353CO0000000132_20250401_507CO0000000006.
平成9年=1997、施行日 1997-04-01。
-/

namespace JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate

example : heiseiToSeireki 9 = 1997 := by decide
example : enforcementDate = (1997, 4, 1) := by decide
example : inForce (1997, 3, 31) = false := by decide
example : inForce (1997, 4, 1) = true := by decide

end JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate
