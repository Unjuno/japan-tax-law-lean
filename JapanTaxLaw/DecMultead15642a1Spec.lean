import JapanTaxLaw.DecMultead15642a1

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultead15642a1

def specApply (base : Nat) : Nat := base * 21 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultead15642a1
