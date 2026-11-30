import JapanTaxLaw.FracVal2543cfc68e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal2543cfc68e

def specApply (base : Nat) : Nat := base * 10 / 80

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal2543cfc68e
