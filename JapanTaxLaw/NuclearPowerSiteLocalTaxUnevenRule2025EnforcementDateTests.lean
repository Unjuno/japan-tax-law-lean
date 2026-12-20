import JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate

/-!
# NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 413M60000008054 / revision 413M60000008054_20250401_507M60000008028.
令和7年=2025、施行日 2025-04-01。
-/

namespace JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate

example : reiwaToSeireki 7 = 2025 := by decide
example : enforcementDate = (2025, 4, 1) := by decide
example : inForce (2025, 3, 31) = false := by decide
example : inForce (2025, 4, 1) = true := by decide

end JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate
