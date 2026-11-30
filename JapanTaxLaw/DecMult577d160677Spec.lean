import JapanTaxLaw.DecMult577d160677

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult577d160677

def specApply (base : Nat) : Nat := base * 4 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult577d160677
