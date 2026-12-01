import JapanTaxLaw.CarbonContentCeiling

/-! Independent spec: express the strict ceiling as the inclusive predecessor
`scaled <= 24`. The bridge uses only elementary Nat lemmas, so it introduces
no axioms. -/
namespace JapanTaxLaw.CarbonContentCeiling

@[reducible] def specBelowCeiling (scaled : Nat) : Prop :=
  scaled <= 24

theorem agreeBelowCeiling (scaled : Nat) :
    specBelowCeiling scaled ↔ belowCarbonCeiling scaled := by
  unfold specBelowCeiling belowCarbonCeiling ceilingScaled
  constructor
  · intro h
    exact Nat.lt_succ_of_le h
  · intro h
    exact Nat.le_of_lt_succ h

example : specBelowCeiling 24 := by decide
example : ¬ specBelowCeiling 25 := by decide

end JapanTaxLaw.CarbonContentCeiling
