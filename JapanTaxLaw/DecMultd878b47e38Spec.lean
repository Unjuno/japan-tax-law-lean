import JapanTaxLaw.DecMultd878b47e38

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd878b47e38

def specApply (base : Nat) : Nat := base * 5 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd878b47e38
