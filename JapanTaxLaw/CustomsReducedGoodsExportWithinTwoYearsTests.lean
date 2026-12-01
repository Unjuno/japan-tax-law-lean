import JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears
import JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYearsSpec

/-!
# CustomsReducedGoodsExportWithinTwoYearsTests — kernel-decided regression checks

関税定率法 art.18(3)（輸入許可の日から二年以内に輸出されない場合, inclusive）.
The categories zero / small_input / threshold_below / threshold_at /
threshold_above are exercised for both the window predicate and the 徴収
trigger. Every assertion is kernel-decided; no finite grid is presented as a
universal proof. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears

example : limitYears = 2 := by decide
example : limitYears = specLimit := by decide
example : exportedWithinLimit 0 = true := by decide
example : exportedWithinLimit 1 = true := by decide
example : exportedWithinLimit 2 = true := by decide
example : exportedWithinLimit 3 = false := by decide
example : collectionTriggered 0 = false := by decide
example : collectionTriggered 1 = false := by decide
example : collectionTriggered 2 = false := by decide
example : collectionTriggered 3 = true := by decide
example : specWithin 0 = true := by decide
example : specWithin 1 = true := by decide
example : specWithin 2 = true := by decide
example : specWithin 3 = false := by decide
example : specTriggered 2 = false := by decide
example : specTriggered 3 = true := by decide
example : agreeCustomsReducedGoodsExportWithinTwoYears = true := by decide

end JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears
