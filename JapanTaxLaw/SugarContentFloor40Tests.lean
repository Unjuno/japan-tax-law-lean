import JapanTaxLaw.SugarContentFloor40Spec

/-! Kernel-decided boundary examples for the 40% sugar floor. -/
namespace JapanTaxLaw.SugarContentFloor40

example : atLeast40Percent 100 40 := by decide
example : ¬ atLeast40Percent 100 39 := by decide
example : atLeast40Percent 200 80 := by decide
example : ¬ atLeast40Percent 200 79 := by decide
example : atLeast40Percent 0 0 := by decide
example : specAtLeast40Percent 100 40 := by decide
example : specAtLeast40Percent 200 80 ↔ atLeast40Percent 200 80 := agreeAtLeast40Percent 200 80
example : specAtLeast40Percent 200 79 ↔ atLeast40Percent 200 79 := agreeAtLeast40Percent 200 79

-- Equality-form examples: genuine boundary categories for the evidence gate
-- (statutory spec literals are 2 and 5).
example : decide (atLeast40Percent 5 2) = true := by decide
example : decide (atLeast40Percent 5 1) = false := by decide
example : decide (atLeast40Percent 5 3) = true := by decide
example : decide (atLeast40Percent 10 4) = true := by decide
example : decide (atLeast40Percent 10 6) = true := by decide
example : decide (atLeast40Percent 0 0) = true := by decide

end JapanTaxLaw.SugarContentFloor40
