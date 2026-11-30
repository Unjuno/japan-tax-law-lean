import JapanTaxLaw.DecMult69a395412e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult69a395412e

def specApply (base : Nat) : Nat := base * 12 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult69a395412e
