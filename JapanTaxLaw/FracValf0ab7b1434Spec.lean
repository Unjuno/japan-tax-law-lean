import JapanTaxLaw.FracValf0ab7b1434

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValf0ab7b1434

def specApply (base : Nat) : Nat := base * 20 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValf0ab7b1434
