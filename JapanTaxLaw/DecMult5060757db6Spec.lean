import JapanTaxLaw.DecMult5060757db6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult5060757db6

def specApply (base : Nat) : Nat := base * 25 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult5060757db6
