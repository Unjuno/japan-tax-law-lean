import JapanTaxLaw.TaxAccountantDisqualificationThreeYears

/-
# TaxAccountantDisqualificationThreeYearsSpec — 税理士法 10 の独立定式

Pinned: law 326AC1000000237, Article 10; needle 「…情状により三年以内の期間を
定めて税理士試験を受けることができない…」.

Independent restatement: the disqualification period may not exceed three
years. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.TaxAccountantDisqualificationThreeYears

/-- 独立定式: 三 = 3。 -/
def specLimit : Nat := 3

/-- 独立定式: years <= 3。 -/
def specWithin (years : Nat) : Bool :=
  years <= specLimit

theorem agreeLimit : yearLimit = specLimit := by rfl

theorem agreeWithin (years : Nat) :
    withinLimit years = specWithin years := by
  unfold withinLimit specWithin
  rw [agreeLimit]

example : specWithin 3 = true := by decide
example : specWithin 4 = false := by decide

end JapanTaxLaw.TaxAccountantDisqualificationThreeYears
