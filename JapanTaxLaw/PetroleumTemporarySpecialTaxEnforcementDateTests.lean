import JapanTaxLaw.PetroleumTemporarySpecialTaxEnforcementDate

/-!
# PetroleumTemporarySpecialTaxEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 403CO0000000036 / revision 403CO0000000036_20010106_412CO0000000307.
平成3年=1991、施行日 1991-04-01。
-/

namespace JapanTaxLaw.PetroleumTemporarySpecialTaxEnforcementDate

example : heiseiToSeireki 3 = 1991 := by decide
example : enforcementDate = (1991, 4, 1) := by decide
example : inForce (1991, 3, 31) = false := by decide
example : inForce (1991, 4, 1) = true := by decide

end JapanTaxLaw.PetroleumTemporarySpecialTaxEnforcementDate
