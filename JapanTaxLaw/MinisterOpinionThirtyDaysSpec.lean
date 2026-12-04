import JapanTaxLaw.MinisterOpinionThirtyDays

/-
# MinisterOpinionThirtyDaysSpec — law 335AC0000000036 art.7_7(2) の独立定式

Pinned: law 335AC0000000036, Article 7_7 Paragraph 2; needle 「…三十日以内に、
書面により意見を述べなければならない」.

Independent restatement: the opinion must be given within thirty days.
Agreement is a separate bridge.
-/

namespace JapanTaxLaw.MinisterOpinionThirtyDays

/-- 独立定式: 三十 = 30。 -/
def specLimit : Nat := 30

/-- 独立定式: days <= 30。 -/
def specWithin (days : Nat) : Bool :=
  days <= specLimit

theorem agreeLimit : dayLimit = specLimit := by rfl

theorem agreeWithin (days : Nat) :
    within30 days = specWithin days := by
  unfold within30 specWithin
  rw [agreeLimit]

example : specWithin 30 = true := by decide
example : specWithin 31 = false := by decide

end JapanTaxLaw.MinisterOpinionThirtyDays
