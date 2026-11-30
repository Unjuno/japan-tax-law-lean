import JapanTaxLaw.DecMult76e37c8e02

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult76e37c8e02

def specApply (base : Nat) : Nat := base * 95 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult76e37c8e02
