import JapanTaxLaw.TaxFinance

/-!
# DiscountBondRefundResidual — foreign-resident income tax refund, Cabinet Order art.17(1)(1)

Exact rational residual before the rounding rules separately applied by art.17(6).
The ownership-period ratio is supplied as numerator/denominator.
-/
namespace JapanTaxLaw.DiscountBondRefundResidual

/-- Numerator of withholding tax prorated by the ownership period, minus ten
percent of the redemption gain prorated by the same ownership period.
Both terms are expressed over `ownershipDenominator * 10`. -/
def refundResidualNumerator (withholdingTax redemptionGain ownershipNumerator : Nat) : Int :=
  Int.ofNat (withholdingTax * ownershipNumerator * 10) -
    Int.ofNat (redemptionGain * ownershipNumerator)

/-- Common denominator for the exact residual; callers establish a positive
ownership-period denominator. -/
def refundResidualDenominator (ownershipDenominator : Nat) : Nat :=
  ownershipDenominator * 10

theorem denominator_positive (ownershipDenominator : Nat)
    (h : 0 < ownershipDenominator) : 0 < refundResidualDenominator ownershipDenominator := by
  unfold refundResidualDenominator
  omega

end JapanTaxLaw.DiscountBondRefundResidual
