import JapanTaxLaw.FracVal40f9c9e48c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal40f9c9e48c

def specApply (base : Nat) : Nat := base * 57 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal40f9c9e48c
