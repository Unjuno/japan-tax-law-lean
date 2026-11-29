import JapanTaxLaw.MissingPersonOneYear
import JapanTaxLaw.MissingPersonOneYearSpec

/-
# MissingPersonOneYearTests — law 325CO0000000245 art.7_2 の kernel-decided 検証

Pinned: law 325CO0000000245 / Article 7_2.
Coverage: 一=1, inclusive boundary 0/1/2, impl/spec agreement.
-/

namespace JapanTaxLaw.MissingPersonOneYear

example : requiredYears = 1 := by decide
example : qualified 0 = false := by decide
example : qualified 1 = true := by decide
example : qualified 2 = true := by decide

example : requiredYears = specYears := by decide
example : qualified 0 = specQualified 0 := by decide
example : qualified 1 = specQualified 1 := by decide
example : qualified 2 = specQualified 2 := by decide

end JapanTaxLaw.MissingPersonOneYear
