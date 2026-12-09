import JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1

/-! Independent restatement: allocate first, apply the ownership fraction,
then express the 10% reduction over the same common denominator. -/

namespace JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1

def specRefundAmount (withheldTax totalGain shareholderGain periodNumerator periodDenominator : Nat)
    (hTotal : 0 < totalGain) (hPeriod : 0 < periodDenominator)
    (_hPeriodFraction : periodNumerator ≤ periodDenominator) : ExactAmount :=
  { numerator := Int.ofNat ((withheldTax * shareholderGain) * (10 * periodNumerator)) -
      Int.ofNat ((shareholderGain * periodNumerator) * totalGain)
    denominator := (10 * totalGain) * periodDenominator
    denominatorPositive := Nat.mul_pos (Nat.mul_pos (by decide) hTotal) hPeriod }

theorem implementation_matches_spec (withheldTax totalGain shareholderGain periodNumerator periodDenominator : Nat)
    (hTotal : 0 < totalGain) (hPeriod : 0 < periodDenominator)
    (hPeriodFraction : periodNumerator ≤ periodDenominator) :
    refundAmount withheldTax totalGain shareholderGain periodNumerator periodDenominator
      hTotal hPeriod hPeriodFraction =
      specRefundAmount withheldTax totalGain shareholderGain periodNumerator periodDenominator
        hTotal hPeriod hPeriodFraction := by
  apply ExactAmount.ext
  · simp [refundAmount, specRefundAmount, tenPercentDenominator,
      Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  · rfl

end JapanTaxLaw.DiscountBondShareholderRefundArt17Para2Item1
