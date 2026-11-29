import JapanTaxLaw.SequentialPrioritySpec

/-! Regression tests — priority order, independent spec, budget bound. -/

namespace JapanTaxLaw.SequentialPriority

example : exhaust 100 [30, 50, 40] = [30, 50, 20] := by decide
example : exhaust 100 [30, 50, 40] = specExhaust 100 [30, 50, 40] := exhaust_agrees 100 [30, 50, 40]
example : sumAmounts (exhaust 100 [30, 50, 40]) ≤ 100 := exhaust_sum_le 100 [30, 50, 40]
example : exhaust 0 [1, 2, 3] = [0, 0, 0] := exhaust_zero [1, 2, 3]

end JapanTaxLaw.SequentialPriority
