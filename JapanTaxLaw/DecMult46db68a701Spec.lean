import JapanTaxLaw.DecMult46db68a701

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult46db68a701

def specApply (base : Nat) : Nat := base * 114 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult46db68a701
