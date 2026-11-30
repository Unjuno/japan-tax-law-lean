import JapanTaxLaw.CustomsTariffSupplArt1Showa58EnforcementDate

/-!
# CustomsTariffSupplArt1Showa58EnforcementDateTests — 施行日 smoke checks
Decidable smoke tests, pinned to law 143AC0000000054 / revision 143AC0000000054_20260601_508AC0000000005.
昭和58年=1983、施行日 1983-04-01。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa58EnforcementDate

example : showaToSeireki 58 = 1983 := by decide
example : enforcementDate = (1983, 4, 1) := by decide
example : enforcementKey = 19830401 := by decide
example : inForce (1983, 3, 31) = false := by decide
example : inForce (1983, 4, 1) = true := by decide
example : inForce (1983, 4, 2) = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa58EnforcementDate
