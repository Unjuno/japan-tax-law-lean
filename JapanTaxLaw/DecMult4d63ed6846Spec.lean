import JapanTaxLaw.DecMult4d63ed6846

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult4d63ed6846

def specApply (base : Nat) : Nat := base * 4 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult4d63ed6846
