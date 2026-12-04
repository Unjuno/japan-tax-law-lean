import JapanTaxLaw.TaxFinance

/-!
# ForeignResidentRedemptionTaxRefundArt17Para1Item1

相互主義非課税法施行令（昭和三十七年政令第二百二十七号）第十七条第一項第一号の
計算可能部分。

Pinned source: law `337CO0000000227`, revision
`337CO0000000227_20260401_508CO0000000083`, art. 17(1)(1), source snapshot under
`data/raw/337CO0000000227_20260401_508CO0000000083.law.json`.
Snapshot SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.
Normative id: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
Source location: `Article[17]/Paragraph[1]/Item[1]/Column[2]/Sentence[1]`.
Exact source clause is pinned in `data/TRANSCRIPTION_PINS/ForeignResidentRedemptionTaxRefundArt17Para1Item1.json`.
The modeled expression is: prorated withholding income tax minus 10% of the
prorated redemption gain. The art. 15(1) eligibility condition, legal meaning and
calculation of the ownership-period ratio, and the underlying withholding/gain
amounts are inputs and are not determined here. The expression is retained over exact
rational numbers; conversion to yen and statutory rounding are outside this slice.
-/

namespace JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

def applyOwnershipRatio (amount : Nat) (ownershipRatio : Rat) : Rat :=
  (amount : Rat) * ownershipRatio

def tenPercent (gain : Nat) (ownershipRatio : Rat) : Rat :=
  applyOwnershipRatio gain ownershipRatio * 10 / 100

def refundAmount (withheldTax : Nat) (redemptionGain : Nat)
    (ownershipRatio : Rat) : Rat :=
  applyOwnershipRatio withheldTax ownershipRatio - tenPercent redemptionGain ownershipRatio

example : refundAmount 1000 2000 1 = 800 := by decide
example : refundAmount 1000 2000 (1 / 2 : Rat) = 400 := by decide
example : refundAmount 1000 2000 0 = 0 := by decide
example : refundAmount 100 2000 1 = -100 := by decide

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
