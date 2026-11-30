import JapanTaxLaw.DeadlineSpec

/-! Regression tests — deadline boundary and complement. -/

namespace JapanTaxLaw.Deadline

example : within 2 2 = true := by decide
example : overdue 3 2 = true := by decide
example : within 2 2 = specWithin 2 2 := within_agrees 2 2
example : (within 3 2 = true ↔ overdue 3 2 = false) := within_complement 3 2
example : within 2 2 = true ∧ overdue 2 2 = false := deadline_boundary 2

end JapanTaxLaw.Deadline
