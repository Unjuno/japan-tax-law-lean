import JapanTaxLaw.DecMult0a0868b177

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult0a0868b177

def specApply (base : Nat) : Nat := base * 95 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult0a0868b177
