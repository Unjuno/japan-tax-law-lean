import JapanTaxLaw.DecMult6ed566f80f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult6ed566f80f

def specApply (base : Nat) : Nat := base * 8 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult6ed566f80f
