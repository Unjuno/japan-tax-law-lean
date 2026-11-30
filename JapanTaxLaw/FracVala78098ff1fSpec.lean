import JapanTaxLaw.FracVala78098ff1f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVala78098ff1f

def specApply (base : Nat) : Nat := base * 348 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVala78098ff1f
