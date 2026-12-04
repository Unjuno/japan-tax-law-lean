import JapanTaxLaw.PetroleumGasRefundSalesRatio

/-! Independent specification — law `341CO0000000005`, revision
`341CO0000000005_20250401_507CO0000000006`, art. 12(3)(2). Multiply the statutory ratio into the weight
first, then apply the rate. The implementation multiplies sales, weight, and
rate before attaching the common denominator. -/
namespace JapanTaxLaw.PetroleumGasRefundSalesRatio

def specAmount (uncollectedSales totalSales uncollectedWeight rate : Nat)
    (_hTotalSales : 0 < totalSales) : ExactAmount :=
  ⟨uncollectedSales * (rate * uncollectedWeight), totalSales⟩

theorem agrees (uncollectedSales totalSales uncollectedWeight rate : Nat)
    (hTotalSales : 0 < totalSales) :
    specAmount uncollectedSales totalSales uncollectedWeight rate hTotalSales =
      amount uncollectedSales totalSales uncollectedWeight rate hTotalSales := by
  apply Prod.ext
  · exact congrArg (fun x => uncollectedSales * x) (Nat.mul_comm rate uncollectedWeight)
  · rfl

end JapanTaxLaw.PetroleumGasRefundSalesRatio
