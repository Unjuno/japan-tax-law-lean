import JapanTaxLaw.DecMulta8c2576882

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMulta8c2576882

def specApply (base : Nat) : Nat := base * 6 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMulta8c2576882
