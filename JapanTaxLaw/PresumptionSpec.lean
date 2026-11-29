import JapanTaxLaw.Presumption

/-! Independent spec: an explicit equality test, plus the legal properties that
    a presumption must not override an established fact or a conflict. -/

namespace JapanTaxLaw.Presumption

open JapanTaxLaw

def specPresume (v fallback : Verdict) : Verdict :=
  if v = .unknown then fallback else v

theorem presume_agrees (v fallback : Verdict) : presume v fallback = specPresume v fallback := by
  cases v <;> simp [presume, specPresume, instBEqVerdict]

theorem presume_unknown (fallback : Verdict) : presume .unknown fallback = fallback := by
  rfl

theorem presume_established (v fallback : Verdict) (h : v = .yes ∨ v = .no ∨ v = .conflict) :
    presume v fallback = v := by
  rcases h with h | h | h <;> subst v <;> rfl

theorem presume_idempotent (v fallback : Verdict) :
    presume (presume v fallback) fallback = presume v fallback := by
  cases v <;> cases fallback <;> rfl

theorem presume_resolves_unknown (fallback : Verdict) (h : fallback ≠ .unknown) :
    presume .unknown fallback ≠ .unknown := by
  rw [presume_unknown]
  exact h

end JapanTaxLaw.Presumption
