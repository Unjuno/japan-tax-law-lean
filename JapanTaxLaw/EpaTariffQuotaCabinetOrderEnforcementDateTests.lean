import JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate

/-!
# EpaTariffQuotaCabinetOrderEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 417CO0000000035 / revision 417CO0000000035_20220401_504CO0000000135.
平成18年=2006、施行日 2006-04-01。
-/

namespace JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate

example : heiseiToSeireki 18 = 2006 := by decide
example : enforcementDate = (2006, 4, 1) := by decide
example : inForce (2006, 3, 31) = false := by decide
example : inForce (2006, 4, 1) = true := by decide

end JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate
