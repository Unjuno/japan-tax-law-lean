import JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth
import JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonthSpec

/-
# PetrochemicalApprovalDeemedFilingOneMonthTests — 経過措置政令 15(1) の kernel-decided 検証

Pinned: law 420CO0000000164 / revision 420CO0000000164_20090401_421CO0000000107.
Coverage: 一=1, strict/inclusive window boundaries, deeming conjunction, impl/spec agreement.
-/

namespace JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth

example : monthCount = 1 := by decide
example : filedInWindow 10 10 30 = false := by decide
example : filedInWindow 10 11 30 = true := by decide
example : filedInWindow 10 40 30 = true := by decide
example : filedInWindow 10 41 30 = false := by decide
example : deemed 10 40 30 true = true := by decide
example : deemed 10 40 30 false = false := by decide
example : deemed 10 41 30 true = false := by decide

example : monthCount = specMonth := by decide
example : filedInWindow 10 10 30 = specWindow 10 10 30 := by decide
example : filedInWindow 10 11 30 = specWindow 10 11 30 := by decide
example : filedInWindow 10 40 30 = specWindow 10 40 30 := by decide
example : filedInWindow 10 41 30 = specWindow 10 41 30 := by decide
example : deemed 10 40 30 true = specDeemed 10 40 30 true := by decide
example : deemed 10 40 30 false = specDeemed 10 40 30 false := by decide
example : deemed 10 41 30 true = specDeemed 10 41 30 true := by decide

end JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth
