import JapanTaxLaw.DecMult4a5b74847b

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult4a5b74847b

def specApply (base : Nat) : Nat := base * 5 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult4a5b74847b
