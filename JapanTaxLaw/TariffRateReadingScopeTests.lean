import JapanTaxLaw.TariffRateReadingScopeSpec

/-
# TariffRateReadingScopeTests — kernel-decided checks for 第十四条第三項（読替え参照範囲）

Closed Bool/Nat expressions decided by the kernel, plus the universal theorem.
-/

namespace JapanTaxLaw.TariffRateReadingScope

example : readingArticle = 13 := rfl
example : readingParagraph = 5 := rfl
example : citedLawYear = 43 := rfl
example : citedLawNumber = 54 := rfl
example : inReadingScope 15 2 = true := by decide
example : inReadingScope 15 3 = false := by decide
example : inReadingScope 16 2 = true := by decide
example : inReadingScope 16 1 = false := by decide
example : inReadingScope 17 4 = true := by decide
example : inReadingScope 17 2 = false := by decide
example : inReadingScope 18 4 = false := by decide
example : specInScope 15 2 = true := by decide
example (a p : Nat) : inReadingScope a p = specInScope a p := agree_reading_scope a p

end JapanTaxLaw.TariffRateReadingScope
