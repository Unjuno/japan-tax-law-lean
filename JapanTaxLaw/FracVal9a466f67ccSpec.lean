import JapanTaxLaw.FracVal9a466f67cc

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal9a466f67cc

def specApply (base : Nat) : Nat := base * 1 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal9a466f67cc
