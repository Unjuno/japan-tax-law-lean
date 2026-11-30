import JapanTaxLaw.FracVald85cc1e85b

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVald85cc1e85b

def specApply (base : Nat) : Nat := base * 10 / 22

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVald85cc1e85b
