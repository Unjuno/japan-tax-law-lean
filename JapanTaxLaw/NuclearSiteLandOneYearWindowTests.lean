import JapanTaxLaw.NuclearSiteLandOneYearWindow
import JapanTaxLaw.NuclearSiteLandOneYearWindowSpec

/-
# NuclearSiteLandOneYearWindowTests — 原子力立地不均一課税省令 1(1)(2) の kernel-decided 検証

Pinned: law 413M60000008054 / revision 413M60000008054_20250401_507M60000008028.
Coverage: 一=1, strict lower (same-day false / next-day true), inclusive upper
(one-year true / past false), public-notice guard, impl/spec agreement.
-/

namespace JapanTaxLaw.NuclearSiteLandOneYearWindow

example : yearCount = 1 := by decide

example : eligibleLand 11 10 11 365 = false := by decide
example : eligibleLand 0 10 10 365 = false := by decide
example : eligibleLand 0 10 11 365 = true := by decide
example : eligibleLand 0 10 375 365 = true := by decide
example : eligibleLand 0 10 376 365 = false := by decide

example : yearCount = specYear := by decide
example : eligibleLand 0 10 10 365 = specEligible 0 10 10 365 := by decide
example : eligibleLand 0 10 11 365 = specEligible 0 10 11 365 := by decide
example : eligibleLand 0 10 375 365 = specEligible 0 10 375 365 := by decide
example : eligibleLand 0 10 376 365 = specEligible 0 10 376 365 := by decide
example : eligibleLand 11 10 11 365 = specEligible 11 10 11 365 := by decide

end JapanTaxLaw.NuclearSiteLandOneYearWindow
