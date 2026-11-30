import JapanTaxLaw.HalfTonPassengerCarClass

/-! Independent spec: inclusive upper bound expressed as a strict successor
bound `scaled < 6`. The bridge uses elementary Nat lemmas only. -/
namespace JapanTaxLaw.HalfTonPassengerCarClass

@[reducible] def specAtMostHalfTon (scaled : Nat) : Prop :=
  scaled < 6

theorem agreeAtMostHalfTon (scaled : Nat) :
    specAtMostHalfTon scaled ↔ atMostHalfTon scaled := by
  unfold specAtMostHalfTon atMostHalfTon halfTonScaled
  constructor
  · intro h
    exact Nat.le_of_lt_succ h
  · intro h
    exact Nat.lt_succ_of_le h

example : specAtMostHalfTon 5 := by decide
example : ¬ specAtMostHalfTon 6 := by decide

end JapanTaxLaw.HalfTonPassengerCarClass
