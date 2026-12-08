import JapanTaxLaw.PetroleumGasPartialRefund

/-! Independent numerator restatement for the partial-receivable refund slice. -/

namespace JapanTaxLaw.PetroleumGasPartialRefund

def specPartialRefund (weight rate : Nat) (sales : SalesFraction) : ExactAmount :=
  { numerator := (sales.unrecoveredSales * weight) * rate
    denominator := sales.totalSales }

theorem implementation_matches_spec (weight rate : Nat) (sales : SalesFraction) :
    partialRefund weight rate sales = specPartialRefund weight rate sales := by
  simp [partialRefund, specPartialRefund, Nat.mul_assoc]

end JapanTaxLaw.PetroleumGasPartialRefund
