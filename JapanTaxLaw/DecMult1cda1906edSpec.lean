import JapanTaxLaw.DecMult1cda1906ed

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult1cda1906ed

def specApply (base : Nat) : Nat := base * 7 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult1cda1906ed
