import JapanTaxLaw.LocalGrantReviewThirtyDays
import JapanTaxLaw.LocalGrantReviewThirtyDaysSpec

/-
# LocalGrantReviewThirtyDaysTests — 地方交付税法 18(1) の kernel-decided 検証

Pinned: law 325AC0000000211 / Article 18 Paragraph 1.
Coverage: 三十=30, inclusive boundary 29/30/31, impl/spec agreement.
-/

namespace JapanTaxLaw.LocalGrantReviewThirtyDays

example : dayLimit = 30 := by decide
example : within30 0 = true := by decide
example : within30 29 = true := by decide
example : within30 30 = true := by decide
example : within30 31 = false := by decide

example : dayLimit = specLimit := by decide
example : within30 29 = specWithin 29 := by decide
example : within30 30 = specWithin 30 := by decide
example : within30 31 = specWithin 31 := by decide

end JapanTaxLaw.LocalGrantReviewThirtyDays
