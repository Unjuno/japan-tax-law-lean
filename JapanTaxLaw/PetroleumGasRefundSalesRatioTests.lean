import JapanTaxLaw.PetroleumGasRefundSalesRatioSpec
import JapanTaxLaw.ForeignCorpRedemptionTaxCredit

/-! Boundary examples and a bounded cross-law arithmetic cross-check. The
foreign redemption helper floors Nat division; agreement is asserted only when
the result is integral, and the rational representation here does not claim a
general rounding equivalence. -/
namespace JapanTaxLaw.PetroleumGasRefundSalesRatio

example : (amount 0 10 5 7 (by decide)).numerator = 0 := by decide
example : (amount 1 2 100 50 (by decide)).numerator = 5000 := by decide
example : (amount 1 2 100 50 (by decide)).denominator = 2 := by decide
example : (amount 2 2 100 50 (by decide)).numerator = 10000 := by decide
example : (amount 2 2 100 50 (by decide)).denominator = 2 := by decide
example :
    specAmount 1 2 100 50 (by decide) = amount 1 2 100 50 (by decide) :=
  agrees 1 2 100 50 (by decide)
example :
    (amount 1 2 100 50 (by decide)).numerator ≤ 100 * 50 * 2 :=
  bounded_by_full_weight 1 2 100 50 (by decide) (by decide)

-- Cross-law: at this exactly divisible input, the exact rational result equals
-- ForeignCorpRedemptionTaxCredit.applyRatio's integer result.
example :
    (amount 1 2 100 50 (by decide)).numerator /
      (amount 1 2 100 50 (by decide)).denominator =
    JapanTaxLaw.ForeignCorpRedemptionTaxCredit.applyRatio (100 * 50) 1 2 := by decide

end JapanTaxLaw.PetroleumGasRefundSalesRatio
