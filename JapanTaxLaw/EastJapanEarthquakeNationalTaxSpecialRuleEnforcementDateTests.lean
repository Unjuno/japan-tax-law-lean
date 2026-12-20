import JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate

/-!
# EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 423M60000040020 / revision 423M60000040020_20260414_508M60000040039.
令和2年=2020、施行日 2020-04-01。
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate

example : reiwaToSeireki 2 = 2020 := by decide
example : enforcementDate = (2020, 4, 1) := by decide
example : inForce (2020, 3, 31) = false := by decide
example : inForce (2020, 4, 1) = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRuleEnforcementDate
