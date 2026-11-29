import JapanTaxLaw.ExceptionOverride

/-! Independent spec: test the complement of the condition first, plus
    boundary, partition, idempotence and non-vacuity laws. -/

namespace JapanTaxLaw.ExceptionOverride

universe u

def specException {α : Type u} (cond : Bool) (base exceptional : α) : α :=
  if !cond then base else exceptional

theorem exception_agrees {α : Type u} [DecidableEq α] (c : Bool) (b e : α) :
    withException c b e = specException c b e := by
  unfold withException specException
  cases c <;> simp

theorem exception_true {α : Type u} [DecidableEq α] (b e : α) :
    withException true b e = e := by
  unfold withException
  simp

theorem exception_false {α : Type u} [DecidableEq α] (b e : α) :
    withException false b e = b := by
  unfold withException
  simp

theorem exception_partition {α : Type u} [DecidableEq α] (c : Bool) (b e : α) :
    withException c b e = b ∨ withException c b e = e := by
  cases c
  · exact Or.inl (exception_false b e)
  · exact Or.inr (exception_true b e)

theorem exception_idempotent {α : Type u} [DecidableEq α] (c : Bool) (b e : α) :
    withException c (withException c b e) e = withException c b e := by
  cases c
  · simp [withException]
  · simp [withException]

theorem exception_nonvacuous {α : Type u} [DecidableEq α] (c : Bool) (b e : α)
    (h : withException c b e ≠ b) : c = true := by
  cases c
  · simp [withException] at h
  · rfl

end JapanTaxLaw.ExceptionOverride
