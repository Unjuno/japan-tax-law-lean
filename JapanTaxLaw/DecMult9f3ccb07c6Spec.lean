import JapanTaxLaw.DecMult9f3ccb07c6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult9f3ccb07c6

def specApply (base : Nat) : Nat := base * 5 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult9f3ccb07c6
