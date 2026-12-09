/-!
# DiscountBondOwnershipRefund — 外国居住者等所得相互免除法施行令17条1項1号

Sources (pinned): law `337CO0000000227`, revision
`337CO0000000227_20260401_508CO0000000083` (2026-04-01).
Normative unit: `NORM|fe0ea01879b05abaf39acfcd891a21c202430972e229850e99b58a3c33101125`.
Exact formula fragment: 「当該償還差益に対する源泉徴収による所得税の額に
当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額から
期間対応差益…に百分の十の税率を乗じて計算した金額を控除した残額」

The model takes integer yen amounts and the ownership fraction as a numerator
and positive denominator. It stores the result as an exact numerator over a
denominator, so it does not invent a yen-rounding rule. Eligibility under Law
arts. 15 and 18, the ownership fraction, and positivity of its denominator are
caller-established. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.DiscountBondOwnershipRefund

/-- Exact amount encoded as `numerator / denominator`; no division or rounding
    is performed by this representation. -/
structure ExactAmount where
  numerator : Int
  denominator : Nat
  deriving DecidableEq, Repr

/-- A supplied ownership-period fraction. Its derivation and permitted range
    are established by the caller under the applicable referenced provisions;
    this encoding guarantees only that its denominator is positive. -/
structure OwnershipFraction where
  numerator : Nat
  denominator : Nat
  denominatorPositive : denominator > 0

/-- The statutory rate is exactly 10/100 = 1/10. -/
def statutoryRateNumerator : Nat := 10
def statutoryRateDenominator : Nat := 100

/-- Article 17(1)(1), represented exactly over `10 * ownershipDenominator`.
    The caller supplies the ownership-period ratio and an ordinary denominator
    greater than zero. Formula: (withheld × ownership − gain × ownership × 10%) . -/
def reducedRateRefund (withheldTax redemptionGain : Nat) (ownership : OwnershipFraction) : ExactAmount :=
  { numerator := Int.ofNat (10 * (withheldTax * ownership.numerator)) -
      Int.ofNat (redemptionGain * ownership.numerator)
    denominator := 10 * ownership.denominator }

/-- The “period corresponding gain” numerator before division by the ratio
    denominator, kept as an integer yen numerator. -/
def periodCorrespondingGainNumerator (redemptionGain : Nat) (ownership : OwnershipFraction) : Nat :=
  redemptionGain * ownership.numerator

theorem refund_subtracts_ten_percent_of_period_gain
    (withheldTax redemptionGain : Nat) (ownership : OwnershipFraction) :
    (reducedRateRefund withheldTax redemptionGain ownership).numerator =
      Int.ofNat (10 * (withheldTax * ownership.numerator)) -
        Int.ofNat (periodCorrespondingGainNumerator redemptionGain ownership) := by
  rfl

end JapanTaxLaw.DiscountBondOwnershipRefund
