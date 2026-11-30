import JapanTaxLaw.DecMulte159ec6750

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMulte159ec6750

def specApply (base : Nat) : Nat := base * 21 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMulte159ec6750
