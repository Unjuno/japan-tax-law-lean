import JapanTaxLaw.CoopEstablishmentTwoThirds
import JapanTaxLaw.CoopEstablishmentTwoThirdsSpec

/-
# CoopEstablishmentTwoThirdsTests — 酒販組合設立 三分の二要件 の kernel-decided 検証

Pinned: law 328AC0000000007 / Article 14.
Coverage: 三=3 / 二=2, cross-multiplied 2/3 boundaries, impl/spec agreement.
-/

namespace JapanTaxLaw.CoopEstablishmentTwoThirds

example : fractionDenominator = 3 := by decide
example : fractionNumerator = 2 := by decide
example : qualifies 2 3 = true := by decide
example : qualifies 1 3 = false := by decide
example : qualifies 4 6 = true := by decide
example : qualifies 3 6 = false := by decide
example : qualifies 5 5 = true := by decide

example : fractionDenominator = specDen := by decide
example : fractionNumerator = specNum := by decide
example : qualifies 2 3 = specQualifies 2 3 := by decide
example : qualifies 1 3 = specQualifies 1 3 := by decide
example : qualifies 4 6 = specQualifies 4 6 := by decide
example : qualifies 3 6 = specQualifies 3 6 := by decide

end JapanTaxLaw.CoopEstablishmentTwoThirds
