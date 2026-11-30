import JapanTaxLaw.FracVal675b3eb60e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal675b3eb60e

def specApply (base : Nat) : Nat := base * 1 / 2

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal675b3eb60e
