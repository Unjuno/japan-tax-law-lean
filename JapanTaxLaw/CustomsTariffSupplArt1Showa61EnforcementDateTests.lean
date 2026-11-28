import JapanTaxLaw.CustomsTariffSupplArt1Showa61EnforcementDate

/-!
# CustomsTariffSupplArt1Showa61EnforcementDateTests — 施行日 smoke checks
Decidable smoke tests, pinned to law 143AC0000000054 / revision 143AC0000000054_20260601_508AC0000000005.
昭和61年=1986、施行日 1986-04-01。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa61EnforcementDate

example : showaToSeireki 60 = 1986 := by decide
example : enforcementDate = (1986, 4, 1) := by decide
example : enforcementKey = 19860401 := by decide
example : inForce (1986, 3, 31) = false := by decide
example : inForce (1986, 4, 1) = true := by decide
example : inForce (1986, 4, 2) = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa61EnforcementDate
