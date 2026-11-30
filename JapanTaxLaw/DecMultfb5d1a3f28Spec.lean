import JapanTaxLaw.DecMultfb5d1a3f28

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultfb5d1a3f28

def specApply (base : Nat) : Nat := base * 95 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultfb5d1a3f28
