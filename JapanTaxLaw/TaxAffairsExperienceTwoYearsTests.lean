import JapanTaxLaw.TaxAffairsExperienceTwoYears
import JapanTaxLaw.TaxAffairsExperienceTwoYearsSpec

/-
# TaxAffairsExperienceTwoYearsTests — 税理士法 3 ただし書 の kernel-decided 検証

Pinned: law 326AC1000000237 / Article 3 proviso.
Coverage: 二=2, inclusive boundary 1/2/3, impl/spec agreement.
-/

namespace JapanTaxLaw.TaxAffairsExperienceTwoYears

example : requiredYears = 2 := by decide
example : qualified 0 = false := by decide
example : qualified 1 = false := by decide
example : qualified 2 = true := by decide
example : qualified 3 = true := by decide

example : requiredYears = specYears := by decide
example : qualified 1 = specQualified 1 := by decide
example : qualified 2 = specQualified 2 := by decide
example : qualified 3 = specQualified 3 := by decide

end JapanTaxLaw.TaxAffairsExperienceTwoYears
