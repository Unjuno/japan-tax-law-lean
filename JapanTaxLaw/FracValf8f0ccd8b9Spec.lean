import JapanTaxLaw.FracValf8f0ccd8b9

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValf8f0ccd8b9

def specApply (base : Nat) : Nat := base * 3 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValf8f0ccd8b9
