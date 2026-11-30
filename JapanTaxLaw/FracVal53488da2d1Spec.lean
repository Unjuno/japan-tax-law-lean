import JapanTaxLaw.FracVal53488da2d1

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal53488da2d1

def specApply (base : Nat) : Nat := base * 3 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal53488da2d1
