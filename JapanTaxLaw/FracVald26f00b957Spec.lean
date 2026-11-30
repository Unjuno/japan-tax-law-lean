import JapanTaxLaw.FracVald26f00b957

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVald26f00b957

def specApply (base : Nat) : Nat := base * 1 / 5

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVald26f00b957
