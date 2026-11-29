import JapanTaxLaw.TaxAffairsExperienceTwoYears

/-
# TaxAffairsExperienceTwoYearsSpec — 税理士法 3 ただし書 の独立定式

Pinned: law 326AC1000000237, Article 3 proviso; needle 「…通算して二年以上
あることを必要とする」.

Independent restatement: at least two years of qualifying experience are
required. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.TaxAffairsExperienceTwoYears

/-- 独立定式: 二 = 2。 -/
def specYears : Nat := 2

/-- 独立定式: 2 <= years。 -/
def specQualified (years : Nat) : Bool :=
  specYears <= years

theorem agreeYears : requiredYears = specYears := by rfl

theorem agreeQualified (years : Nat) :
    qualified years = specQualified years := by
  unfold qualified specQualified
  rw [agreeYears]

example : specQualified 2 = true := by decide
example : specQualified 1 = false := by decide

end JapanTaxLaw.TaxAffairsExperienceTwoYears
