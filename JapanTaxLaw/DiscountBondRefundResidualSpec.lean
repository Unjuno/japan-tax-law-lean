import JapanTaxLaw.DiscountBondRefundResidual

/-! Independent exact-rational specification, factored by ownership ratio. -/
namespace JapanTaxLaw.DiscountBondRefundResidual

def specRefundResidualNumerator (withholdingTax redemptionGain ownershipNumerator : Nat) : Int :=
  Int.ofNat (ownershipNumerator * (withholdingTax * 10)) -
    Int.ofNat (ownershipNumerator * redemptionGain)

def specRefundResidualDenominator (ownershipDenominator : Nat) : Nat :=
  10 * ownershipDenominator

theorem agreeRefundResidualNumerator (withholdingTax redemptionGain ownershipNumerator : Nat) :
    refundResidualNumerator withholdingTax redemptionGain ownershipNumerator =
      specRefundResidualNumerator withholdingTax redemptionGain ownershipNumerator := by
  simp [refundResidualNumerator, specRefundResidualNumerator, Nat.mul_comm,
    Nat.mul_left_comm, Nat.mul_assoc]

theorem agreeRefundResidualDenominator (ownershipDenominator : Nat) :
    refundResidualDenominator ownershipDenominator =
      specRefundResidualDenominator ownershipDenominator := by
  simp [refundResidualDenominator, specRefundResidualDenominator, Nat.mul_comm]

end JapanTaxLaw.DiscountBondRefundResidual
