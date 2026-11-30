import JapanTaxLaw.FracVal1e007e0c51

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1e007e0c51

def specApply (base : Nat) : Nat := base * 124 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1e007e0c51
