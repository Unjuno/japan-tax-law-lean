import JapanTaxLaw.DecMultd7c505da9a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd7c505da9a

def specApply (base : Nat) : Nat := base * 8 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd7c505da9a
