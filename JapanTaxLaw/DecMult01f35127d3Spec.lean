import JapanTaxLaw.DecMult01f35127d3

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult01f35127d3

def specApply (base : Nat) : Nat := base * 7 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult01f35127d3
