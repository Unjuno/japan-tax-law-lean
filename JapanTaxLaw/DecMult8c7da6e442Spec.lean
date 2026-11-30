import JapanTaxLaw.DecMult8c7da6e442

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult8c7da6e442

def specApply (base : Nat) : Nat := base * 5 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult8c7da6e442
