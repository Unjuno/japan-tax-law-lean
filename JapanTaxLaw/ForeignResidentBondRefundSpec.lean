import JapanTaxLaw.ForeignResidentBondRefund

/-! # ForeignResidentBondRefundSpec

Law 337CO0000000227, revision 337CO0000000227_20260401_508CO0000000083,
art. 17(1)(1), source column 2.

Normative ID: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.

This provision fixes the rate at ten percent. The implementation it is related
to is a general-maximum-rate calculation from a different law. This spec keeps
the ten-percent rate explicit and proves only the arithmetic correspondence;
it does not conflate the legal sources or resolve the queue's UNRESOLVED status.
-/

namespace JapanTaxLaw.ForeignResidentBondRefund

open JapanTaxLaw.ForeignCorpRedemptionTaxCredit

/-- Independent form: subtract ten percent of the holding-period-adjusted gain. -/
def specRefund (withheldTax redemptionGain heldNum heldDen : Nat) : Nat :=
  (if heldDen = 0 then 0 else withheldTax * heldNum / heldDen) -
    ((if heldDen = 0 then 0 else redemptionGain * heldNum / heldDen) * 10 / 100)

/-- Arithmetic correspondence to the general rate-parameterized implementation,
restricted to the fixed rate appearing in the pinned ordinance sentence. -/
theorem related_model_agrees (withheldTax redemptionGain heldNum heldDen : Nat) :
    refund withheldTax redemptionGain heldNum heldDen =
      specRefund withheldTax redemptionGain heldNum heldDen := by
  unfold refund credit limitedTax applyRatio specRefund
  by_cases h : heldDen = 0
  · simp [h]
  · simp [h]

example : specRefund 1000 500 1 2 = 475 := by decide
example : specRefund 1000 500 2 2 = 950 := by decide
example : specRefund 1000 500 0 2 = 0 := by decide
example : specRefund 1000 500 1 0 = 0 := by decide
example : specRefund 100 2000 1 2 = 0 := by decide

end JapanTaxLaw.ForeignResidentBondRefund
