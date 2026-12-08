import JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate

/-!
# PrivateCarTemporaryImportCustomsTreatyEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 339AC0000000101 / revision 339AC0000000101_20010106_411AC0000000160.
平成3年=1991、施行日 1991-10-01。
-/

namespace JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate

example : heiseiToSeireki 3 = 1991 := by decide
example : enforcementDate = (1991, 10, 1) := by decide
example : inForce (1991, 9, 31) = false := by decide
example : inForce (1991, 10, 1) = true := by decide

end JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate
