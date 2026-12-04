import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

/-! Independent direct-formula specification for law `337CO0000000227`, revision
`337CO0000000227_20260401_508CO0000000083`, art. 17(1)(1),
normative id `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
Pinned snapshot SHA-256:
`3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.
Source location: `Article[17]/Paragraph[1]/Item[1]/Column[2]/Sentence[1]`.
Exact source clause is pinned in
`data/TRANSCRIPTION_PINS/ForeignResidentRedemptionTaxRefundArt17Para1Item1.json`.
This independent expression uses only the source-level algebra and does not call
implementation definitions. Yen conversion and rounding remain outside the slice. -/

namespace JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

def specRatioAmount (amount : Nat) (ownershipRatio : Rat) : Rat :=
  (amount : Rat) * ownershipRatio

def specTenPercentOfGain (gain : Nat) (ownershipRatio : Rat) : Rat :=
  specRatioAmount gain ownershipRatio * (10 : Rat) / 100

def specRefundAmount (withheldTax : Nat) (redemptionGain : Nat)
    (ownershipRatio : Rat) : Rat :=
  specRatioAmount withheldTax ownershipRatio -
    specTenPercentOfGain redemptionGain ownershipRatio

example : specRefundAmount 1000 2000 1 = 800 := by decide
example : specRefundAmount 1000 2000 (1 / 2 : Rat) = 400 := by decide

theorem implementation_agrees_with_spec (withheldTax redemptionGain : Nat) (ownershipRatio : Rat) :
    refundAmount withheldTax redemptionGain ownershipRatio =
      specRefundAmount withheldTax redemptionGain ownershipRatio := by
  rfl

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
