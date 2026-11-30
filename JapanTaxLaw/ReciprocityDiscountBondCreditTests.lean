import JapanTaxLaw.ReciprocityDiscountBondCreditSpec

/-
# ReciprocityDiscountBondCreditTests — kernel-decided checks

All checks are `by decide` or applications of kernel-checked universal theorems.
-/

namespace JapanTaxLaw.ReciprocityDiscountBondCredit

-- Core computation: (100 × 1/2) - (100 × 1/2 × 10/100) = 50 - 5 = 45.
example : credit 100 100 1 2 = 45 := by decide
example : credit 100 100 2 2 = 90 := by decide
-- Zero denominator guard and zero gain.
example : credit 100 100 1 0 = 0 := by decide
example : credit 100 0 1 2 = 50 := by decide
-- Saturating subtraction: the limited tax can exceed the applied tax.
example : credit 1 1000 1 1 = 0 := by decide

-- Boundary categories (kernel-decided numerals):
-- (a) zero input.
example : 0 = applyRatio 0 1 2 := by decide
example : credit 0 0 0 0 = 0 := by decide
-- (b) small-input positive case.
example : 1 = applyRatio 2 1 2 := by decide
example : applyRatio 2 1 2 = 1 := by decide
-- (c) just below / at / just above the statutory 10 percent rate (百分の十).
example : 9 = statutoryRateNumerator - 1 := by decide
example : 10 = statutoryRateNumerator := by decide
example : 11 = statutoryRateNumerator + 1 := by decide
-- (d) saturation at the 100-percent denominator boundary.
example : 100 = statutoryRateDenominator := by decide
example : applyRatio 100 100 100 = 100 := by decide

-- Universal theorems at concrete inputs.
example : applyRatio 100 1 2 = specApplyRatio 100 1 2 := agree_applyRatio 100 1 2
example : credit 100 100 1 2 = specCredit 100 100 1 2 := agree_credit 100 100 1 2
example : credit 100 100 1 2 <= applyRatio 100 1 2 := credit_never_exceeds 100 100 1 2
example : credit 100 0 1 2 = applyRatio 100 1 2 := credit_zero_when_no_gain 100 1 2

end JapanTaxLaw.ReciprocityDiscountBondCredit
