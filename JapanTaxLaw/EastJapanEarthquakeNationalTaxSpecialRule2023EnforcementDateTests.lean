import JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate

/-!
# EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 423M60000040020 / revision 423M60000040020_20260414_508M60000040039.
令和5年=2023、施行日 2023-04-01。
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate

example : reiwaToSeireki 5 = 2023 := by decide
example : enforcementDate = (2023, 4, 1) := by decide
example : inForce (2023, 3, 31) = false := by decide
example : inForce (2023, 4, 1) = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2023EnforcementDate
