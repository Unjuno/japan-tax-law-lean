import JapanTaxLaw.ShareholderOfficerOverlapHalf
import JapanTaxLaw.ShareholderOfficerOverlapHalfSpec

/-
# ShareholderOfficerOverlapHalfTests — 地方交付税法施行令 31 の kernel-decided 検証

Pinned: law 325CO0000000071 / Article 31.
Coverage: 2/1 fraction, 1/2 & 1/3 boundaries, OR branch, impl/spec agreement.
-/

namespace JapanTaxLaw.ShareholderOfficerOverlapHalf

example : fractionDenominator = 2 := by decide
example : fractionNumerator = 1 := by decide
example : overlapHalf 2 1 = true := by decide
example : overlapHalf 2 0 = false := by decide
example : overlapHalf 3 1 = false := by decide
example : overlapHalf 3 2 = true := by decide
example : qualifies 2 0 true = true := by decide
example : qualifies 2 0 false = false := by decide

example : overlapHalf 2 1 = specOverlap 2 1 := by decide
example : overlapHalf 3 1 = specOverlap 3 1 := by decide
example : qualifies 2 0 true = specQualifies 2 0 true := by decide
example : qualifies 2 0 false = specQualifies 2 0 false := by decide

end JapanTaxLaw.ShareholderOfficerOverlapHalf
