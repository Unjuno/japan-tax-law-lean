import JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2022EnforcementDate

/-!
# EastJapanEarthquakeNationalTaxSpecialRule2022EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 423M60000040020 / revision 423M60000040020_20260414_508M60000040039.
令和4年=2022、施行日 2022-04-01。
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2022EnforcementDate

example : reiwaToSeireki 4 = 2022 := by decide
example : enforcementDate = (2022, 4, 1) := by decide
example : inForce (2022, 3, 31) = false := by decide
example : inForce (2022, 4, 1) = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2022EnforcementDate
