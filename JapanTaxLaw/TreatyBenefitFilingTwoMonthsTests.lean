import JapanTaxLaw.TreatyBenefitFilingTwoMonths
import JapanTaxLaw.TreatyBenefitFilingTwoMonthsSpec

/-
# TreatyBenefitFilingTwoMonthsTests — 租税条約等特例法施行規則 9の2 の kernel-decided 検証

Pinned: law 344M50000048001 / Article 9_2.
Coverage: 二=2, inclusive boundary 1/2/3, impl/spec agreement.
-/

namespace JapanTaxLaw.TreatyBenefitFilingTwoMonths

example : monthLimit = 2 := by decide
example : within2 0 = true := by decide
example : within2 1 = true := by decide
example : within2 2 = true := by decide
example : within2 3 = false := by decide

example : monthLimit = specLimit := by decide
example : within2 1 = specWithin 1 := by decide
example : within2 2 = specWithin 2 := by decide
example : within2 3 = specWithin 3 := by decide

end JapanTaxLaw.TreatyBenefitFilingTwoMonths
