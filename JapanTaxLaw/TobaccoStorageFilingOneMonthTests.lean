import JapanTaxLaw.TobaccoStorageFilingOneMonth
import JapanTaxLaw.TobaccoStorageFilingOneMonthSpec

/-
# TobaccoStorageFilingOneMonthTests — law 359AC0000000072 art.7 の kernel-decided 検証

Pinned: law 359AC0000000072 / Article 7.
Coverage: 一=1, inclusive boundary 0/1/2, impl/spec agreement.
-/

namespace JapanTaxLaw.TobaccoStorageFilingOneMonth

example : monthLimit = 1 := by decide
example : within1 0 = true := by decide
example : within1 1 = true := by decide
example : within1 2 = false := by decide

example : monthLimit = specLimit := by decide
example : within1 0 = specWithin 0 := by decide
example : within1 1 = specWithin 1 := by decide
example : within1 2 = specWithin 2 := by decide

end JapanTaxLaw.TobaccoStorageFilingOneMonth
