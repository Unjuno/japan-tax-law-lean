import JapanTaxLaw.DecMult1c89be176f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult1c89be176f

def specApply (base : Nat) : Nat := base * 105 / 10000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult1c89be176f
