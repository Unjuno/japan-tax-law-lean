import JapanTaxLaw.TemporalApplication

/-! Independent spec: select by `effectiveDay <= eventDay` (the complementary
    boundary formulation), with universal before/from theorems. -/

namespace JapanTaxLaw.TemporalApplication

universe u

def specRuleFor {α : Type u} (eventDay effectiveDay : Nat) (oldRule newRule : α) : α :=
  if effectiveDay ≤ eventDay then newRule else oldRule

theorem ruleFor_agrees {α : Type u} [DecidableEq α] (d eff : Nat) (old new : α) :
    ruleFor d eff old new = specRuleFor d eff old new := by
  unfold ruleFor specRuleFor
  by_cases h : d < eff
  · have hn : ¬ eff ≤ d := by omega
    simp [h, hn]
  · have hge : eff ≤ d := by omega
    simp [h, hge]

theorem ruleFor_before {α : Type u} [DecidableEq α] (d eff : Nat) (old new : α)
    (h : d < eff) : ruleFor d eff old new = old := by
  unfold ruleFor
  simp [h]

theorem ruleFor_from {α : Type u} [DecidableEq α] (d eff : Nat) (old new : α)
    (h : eff ≤ d) : ruleFor d eff old new = new := by
  unfold ruleFor
  have hn : ¬ d < eff := Nat.not_lt_of_ge h
  simp [hn]

theorem ruleFor_partition {α : Type u} [DecidableEq α] (d eff : Nat) (old new : α) :
    ruleFor d eff old new = old ∨ ruleFor d eff old new = new := by
  by_cases h : d < eff
  · exact Or.inl (ruleFor_before d eff old new h)
  · exact Or.inr (ruleFor_from d eff old new (by omega))

theorem ruleFor_boundary {α : Type u} [DecidableEq α] (eff : Nat) (old new : α) :
    ruleFor eff eff old new = new :=
  ruleFor_from eff eff old new (by omega)

end JapanTaxLaw.TemporalApplication
