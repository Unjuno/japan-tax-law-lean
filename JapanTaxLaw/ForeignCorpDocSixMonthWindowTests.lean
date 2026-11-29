import JapanTaxLaw.ForeignCorpDocSixMonthWindow
import JapanTaxLaw.ForeignCorpDocSixMonthWindowSpec

/-
# ForeignCorpDocSixMonthWindowTests — 租税特別措置法施行規則 3の18 の kernel-decided 検証

Pinned: law 332M50000040015 / Article 3_18.
Coverage: 六=6, inclusive boundary 5/6/7, impl/spec agreement.
-/

namespace JapanTaxLaw.ForeignCorpDocSixMonthWindow

example : monthLimit = 6 := by decide
example : within6 0 = true := by decide
example : within6 5 = true := by decide
example : within6 6 = true := by decide
example : within6 7 = false := by decide

example : monthLimit = specLimit := by decide
example : within6 5 = specWithin 5 := by decide
example : within6 6 = specWithin 6 := by decide
example : within6 7 = specWithin 7 := by decide

end JapanTaxLaw.ForeignCorpDocSixMonthWindow
