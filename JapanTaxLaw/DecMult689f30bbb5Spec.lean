import JapanTaxLaw.DecMult689f30bbb5

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult689f30bbb5

def specApply (base : Nat) : Nat := base * 105 / 10000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult689f30bbb5
