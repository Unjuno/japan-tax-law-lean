import JapanTaxLaw.LpgDocSubmissionThreeMonths
import JapanTaxLaw.LpgDocSubmissionThreeMonthsSpec

/-
# LpgDocSubmissionThreeMonthsTests — law 340AC0000000156 art.12 の kernel-decided 検証

Pinned: law 340AC0000000156 / Article 12.
Coverage: 三=3, inclusive boundary 2/3/4, impl/spec agreement.
-/

namespace JapanTaxLaw.LpgDocSubmissionThreeMonths

example : monthLimit = 3 := by decide
example : within3 0 = true := by decide
example : within3 2 = true := by decide
example : within3 3 = true := by decide
example : within3 4 = false := by decide

example : monthLimit = specLimit := by decide
example : within3 2 = specWithin 2 := by decide
example : within3 3 = specWithin 3 := by decide
example : within3 4 = specWithin 4 := by decide

end JapanTaxLaw.LpgDocSubmissionThreeMonths
