import JapanTaxLaw.DecMult299b0f6547

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult299b0f6547

def specApply (base : Nat) : Nat := base * 2 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult299b0f6547
