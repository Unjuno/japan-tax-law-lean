import JapanTaxLaw.RateTruncateTenPercent
import JapanTaxLaw.RateTruncateTenPercentSpec

/-
# RateTruncateTenPercentTests — 阪神淡路震災特例法施行令 23(2) の kernel-decided 検証

Pinned: law 407CO0000000029 / revision 407CO0000000029_20110101_422CO0000000058.
Coverage: 百=100 / 十=10, 9/10/19/20/99/100 truncation, impl/spec agreement.
-/

namespace JapanTaxLaw.RateTruncateTenPercent

example : percentBase = 100 := by decide
example : band = 10 := by decide
example : truncateTen 9 = 0 := by decide
example : truncateTen 10 = 10 := by decide
example : truncateTen 19 = 10 := by decide
example : truncateTen 20 = 20 := by decide
example : truncateTen 99 = 90 := by decide
example : truncateTen 100 = 100 := by decide

example : percentBase = specBase := by decide
example : band = specBand := by decide
example : truncateTen 9 = specTruncate 9 := by decide
example : truncateTen 19 = specTruncate 19 := by decide
example : truncateTen 99 = specTruncate 99 := by decide
example : truncateTen 100 = specTruncate 100 := by decide

end JapanTaxLaw.RateTruncateTenPercent
