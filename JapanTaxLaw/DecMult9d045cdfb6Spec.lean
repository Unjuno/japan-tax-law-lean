import JapanTaxLaw.DecMult9d045cdfb6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult9d045cdfb6

def specApply (base : Nat) : Nat := base * 105 / 10000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult9d045cdfb6
