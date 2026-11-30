import JapanTaxLaw.DecMult44c1f1a800

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult44c1f1a800

def specApply (base : Nat) : Nat := base * 21 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult44c1f1a800
