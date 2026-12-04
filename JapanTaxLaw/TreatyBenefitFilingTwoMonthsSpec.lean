import JapanTaxLaw.TreatyBenefitFilingTwoMonths

/-
# TreatyBenefitFilingTwoMonthsSpec — 租税条約等特例法施行規則 9の2 の独立定式

Pinned: law 344M50000048001, Article 9_2; needle 「…事業年度終了の日の翌日から
二月以内に…提出しなければならない」.

Independent restatement: the treaty-benefit filing must be made within two
months of the fiscal-year end. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.TreatyBenefitFilingTwoMonths

/-- 独立定式: 二 = 2。 -/
def specLimit : Nat := 2

/-- 独立定式: months <= 2。 -/
def specWithin (months : Nat) : Bool :=
  months <= specLimit

theorem agreeLimit : monthLimit = specLimit := by rfl

theorem agreeWithin (months : Nat) :
    within2 months = specWithin months := by
  unfold within2 specWithin
  rw [agreeLimit]

example : specWithin 2 = true := by decide
example : specWithin 3 = false := by decide

end JapanTaxLaw.TreatyBenefitFilingTwoMonths
