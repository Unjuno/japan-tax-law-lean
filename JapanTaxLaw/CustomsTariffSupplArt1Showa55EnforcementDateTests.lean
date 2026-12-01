import JapanTaxLaw.CustomsTariffSupplArt1Showa55EnforcementDate

/-!
# CustomsTariffSupplArt1Showa55EnforcementDateTests — 施行日 smoke checks
Decidable smoke tests, pinned to law 143AC0000000054 / revision 143AC0000000054_20260601_508AC0000000005.
昭和55年=1980、施行日 1980-04-01。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa55EnforcementDate

example : showaToSeireki 55 = 1980 := by decide
example : enforcementDate = (1980, 4, 1) := by decide
example : enforcementKey = 19800401 := by decide
example : inForce (1980, 3, 31) = false := by decide
example : inForce (1980, 4, 1) = true := by decide
example : inForce (1980, 4, 2) = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa55EnforcementDate
