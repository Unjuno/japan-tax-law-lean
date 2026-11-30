import JapanTaxLaw.DecMult6b4b5206e4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult6b4b5206e4

def specApply (base : Nat) : Nat := base * 8 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult6b4b5206e4
