import JapanTaxLaw.ForeignCorpDocSixMonthWindow

/-
# ForeignCorpDocSixMonthWindowSpec — 租税特別措置法施行規則 3の18 の独立定式

Pinned: law 332M50000040015, Article 3_18; needle 「…提示する日前六月以内に
作成されたものに限る」.

Independent restatement: the document must have been created within six months
before presentation. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.ForeignCorpDocSixMonthWindow

/-- 独立定式: 六 = 6。 -/
def specLimit : Nat := 6

/-- 独立定式: months <= 6。 -/
def specWithin (months : Nat) : Bool :=
  months <= specLimit

theorem agreeLimit : monthLimit = specLimit := by rfl

theorem agreeWithin (months : Nat) :
    within6 months = specWithin months := by
  unfold within6 specWithin
  rw [agreeLimit]

example : specWithin 6 = true := by decide
example : specWithin 7 = false := by decide

end JapanTaxLaw.ForeignCorpDocSixMonthWindow
