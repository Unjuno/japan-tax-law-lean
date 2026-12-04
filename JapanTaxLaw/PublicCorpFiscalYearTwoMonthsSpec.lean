import JapanTaxLaw.PublicCorpFiscalYearTwoMonths

/-
# PublicCorpFiscalYearTwoMonthsSpec — law 363CO0000000360 art.3 の独立定式

Pinned: law 363CO0000000360, Article 3; needle 「…二月以内に、会計年度等を
定めて…届け出なければならない」.

Independent restatement: the fiscal-year notice must be filed within two months
of business commencement. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.PublicCorpFiscalYearTwoMonths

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

end JapanTaxLaw.PublicCorpFiscalYearTwoMonths
