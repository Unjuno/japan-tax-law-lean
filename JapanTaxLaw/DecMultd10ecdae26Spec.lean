import JapanTaxLaw.DecMultd10ecdae26

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd10ecdae26

def specApply (base : Nat) : Nat := base * 25 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd10ecdae26
