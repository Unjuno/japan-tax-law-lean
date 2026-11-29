import JapanTaxLaw.MinisterOpinionThirtyDays
import JapanTaxLaw.MinisterOpinionThirtyDaysSpec

/-
# MinisterOpinionThirtyDaysTests — law 335AC0000000036 art.7_7(2) の kernel-decided 検証

Pinned: law 335AC0000000036 / Article 7_7 Paragraph 2.
Coverage: 三十=30, inclusive boundary 29/30/31, impl/spec agreement.
-/

namespace JapanTaxLaw.MinisterOpinionThirtyDays

example : dayLimit = 30 := by decide
example : within30 0 = true := by decide
example : within30 29 = true := by decide
example : within30 30 = true := by decide
example : within30 31 = false := by decide

example : dayLimit = specLimit := by decide
example : within30 29 = specWithin 29 := by decide
example : within30 30 = specWithin 30 := by decide
example : within30 31 = specWithin 31 := by decide

end JapanTaxLaw.MinisterOpinionThirtyDays
