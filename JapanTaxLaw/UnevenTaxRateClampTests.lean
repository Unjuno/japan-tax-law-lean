import JapanTaxLaw.UnevenTaxRateClampSpec

/-! Kernel-decided boundary examples for 震災復興特別交付税省令 art.2 Ｊ. -/
namespace JapanTaxLaw.UnevenTaxRateClamp

example : clampedRate 0 1 = 1 := by decide
example : clampedRate 5 1 = 5 := by decide
example : clampedRate 10 1 = 10 := by decide
example : clampedRate 20 1 = 10 := by decide
example : specClampedRate 20 1 = 10 := by decide
example : clampedRate 5 1 = specClampedRate 5 1 := agreeClampedRate 5 1
example : clampedRate 20 1 = specClampedRate 20 1 := agreeClampedRate 20 1
example : 1 <= clampedRate 5 1 := atLeastFloor 5 1
example : clampedRate 20 1 <= 10 := atMostCeiling 20 1

end JapanTaxLaw.UnevenTaxRateClamp
