import JapanTaxLaw.MiscRevenueIncorporationTwoMonths

/-
# MiscRevenueIncorporationTwoMonthsSpec — law 329CO0000000051 art.23 の独立定式

Pinned: law 329CO0000000051, Article 23; needle 「…二月以内に…歳入に組み入れる」.

Independent restatement: incorporation must occur within two months of the
month-end. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.MiscRevenueIncorporationTwoMonths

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

end JapanTaxLaw.MiscRevenueIncorporationTwoMonths
