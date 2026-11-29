import JapanTaxLaw.LocalGrantReviewThirtyDays

/-
# LocalGrantReviewThirtyDaysSpec — 地方交付税法 18(1) の独立定式

Pinned: law 325AC0000000211, Article 18 Paragraph 1; needle 「…三十日以内に
これを審査して…」.

Independent restatement: the review must occur no later than thirty days after
the application. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.LocalGrantReviewThirtyDays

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

end JapanTaxLaw.LocalGrantReviewThirtyDays
