import JapanTaxLaw.DecMult332541733e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult332541733e

def specApply (base : Nat) : Nat := base * 25 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult332541733e
