import JapanTaxLaw.DecMult3127ea9177

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult3127ea9177

def specApply (base : Nat) : Nat := base * 375 / 1000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult3127ea9177
