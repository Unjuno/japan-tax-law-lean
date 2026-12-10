import JapanTaxLaw.PetroleumGasRefundAmountSpec

/-! Kernel-decided boundary examples for 石油ガス税法施行令 art.12(3)(1). -/
namespace JapanTaxLaw.PetroleumGasRefundAmount

example : refundAmount 100 50 1000 (by decide) = 4000 := by decide
example : refundAmount 100 50 5000 (by decide) = 0 := by decide
example : refundAmount 0 50 0 (by decide) = 0 := by decide
example : specRefund 100 50 1000 (by decide) = 4000 := by decide
example : specRefund 100 50 5000 (by decide) = 0 := by decide
example : specRefund 100 50 1000 (by decide) = refundAmount 100 50 1000 (by decide) :=
  agreeRefund 100 50 1000 (by decide)
example : refundAmount 100 50 1000 (by decide) ≤ 100 * 50 :=
  neverExceedsGross 100 50 1000 (by decide)
example : refundAmount 100 50 5000 (by decide) = 0 := zeroWhenCreditEqualsGross 100 50 5000 rfl
example : refundAmount 100 50 1000 (by decide) ≤ refundAmount 200 50 1000 (by decide) :=
  monotoneInWeight 100 200 50 1000 (by decide) (by decide) (by decide)
example : ¬ 6000 ≤ 100 * 50 := by decide

end JapanTaxLaw.PetroleumGasRefundAmount
