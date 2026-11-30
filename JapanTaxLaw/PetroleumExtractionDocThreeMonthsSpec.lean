import JapanTaxLaw.PetroleumExtractionDocThreeMonths

/-
# PetroleumExtractionDocThreeMonthsSpec — law 353AC0000000025 art.12 の独立定式

Pinned: law 353AC0000000025, Article 12; needle 「…提出期限から三月以内に
提出することを予定している…」.

Independent restatement: the planned submission must be within three months
of the filing deadline. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.PetroleumExtractionDocThreeMonths

/-- 独立定式: 三 = 3。 -/
def specLimit : Nat := 3

/-- 独立定式: months <= 3。 -/
def specWithin (months : Nat) : Bool :=
  months <= specLimit

theorem agreeLimit : monthLimit = specLimit := by rfl

theorem agreeWithin (months : Nat) :
    within3 months = specWithin months := by
  unfold within3 specWithin
  rw [agreeLimit]

example : specWithin 3 = true := by decide
example : specWithin 4 = false := by decide

end JapanTaxLaw.PetroleumExtractionDocThreeMonths
