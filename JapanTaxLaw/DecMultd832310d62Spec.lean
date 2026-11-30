import JapanTaxLaw.DecMultd832310d62

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd832310d62

def specApply (base : Nat) : Nat := base * 95 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd832310d62
