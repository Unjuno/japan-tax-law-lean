import JapanTaxLaw.DecMultbdb3ab9179

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultbdb3ab9179

def specApply (base : Nat) : Nat := base * 25 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultbdb3ab9179
