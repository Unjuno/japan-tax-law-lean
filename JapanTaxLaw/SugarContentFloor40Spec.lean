import JapanTaxLaw.SugarContentFloor40

/-! Independent spec: reduce 40/100 to lowest terms 2/5. The universal bridge
uses elementary multiplication cancellation (no `omega`, no choice). -/
namespace JapanTaxLaw.SugarContentFloor40

@[reducible] def specAtLeast40Percent (total sugar : Nat) : Prop :=
  2 * total <= 5 * sugar

theorem agreeAtLeast40Percent (total sugar : Nat) :
    specAtLeast40Percent total sugar ↔ atLeast40Percent total sugar := by
  unfold specAtLeast40Percent atLeast40Percent
  constructor
  · intro h
    have h' : 20 * (2 * total) <= 20 * (5 * sugar) := Nat.mul_le_mul_left 20 h
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h'
  · intro h
    have h' : 20 * (2 * total) <= 20 * (5 * sugar) := by
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
    exact Nat.le_of_mul_le_mul_left h' (by decide : 0 < 20)

end JapanTaxLaw.SugarContentFloor40
