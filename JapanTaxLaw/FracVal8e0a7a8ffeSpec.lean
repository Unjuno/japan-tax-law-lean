import JapanTaxLaw.FracVal8e0a7a8ffe

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8e0a7a8ffe

def specApply (base : Nat) : Nat := base * 3 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8e0a7a8ffe
