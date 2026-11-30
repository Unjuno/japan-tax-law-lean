import JapanTaxLaw.DecMultae7a93f2f9

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultae7a93f2f9

def specApply (base : Nat) : Nat := base * 1 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultae7a93f2f9
