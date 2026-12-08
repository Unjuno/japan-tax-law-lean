import JapanTaxLaw.GiftLand3000sqmSpec

/-! Kernel-decided boundary examples: 0/2999/3000/3001 ㎡. -/

namespace JapanTaxLaw.GiftLand3000sqmTests

open JapanTaxLaw.GiftLand3000sqm
open JapanTaxLaw.GiftLand3000sqmSpec

example : hasGiftLandAtLeast3000SqM 0 = false := by decide
example : hasGiftLandAtLeast3000SqM 2999 = false := by decide
example : hasGiftLandAtLeast3000SqM ((299999 : Rat) / 100) = false := by native_decide
example : hasGiftLandAtLeast3000SqM 3000 = true := by decide
example : hasGiftLandAtLeast3000SqM ((300001 : Rat) / 100) = true := by native_decide
example : hasGiftLandAtLeast3000SqM 3001 = true := by decide
example : specWithin 2999 = false := by decide
example : specWithin ((299999 : Rat) / 100) = false := by native_decide
example : specWithin 3000 = true := by decide
example : specWithin ((300001 : Rat) / 100) = true := by native_decide
example : specWithin 3001 = true := by decide
example : agree 0 := agree_thm 0
example : agree 2999 := agree_thm 2999
example : agree ((299999 : Rat) / 100) := agree_thm _
example : agree 3000 := agree_thm 3000
example : agree ((300001 : Rat) / 100) := agree_thm _
example : agree 3001 := agree_thm 3001

end JapanTaxLaw.GiftLand3000sqmTests
