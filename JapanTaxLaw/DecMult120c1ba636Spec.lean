import JapanTaxLaw.DecMult120c1ba636

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult120c1ba636

def specApply (base : Nat) : Nat := base * 25 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult120c1ba636
