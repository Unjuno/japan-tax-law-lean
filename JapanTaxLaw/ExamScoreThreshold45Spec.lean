import JapanTaxLaw.ExamScoreThreshold45

/-! Independent spec: reduce 45/100 to its lowest terms 9/20. The universal
bridge uses elementary multiplication cancellation (no `omega`, no choice). -/
namespace JapanTaxLaw.ExamScoreThreshold45

@[reducible] def specAtLeast45Percent (total score : Nat) : Prop :=
  9 * total <= 20 * score

theorem agreeAtLeast45Percent (total score : Nat) :
    specAtLeast45Percent total score ↔ atLeast45Percent total score := by
  unfold specAtLeast45Percent atLeast45Percent
  constructor
  · intro h
    have h' : 5 * (9 * total) <= 5 * (20 * score) := Nat.mul_le_mul_left 5 h
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'
  · intro h
    have h' : 5 * (9 * total) <= 5 * (20 * score) := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
    exact Nat.le_of_mul_le_mul_left h' (by decide : 0 < 5)

end JapanTaxLaw.ExamScoreThreshold45
