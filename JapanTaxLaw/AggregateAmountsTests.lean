import JapanTaxLaw.AggregateAmountsSpec

/-! Regression tests — append, scaling, monotonicity, independent foldr spec. -/

namespace JapanTaxLaw.AggregateAmounts

example : total [100, 200, 300] = 600 := by decide
example : total ([1, 2] ++ [3, 4]) = total [1, 2] + total [3, 4] := total_append [1, 2] [3, 4]
example : total ([1, 2, 3].map (fun x => x * 5)) = total [1, 2, 3] * 5 := total_scaled 5 [1, 2, 3]
example : total [1, 2] = specTotal [1, 2] := total_agrees [1, 2]

end JapanTaxLaw.AggregateAmounts
