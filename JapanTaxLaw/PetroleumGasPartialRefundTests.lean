import JapanTaxLaw.PetroleumGasPartialRefundSpec

/-! Exact kernel examples for the fractional partial-refund computation. -/
namespace JapanTaxLaw.PetroleumGasPartialRefund

example : partialRefundAmount 100 25 8 10 = { numerator := 2000, denominator := 100 } := by decide
example : partialRefundAmount 100 100 8 10 = { numerator := 8000, denominator := 100 } := by decide
example : partialRefundAmount 100 0 8 10 = { numerator := 0, denominator := 100 } := by decide
example : partialRefundAmount 100 25 0 10 = { numerator := 0, denominator := 100 } := by decide
example : partialRefundAmount 3 1 1 1 = { numerator := 1, denominator := 3 } := by decide
example : 0 < (partialRefundAmount 3 1 1 1).denominator :=
  denominator_positive 3 1 1 1 (by decide)
example : specPartialRefundAmount 100 25 8 10 = { numerator := 2000, denominator := 100 } := by decide
example : specPartialRefundAmount 100 25 8 10 = partialRefundAmount 100 25 8 10 :=
  agreePartialRefundAmount 100 25 8 10

end JapanTaxLaw.PetroleumGasPartialRefund
