import JapanTaxLaw.FracValdda6028342

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValdda6028342

def specApply (base : Nat) : Nat := base * 124 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValdda6028342
