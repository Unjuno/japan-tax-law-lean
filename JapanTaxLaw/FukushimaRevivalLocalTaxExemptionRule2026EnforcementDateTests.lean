import JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate

/-!
# FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate tests — 施行日 smoke checks
Decidable smoke tests, pinned to law 425M60000008049 / revision 425M60000008049_20260401_508M60000008052.
令和8年=2026、施行日 2026-04-01。
-/

namespace JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate

example : reiwaToSeireki 8 = 2026 := by decide
example : enforcementDate = (2026, 4, 1) := by decide
example : inForce (2026, 3, 31) = false := by decide
example : inForce (2026, 4, 1) = true := by decide

end JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate
