import JapanTaxLaw.ExpenseEffectOneYear
import JapanTaxLaw.ExpenseEffectOneYearSpec

/-
# ExpenseEffectOneYearTests — 法人税法施行令 2 の kernel-decided 検証

Pinned: law 340AC0000000034 / Article 2.
Coverage: 一=1, inclusive boundary 0/1/2, impl/spec agreement.
-/

namespace JapanTaxLaw.ExpenseEffectOneYear

example : requiredYears = 1 := by decide
example : qualifies 0 = false := by decide
example : qualifies 1 = true := by decide
example : qualifies 2 = true := by decide

example : requiredYears = specYears := by decide
example : qualifies 0 = specQualifies 0 := by decide
example : qualifies 1 = specQualifies 1 := by decide
example : qualifies 2 = specQualifies 2 := by decide

end JapanTaxLaw.ExpenseEffectOneYear
