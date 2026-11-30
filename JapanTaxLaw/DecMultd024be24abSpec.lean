import JapanTaxLaw.DecMultd024be24ab

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd024be24ab

def specApply (base : Nat) : Nat := base * 8 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd024be24ab
