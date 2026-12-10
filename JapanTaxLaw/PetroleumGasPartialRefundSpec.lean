import JapanTaxLaw.PetroleumGasPartialRefund

/-! Independent numerator restatement for the partial-receivable refund slice. -/

namespace JapanTaxLaw.PetroleumGasPartialRefund

def specPartialRefund (weight : Nat) (rate : ExactTaxRate) (sales : SalesFraction) : ExactAmount :=
  { numerator := (sales.unrecoveredSales * weight) * rate.numerator
    denominator := sales.totalSales * rate.denominator }

theorem implementation_matches_spec (weight : Nat) (rate : ExactTaxRate) (sales : SalesFraction) :
    partialRefund weight rate sales = specPartialRefund weight rate sales := by
  simp [partialRefund, specPartialRefund, Nat.mul_assoc]

end JapanTaxLaw.PetroleumGasPartialRefund
