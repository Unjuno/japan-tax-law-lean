import JapanTaxLaw.FracVal880f99c56e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal880f99c56e

def specApply (base : Nat) : Nat := base * 10 / 17

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal880f99c56e
