import JapanTaxLaw.PetroleumGasPartialRefund

/-! Independent ordering of the statutory ratio, weight, and rate product. -/
namespace JapanTaxLaw.PetroleumGasPartialRefund

def specPartialRefundAmount
    (totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate : Nat) : ExactYen :=
  { numerator := taxRate * (unreceivedGasWeight * unreceivedSalePrice)
    denominator := totalSalePrice }

theorem agreePartialRefundAmount
    (totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate : Nat) :
    specPartialRefundAmount totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate =
      partialRefundAmount totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate := by
  simp [specPartialRefundAmount, partialRefundAmount, Nat.mul_comm, Nat.mul_left_comm]

end JapanTaxLaw.PetroleumGasPartialRefund
