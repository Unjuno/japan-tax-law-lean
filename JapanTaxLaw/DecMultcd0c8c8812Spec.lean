import JapanTaxLaw.DecMultcd0c8c8812

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultcd0c8c8812

def specApply (base : Nat) : Nat := base * 21 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultcd0c8c8812
