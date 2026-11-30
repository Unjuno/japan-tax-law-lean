import JapanTaxLaw.DecMult5355ac9b2d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult5355ac9b2d

def specApply (base : Nat) : Nat := base * 375 / 1000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult5355ac9b2d
