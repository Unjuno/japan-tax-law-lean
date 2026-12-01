import JapanTaxLaw.AlcoholContentInterval

/-! Independent spec: inclusive bounds expressed as strict successors
`35 < d ∧ d < 46`. The bridge uses only elementary Nat lemmas. -/
namespace JapanTaxLaw.AlcoholContentInterval

@[reducible] def specInRange (degrees : Nat) : Prop :=
  35 < degrees ∧ degrees < 46

theorem agreeRange (degrees : Nat) : specInRange degrees ↔ inAlcoholRange degrees := by
  unfold specInRange inAlcoholRange lowerDegree upperDegree
  constructor
  · intro h
    constructor
    · exact Nat.succ_le_of_lt h.1
    · exact Nat.le_of_lt_succ h.2
  · intro h
    constructor
    · exact Nat.lt_of_succ_le h.1
    · exact Nat.lt_succ_of_le h.2

end JapanTaxLaw.AlcoholContentInterval
