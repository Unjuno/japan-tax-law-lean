import JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent
import JapanTaxLaw.SakeRiceIngredientRatioFiftyPercentSpec

/-
# SakeRiceIngredientRatioFiftyPercentTests — 酒税法 3 の kernel-decided 検証

Pinned: law 328AC0000000006 / Article 3.
Coverage: 100/50 literals, cross-multiplied 50% boundary, impl/spec agreement.
-/

namespace JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent

example : percentBase = 100 := by decide
example : capPercent = 50 := by decide
example : withinCap 50 100 = true := by decide
example : withinCap 51 100 = false := by decide
example : withinCap 0 100 = true := by decide

example : percentBase = specBase := by decide
example : capPercent = specCap := by decide
example : withinCap 50 100 = specWithin 50 100 := by decide
example : withinCap 51 100 = specWithin 51 100 := by decide

end JapanTaxLaw.SakeRiceIngredientRatioFiftyPercent
