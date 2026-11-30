import JapanTaxLaw.DecMult34939dd44f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult34939dd44f

def specApply (base : Nat) : Nat := base * 4 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult34939dd44f
