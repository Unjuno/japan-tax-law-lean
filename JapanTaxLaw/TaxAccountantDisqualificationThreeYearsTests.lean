import JapanTaxLaw.TaxAccountantDisqualificationThreeYears
import JapanTaxLaw.TaxAccountantDisqualificationThreeYearsSpec

/-
# TaxAccountantDisqualificationThreeYearsTests — 税理士法 10 の kernel-decided 検証

Pinned: law 326AC1000000237 / Article 10.
Coverage: 三=3, inclusive boundary 2/3/4, impl/spec agreement.
-/

namespace JapanTaxLaw.TaxAccountantDisqualificationThreeYears

example : yearLimit = 3 := by decide
example : withinLimit 0 = true := by decide
example : withinLimit 2 = true := by decide
example : withinLimit 3 = true := by decide
example : withinLimit 4 = false := by decide

example : yearLimit = specLimit := by decide
example : withinLimit 2 = specWithin 2 := by decide
example : withinLimit 3 = specWithin 3 := by decide
example : withinLimit 4 = specWithin 4 := by decide

end JapanTaxLaw.TaxAccountantDisqualificationThreeYears
