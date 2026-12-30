import JapanTaxLaw.DiscountBondRefundResidualSpec

/-! Exact-rational boundaries; no rounding or nonnegative clamp is inferred. -/
namespace JapanTaxLaw.DiscountBondRefundResidual

example : refundResidualNumerator 20 10 1 = 190 := by decide
example : refundResidualDenominator 2 = 20 := by decide
example : refundResidualNumerator 20 10 2 = 380 := by decide
example : refundResidualNumerator 10 10 3 = 270 := by decide
example : refundResidualNumerator 1 20 1 = -10 := by decide
example : specRefundResidualNumerator 20 10 2 = 380 := by decide
example : refundResidualNumerator 21 7 3 = specRefundResidualNumerator 21 7 3 :=
  agreeRefundResidualNumerator 21 7 3
example : refundResidualDenominator 15 = specRefundResidualDenominator 15 :=
  agreeRefundResidualDenominator 15
example : 0 < refundResidualDenominator 1 := denominator_positive 1 (by omega)

end JapanTaxLaw.DiscountBondRefundResidual
