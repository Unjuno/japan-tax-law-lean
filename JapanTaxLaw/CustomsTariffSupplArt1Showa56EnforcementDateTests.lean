import JapanTaxLaw.CustomsTariffSupplArt1Showa56EnforcementDate

/-!
# CustomsTariffSupplArt1Showa56EnforcementDateTests — 施行日 smoke checks
Decidable smoke tests, pinned to law 143AC0000000054 / revision 143AC0000000054_20260601_508AC0000000005.
昭和56年=1981、施行日 1981-04-01。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa56EnforcementDate

example : showaToSeireki 56 = 1981 := by decide
example : enforcementDate = (1981, 4, 1) := by decide
example : enforcementKey = 19810401 := by decide
example : inForce (1981, 3, 31) = false := by decide
example : inForce (1981, 4, 1) = true := by decide
example : inForce (1981, 4, 2) = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa56EnforcementDate
