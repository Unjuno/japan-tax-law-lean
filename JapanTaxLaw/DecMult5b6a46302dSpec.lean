import JapanTaxLaw.DecMult5b6a46302d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult5b6a46302d

def specApply (base : Nat) : Nat := base * 114 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult5b6a46302d
