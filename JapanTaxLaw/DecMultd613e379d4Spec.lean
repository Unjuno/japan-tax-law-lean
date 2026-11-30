import JapanTaxLaw.DecMultd613e379d4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd613e379d4

def specApply (base : Nat) : Nat := base * 75 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd613e379d4
