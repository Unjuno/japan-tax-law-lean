import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

/-! Independent direct-formula specification for law `337CO0000000227`, revision
`337CO0000000227_20260401_508CO0000000083`, art. 17(1)(1), normative id
`NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
Source location: `Article[17]/Paragraph[1]/Item[1]/Column[2]/Sentence[1]`.
Pinned snapshot SHA-256:
`3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.
Exact source clause is pinned in
`data/TRANSCRIPTION_PINS/ForeignResidentRedemptionTaxRefundArt17Para1Item1.json`.
The spec independently encodes the exact common-denominator fraction; it neither
rounds nor clamps the result. -/

namespace JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

def specRefundAmount (withheldTax redemptionGain : Nat)
    (ownershipRatio : OwnershipPeriodRatio) : ExactRational :=
  { numerator :=
      ((withheldTax * ownershipRatio.numerator * 100 : Nat) : Int) -
        ((redemptionGain * ownershipRatio.numerator * 10 : Nat) : Int)
    denominator := ownershipRatio.denominator * 100 }

example : specRefundAmount 1000 2000 ⟨1, 1, by decide⟩ = ⟨80000, 100⟩ := by decide
example : specRefundAmount 1000 2000 ⟨1, 2, by decide⟩ = ⟨80000, 200⟩ := by decide

theorem implementation_agrees_with_spec (withheldTax redemptionGain : Nat)
    (ownershipRatio : OwnershipPeriodRatio) :
    refundAmount withheldTax redemptionGain ownershipRatio =
      specRefundAmount withheldTax redemptionGain ownershipRatio := by
  rfl

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
