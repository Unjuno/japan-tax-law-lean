import JapanTaxLaw.DecMult3388e882d6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult3388e882d6

def specApply (base : Nat) : Nat := base * 21 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult3388e882d6
