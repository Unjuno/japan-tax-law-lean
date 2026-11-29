import JapanTaxLaw.AlcoholSalesCessationTwoYears

/-
# AlcoholSalesCessationTwoYearsSpec — 酒税法 14（二年以上販売業をしない）の独立定式

Pinned: law 328AC0000000006, Article 14; needle 「二年以上引き続き酒類の販売業をしない場合」.

Independent restatement: at least two consecutive years without alcohol sales.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.AlcoholSalesCessationTwoYears

/-- 独立定式: 二 = 2。 -/
def specYears : Nat := 2

/-- 独立定式: 2 <= years。 -/
def specCeased (years : Nat) : Bool :=
  specYears <= years

theorem agreeYears : requiredYears = specYears := by rfl

theorem agreeCeased (years : Nat) :
    ceasedTwoYears years = specCeased years := by
  unfold ceasedTwoYears specCeased
  rw [agreeYears]

example : specCeased 2 = true := by decide
example : specCeased 1 = false := by decide

end JapanTaxLaw.AlcoholSalesCessationTwoYears
