import JapanTaxLaw.FukushimaCertifiedLandWindow1Y
import JapanTaxLaw.FukushimaCertifiedLandWindow1YSpec

/-
# FukushimaCertifiedLandWindow1YTests — 福島復興不均一課税省令 1(1)(2) の kernel-decided 検証

Pinned: law 425M60000008049 / revision 425M60000008049_20260401_508M60000008052.
Coverage: 一=1, submit gate, strict lower, inclusive upper, impl/spec agreement.
-/

namespace JapanTaxLaw.FukushimaCertifiedLandWindow1Y

example : yearCount = 1 := by decide
example : eligibleLand 11 10 11 365 = false := by decide
example : eligibleLand 0 10 10 365 = false := by decide
example : eligibleLand 0 10 11 365 = true := by decide
example : eligibleLand 0 10 375 365 = true := by decide
example : eligibleLand 0 10 376 365 = false := by decide

example : yearCount = specYear := by decide
example : eligibleLand 11 10 11 365 = specEligible 11 10 11 365 := by decide
example : eligibleLand 0 10 10 365 = specEligible 0 10 10 365 := by decide
example : eligibleLand 0 10 11 365 = specEligible 0 10 11 365 := by decide
example : eligibleLand 0 10 375 365 = specEligible 0 10 375 365 := by decide
example : eligibleLand 0 10 376 365 = specEligible 0 10 376 365 := by decide

end JapanTaxLaw.FukushimaCertifiedLandWindow1Y
