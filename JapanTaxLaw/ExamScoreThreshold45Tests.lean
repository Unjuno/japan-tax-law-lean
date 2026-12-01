import JapanTaxLaw.ExamScoreThreshold45Spec

/-! Kernel-decided boundary examples for the 45% threshold. -/
namespace JapanTaxLaw.ExamScoreThreshold45

example : atLeast45Percent 100 45 := by decide
example : ¬ atLeast45Percent 100 44 := by decide
example : atLeast45Percent 200 90 := by decide
example : ¬ atLeast45Percent 200 89 := by decide
example : atLeast45Percent 0 0 := by decide
example : specAtLeast45Percent 100 45 := by decide
example : specAtLeast45Percent 200 90 ↔ atLeast45Percent 200 90 := agreeAtLeast45Percent 200 90
example : specAtLeast45Percent 200 89 ↔ atLeast45Percent 200 89 := agreeAtLeast45Percent 200 89


example : decide (atLeast45Percent 100 45) = true := by decide
example : decide (atLeast45Percent 100 44) = false := by decide
example : decide (atLeast45Percent 200 90) = true := by decide
example : decide (atLeast45Percent 200 89) = false := by decide
example : decide (atLeast45Percent 0 0) = true := by decide
end JapanTaxLaw.ExamScoreThreshold45
