import JapanTaxLaw.TaxCreditAmount1ExceedsAmount2

/-
# TaxCreditAmount1ExceedsAmount2Spec — independent spec for 第二条（第一号金額が第二号金額を超える場合に限る）

Pinned source:
  Law id: 422CO0000000067
  Revision: 422CO0000000067_20260731_508CO0000000101
  原文逐語: 「措置法第五十九条の二第一項（同項第一号に掲げる金額が同項第二号に掲げる金額を超える場合に限る。）の規定」
  Normative unit: NORM|eeb5dcb6bb14e3f3317e72acebc60e8c634969ccd436e80e02bc176b1f711ca3

No implementation definition appears inside the spec formula; this module
carries no statutory numeral. The universal `agree_amount_order` is the ONLY
bridge, kernel-reduced by definitional equality (axiom-free).

Not modelled: the substantive tax-credit rule of 措置法第五十九条の二.
-/

namespace JapanTaxLaw.TaxCreditAmount1ExceedsAmount2

/-- 独立仕様: amount2 < amount1（strict order, reversed comparison form）。 -/
def specApplies (amount1 amount2 : Nat) : Bool :=
  decide (amount2 < amount1)

theorem agree_amount_order (amount1 amount2 : Nat) :
    applies amount1 amount2 = specApplies amount1 amount2 := by
  unfold applies specApplies
  rfl

example : specApplies 6 5 = true := by decide
example : specApplies 5 5 = false := by decide

end JapanTaxLaw.TaxCreditAmount1ExceedsAmount2
