import JapanTaxLaw.ExpenseEffectOneYear

/-
# ExpenseEffectOneYearSpec — 法人税法施行令 2 の独立定式

Pinned: law 340AC0000000034, Article 2; needle 「…支出の効果が…一年以上に
及ぶもので政令で定めるものをいう」.

Independent restatement: at least one year of effect is required.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.ExpenseEffectOneYear

/-- 独立定式: 一 = 1。 -/
def specYears : Nat := 1

/-- 独立定式: 1 <= years。 -/
def specQualifies (years : Nat) : Bool :=
  specYears <= years

theorem agreeYears : requiredYears = specYears := by rfl

theorem agreeQualifies (years : Nat) :
    qualifies years = specQualifies years := by
  unfold qualifies specQualifies
  rw [agreeYears]

example : specQualifies 1 = true := by decide
example : specQualifies 0 = false := by decide

end JapanTaxLaw.ExpenseEffectOneYear
