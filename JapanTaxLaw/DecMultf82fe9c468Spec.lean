import JapanTaxLaw.DecMultf82fe9c468

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultf82fe9c468

def specApply (base : Nat) : Nat := base * 6 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultf82fe9c468
