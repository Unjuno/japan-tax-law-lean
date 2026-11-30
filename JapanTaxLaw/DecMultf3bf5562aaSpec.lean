import JapanTaxLaw.DecMultf3bf5562aa

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultf3bf5562aa

def specApply (base : Nat) : Nat := base * 375 / 1000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultf3bf5562aa
