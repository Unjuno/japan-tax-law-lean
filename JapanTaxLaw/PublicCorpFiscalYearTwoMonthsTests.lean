import JapanTaxLaw.PublicCorpFiscalYearTwoMonths
import JapanTaxLaw.PublicCorpFiscalYearTwoMonthsSpec

/-
# PublicCorpFiscalYearTwoMonthsTests — law 363CO0000000360 art.3 の kernel-decided 検証

Pinned: law 363CO0000000360 / Article 3.
Coverage: 二=2, inclusive boundary 1/2/3, impl/spec agreement.
-/

namespace JapanTaxLaw.PublicCorpFiscalYearTwoMonths

example : monthLimit = 2 := by decide
example : within2 0 = true := by decide
example : within2 1 = true := by decide
example : within2 2 = true := by decide
example : within2 3 = false := by decide

example : monthLimit = specLimit := by decide
example : within2 1 = specWithin 1 := by decide
example : within2 2 = specWithin 2 := by decide
example : within2 3 = specWithin 3 := by decide

end JapanTaxLaw.PublicCorpFiscalYearTwoMonths
