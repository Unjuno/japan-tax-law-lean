import JapanTaxLaw.DecMult4f44d6f0f7

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult4f44d6f0f7

def specApply (base : Nat) : Nat := base * 375 / 1000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult4f44d6f0f7
