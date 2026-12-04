import JapanTaxLaw.ForeignCorpRedemptionTaxCredit

/-!
# ForeignResidentBondRefund — law 337CO0000000227 art.17(1)(1)

Pinned in `data/TRANSCRIPTION_PINS/ForeignResidentBondRefund.json`.
The fixed statutory rate is 10%. The holding-period ratio and monetary inputs
are supplied by the caller; this module models only the arithmetic slice.
The queue's source unit remains UNRESOLVED pending decomposition and evidence.
-/

namespace JapanTaxLaw.ForeignResidentBondRefund

open JapanTaxLaw.ForeignCorpRedemptionTaxCredit

/-- Refund residual for the pinned ten-percent slice, reusing the shared
arithmetic implementation whose percentage is fixed here by the source. -/
def refund (withheldTax redemptionGain heldNum heldDen : Nat) : Nat :=
  credit withheldTax redemptionGain heldNum heldDen 10

example : refund 1000 500 1 2 = 475 := by decide
example : refund 1000 500 2 2 = 950 := by decide
example : refund 1000 500 0 2 = 0 := by decide
example : refund 1000 500 1 0 = 0 := by decide

end JapanTaxLaw.ForeignResidentBondRefund
