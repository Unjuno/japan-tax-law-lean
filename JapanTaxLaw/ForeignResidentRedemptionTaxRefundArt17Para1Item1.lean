import JapanTaxLaw.TaxFinance

/-!
# ForeignResidentRedemptionTaxRefundArt17Para1Item1

相互主義非課税法（昭和三十七年法律第百四十四号）施行令（昭和三十七年政令第二百二十七号）
第十七条第一項第一号の計算可能部分。

Pinned source: law `337CO0000000227`, revision
`337CO0000000227_20260401_508CO0000000083`, art. 17(1)(1), source snapshot under
`data/raw/337CO0000000227_20260401_508CO0000000083.law.json`.
Snapshot SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.
Normative id: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
Source location: `Article[17]/Paragraph[1]/Item[1]/Column[2]/Sentence[1]`.
Exact source clause is pinned in `data/TRANSCRIPTION_PINS/ForeignResidentRedemptionTaxRefundArt17Para1Item1.json`.

The returned pair is an exact rational representation: prorated withholding tax minus
10% of prorated redemption gain, represented over the common denominator
`100 * ownershipRatioDenominator`. It is deliberately not rounded or clamped.
The art. 15(1) eligibility condition, legal meaning and derivation of the ownership
ratio, and underlying tax/gain inputs are caller-established and not decided here.
-/

namespace JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

structure OwnershipPeriodRatio where
  numerator : Nat
  denominator : Nat
  denominator_positive : 0 < denominator
  deriving Repr

/-- Unreduced exact rational value; the caller supplies a positive denominator. -/
structure ExactRational where
  numerator : Int
  denominator : Nat
  deriving DecidableEq, Repr

def refundAmount (withheldTax redemptionGain : Nat)
    (ownershipRatio : OwnershipPeriodRatio) : ExactRational :=
  { numerator :=
      ((withheldTax * ownershipRatio.numerator * 100 : Nat) : Int) -
        ((redemptionGain * ownershipRatio.numerator * 10 : Nat) : Int)
    denominator := ownershipRatio.denominator * 100 }

theorem refundAmount_denominator_positive (withheldTax redemptionGain : Nat)
    (ownershipRatio : OwnershipPeriodRatio) :
    0 < (refundAmount withheldTax redemptionGain ownershipRatio).denominator := by
  change 0 < ownershipRatio.denominator * 100
  exact Nat.mul_pos ownershipRatio.denominator_positive (by decide)

example : refundAmount 1000 2000 ⟨1, 1, by decide⟩ = ⟨80000, 100⟩ := by decide
example : refundAmount 1000 2000 ⟨1, 2, by decide⟩ = ⟨80000, 200⟩ := by decide
example : refundAmount 1000 2000 ⟨0, 2, by decide⟩ = ⟨0, 200⟩ := by decide
example : refundAmount 100 2000 ⟨1, 1, by decide⟩ = ⟨-10000, 100⟩ := by decide

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
