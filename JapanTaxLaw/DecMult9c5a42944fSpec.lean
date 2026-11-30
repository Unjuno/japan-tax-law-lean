import JapanTaxLaw.DecMult9c5a42944f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult9c5a42944f

def specApply (base : Nat) : Nat := base * 135 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult9c5a42944f
