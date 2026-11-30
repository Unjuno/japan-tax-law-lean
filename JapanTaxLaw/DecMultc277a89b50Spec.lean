import JapanTaxLaw.DecMultc277a89b50

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultc277a89b50

def specApply (base : Nat) : Nat := base * 285 / 1000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultc277a89b50
