import JapanTaxLaw.UncollectedGasWeightTaxSpec

/-!
# UncollectedGasWeightTaxTests — kernel-decided checks

Pinned: law 341CO0000000005 / art.12(3)(ii).
Coverage: ratio floor, tax-rate floor, zero denominators, saturation of
floor division, impl/spec agreement at representative inputs.
-/

namespace JapanTaxLaw.UncollectedGasWeightTax

example : proratedWeight 100 1 2 = 50 := by decide
example : proratedWeight 101 1 2 = 50 := by decide
example : proratedWeight 100 2 2 = 100 := by decide
example : proratedWeight 100 1 0 = 0 := by decide
example : taxAmount 100 1 2 5 100 = 2 := by decide
example : taxAmount 100 1 2 1 2 = 25 := by decide
example : taxAmount 101 1 2 1 2 = 25 := by decide
example : taxAmount 100 1 0 1 2 = 0 := by decide
example : taxAmount 100 1 2 1 0 = 0 := by decide

example : taxAmount 100 1 2 5 100 = specTax 100 1 2 5 100 := by decide
example : taxAmount 101 3 7 7 1000 = specTax 101 3 7 7 1000 := by decide
example : taxAmount 100 1 0 1 2 = specTax 100 1 0 1 2 := by decide

end JapanTaxLaw.UncollectedGasWeightTax
