import JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2023EnforcementDate

/-!
# NuclearPowerSiteLocalTaxUnevenRule2023EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 413M60000008054 / revision 413M60000008054_20250401_507M60000008028.
令和5年=2023、施行日 2023-04-01。
-/

namespace JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2023EnforcementDate

example : reiwaToSeireki 5 = 2023 := by decide
example : enforcementDate = (2023, 4, 1) := by decide
example : inForce (2023, 3, 31) = false := by decide
example : inForce (2023, 4, 1) = true := by decide

end JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2023EnforcementDate
