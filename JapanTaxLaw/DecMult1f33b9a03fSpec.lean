import JapanTaxLaw.DecMult1f33b9a03f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult1f33b9a03f

def specApply (base : Nat) : Nat := base * 3 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult1f33b9a03f
