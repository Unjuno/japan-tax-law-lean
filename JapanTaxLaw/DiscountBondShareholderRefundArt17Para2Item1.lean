/-!
# DiscountBondShareholderRefundArt17Para2Item1 — 外国居住者等所得相互免除法施行令17条2項1号

Source pin:
  Law id: 337CO0000000227
  Revision: 337CO0000000227_20260401_508CO0000000083
  Raw snapshot: data/raw/337CO0000000227_20260401_508CO0000000083.law.json
  SHA-256: 3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f
  Normative unit: NORM|bc1fb2521cda4cadd7f707a4ec31354a1f83d8ccc219e4502cb5cc0aae0fe26f
  Source path: LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#2/Item#1/ItemSentence/Column#2/Sentence#1

Pinned formula in Article 17(2)(1): allocate total withholding tax to the
shareholder-target redemption gain by the share of total redemption gain,
multiply by the foreign corporation's ownership-period fraction, then subtract
10% of the period-adjusted shareholder-target gain.

The result is represented as an exact signed numerator/positive denominator.
No rounding is introduced. Total redemption gain, withholding tax, the
shareholder-target gain, and the ownership-period fraction are caller-established.
Eligibility under the referenced Act, derivation of those inputs, application
procedure and legal correctness are not modelled.
-/

namespace JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1

structure ExactAmount where
  numerator : Int
  denominator : Nat
  denominatorPositive : 0 < denominator
  deriving DecidableEq, Repr

theorem ExactAmount.ext {left right : ExactAmount}
    (hNumerator : left.numerator = right.numerator)
    (hDenominator : left.denominator = right.denominator) : left = right := by
  cases left with
  | mk ln ld lp =>
    cases right with
    | mk rn rd rp =>
      simp_all

def tenPercentDenominator : Nat := 10

/-- Exact amount over common denominator `10 * totalGain * periodDenominator`.
    The two numerator terms are the allocated withholding tax and the 10%
    deduction on period-adjusted shareholder-target gain. -/
def refundAmount (withheldTax totalGain shareholderGain periodNumerator periodDenominator : Nat)
    (totalGainPositive : 0 < totalGain) (periodDenominatorPositive : 0 < periodDenominator) : ExactAmount :=
  { numerator := Int.ofNat (tenPercentDenominator * withheldTax * shareholderGain * periodNumerator) -
      Int.ofNat (shareholderGain * periodNumerator * totalGain)
    denominator := tenPercentDenominator * totalGain * periodDenominator
    denominatorPositive := Nat.mul_pos (Nat.mul_pos (by decide) totalGainPositive) periodDenominatorPositive }

theorem refundAmount_numerator (withheldTax totalGain shareholderGain periodNumerator periodDenominator : Nat)
    (hTotal : 0 < totalGain) (hPeriod : 0 < periodDenominator) :
    (refundAmount withheldTax totalGain shareholderGain periodNumerator periodDenominator hTotal hPeriod).numerator =
      Int.ofNat (10 * withheldTax * shareholderGain * periodNumerator) -
        Int.ofNat (shareholderGain * periodNumerator * totalGain) := rfl

end JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1
