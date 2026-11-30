import JapanTaxLaw.DecMult23df1a3ae7

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult23df1a3ae7

def specApply (base : Nat) : Nat := base * 2 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult23df1a3ae7
