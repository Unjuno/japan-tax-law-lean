import JapanTaxLaw.DecMultd77c1e621c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd77c1e621c

def specApply (base : Nat) : Nat := base * 105 / 10000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd77c1e621c
