import JapanTaxLaw.DecMult786411b961

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult786411b961

def specApply (base : Nat) : Nat := base * 8 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult786411b961
