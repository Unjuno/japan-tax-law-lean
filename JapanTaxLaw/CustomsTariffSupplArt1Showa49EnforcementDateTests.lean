import JapanTaxLaw.CustomsTariffSupplArt1Showa49EnforcementDate

/-!
# CustomsTariffSupplArt1Showa49EnforcementDateTests — 施行日 smoke checks
Decidable smoke tests, pinned to law 143AC0000000054 / revision 143AC0000000054_20260601_508AC0000000005.
昭和49年=1974、施行日 1974-04-01。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa49EnforcementDate

example : showaToSeireki 49 = 1974 := by decide
example : enforcementDate = (1974, 4, 1) := by decide
example : enforcementKey = 19740401 := by decide
example : inForce (1974, 3, 31) = false := by decide
example : inForce (1974, 4, 1) = true := by decide
example : inForce (1974, 4, 2) = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa49EnforcementDate
