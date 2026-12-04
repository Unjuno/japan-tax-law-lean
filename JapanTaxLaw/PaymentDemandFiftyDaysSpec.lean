import JapanTaxLaw.PaymentDemandFiftyDays

/-
# PaymentDemandFiftyDaysSpec — law 334AC0000000147 art.32 の独立定式

Pinned: law 334AC0000000147, Article 32; needle 「…五十日以内に発する」.

Independent restatement: the demand must issue no later than fifty days after
the payment due date. Agreement is a separate bridge.
-/

namespace JapanTaxLaw.PaymentDemandFiftyDays

/-- 独立定式: 五十 = 50。 -/
def specLimit : Nat := 50

/-- 独立定式: days <= 50。 -/
def specWithin (days : Nat) : Bool :=
  days <= specLimit

theorem agreeLimit : dayLimit = specLimit := by rfl

theorem agreeWithin (days : Nat) :
    within50 days = specWithin days := by
  unfold within50 specWithin
  rw [agreeLimit]

example : specWithin 50 = true := by decide
example : specWithin 51 = false := by decide

end JapanTaxLaw.PaymentDemandFiftyDays
