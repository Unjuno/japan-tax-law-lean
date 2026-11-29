import JapanTaxLaw.AmountDifferenceSpec

/-! Regression tests — independent max-min spec, symmetry, partition. -/

namespace JapanTaxLaw.AmountDifference

example : difference 500 485 = 15 := by decide
example : difference 500 485 = specDifference 500 485 := difference_agrees 500 485
example : difference 485 500 = difference 500 485 := difference_symmetric 485 500
example : difference 500 500 = 0 := difference_self 500
example : difference 10 3 = 10 - 3 ∨ difference 10 3 = 3 - 10 := difference_partition 10 3

end JapanTaxLaw.AmountDifference
