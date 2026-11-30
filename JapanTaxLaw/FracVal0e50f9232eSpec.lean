import JapanTaxLaw.FracVal0e50f9232e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0e50f9232e

def specApply (base : Nat) : Nat := base * 3 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0e50f9232e
