import JapanTaxLaw.DecMult4714b860e2

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult4714b860e2

def specApply (base : Nat) : Nat := base * 2 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult4714b860e2
