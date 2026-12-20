import JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate

/-!
# NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 413M60000008054 / revision 413M60000008054_20250401_507M60000008028.
令和3年=2021、施行日 2021-04-01。
-/

namespace JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate

example : reiwaToSeireki 3 = 2021 := by decide
example : enforcementDate = (2021, 4, 1) := by decide
example : inForce (2021, 3, 31) = false := by decide
example : inForce (2021, 4, 1) = true := by decide

end JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRuleEnforcementDate
