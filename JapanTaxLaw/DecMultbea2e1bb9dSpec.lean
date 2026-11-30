import JapanTaxLaw.DecMultbea2e1bb9d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultbea2e1bb9d

def specApply (base : Nat) : Nat := base * 3 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultbea2e1bb9d
