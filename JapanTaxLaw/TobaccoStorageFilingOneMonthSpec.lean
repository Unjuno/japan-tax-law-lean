import JapanTaxLaw.TobaccoStorageFilingOneMonth

/-
# TobaccoStorageFilingOneMonthSpec — law 359AC0000000072 art.7 の独立定式

Pinned: law 359AC0000000072, Article 7; needle 「…施行日から起算して一月以内に…
提出しなければならない」.

Independent restatement: the filing must be made within one month of the
enforcement date. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.TobaccoStorageFilingOneMonth

/-- 独立定式: 一 = 1。 -/
def specLimit : Nat := 1

/-- 独立定式: months <= 1。 -/
def specWithin (months : Nat) : Bool :=
  months <= specLimit

theorem agreeLimit : monthLimit = specLimit := by rfl

theorem agreeWithin (months : Nat) :
    within1 months = specWithin months := by
  unfold within1 specWithin
  rw [agreeLimit]

example : specWithin 1 = true := by decide
example : specWithin 2 = false := by decide

end JapanTaxLaw.TobaccoStorageFilingOneMonth
