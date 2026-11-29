import JapanTaxLaw.MissingPersonOneYear

/-
# MissingPersonOneYearSpec — law 325CO0000000245 art.7_2 の独立定式

Pinned: law 325CO0000000245, Article 7_2; needle 「…一年以上その生死が明らか
でないもの」.

Independent restatement: at least one year must have elapsed since the peril.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.MissingPersonOneYear

/-- 独立定式: 一 = 1。 -/
def specYears : Nat := 1

/-- 独立定式: 1 <= years。 -/
def specQualified (years : Nat) : Bool :=
  specYears <= years

theorem agreeYears : requiredYears = specYears := by rfl

theorem agreeQualified (years : Nat) :
    qualified years = specQualified years := by
  unfold qualified specQualified
  rw [agreeYears]

example : specQualified 1 = true := by decide
example : specQualified 0 = false := by decide

end JapanTaxLaw.MissingPersonOneYear
