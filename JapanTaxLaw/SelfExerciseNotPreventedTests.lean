import JapanTaxLaw.SelfExerciseNotPreventedSpec

namespace JapanTaxLaw.SelfExerciseNotPrevented
example : preventsSelfExercise true = false := by decide
example : preventsSelfExercise false = false := by decide
example : specPrevents true = false := by decide
example : specPrevents false = false := by decide
example : (if preventsSelfExercise true then 1 else 0) = 0 := by decide
example (x : Bool) : preventsSelfExercise x = specPrevents x := agree_not_prevented x
end JapanTaxLaw.SelfExerciseNotPrevented
