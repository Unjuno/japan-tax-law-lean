import JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate

/-!
# EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 423M60000040020 / revision 423M60000040020_20260414_508M60000040039.
令和6年=2024、施行日 2024-04-01。
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate

example : reiwaToSeireki 6 = 2024 := by decide
example : enforcementDate = (2024, 4, 1) := by decide
example : inForce (2024, 3, 31) = false := by decide
example : inForce (2024, 4, 1) = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate
