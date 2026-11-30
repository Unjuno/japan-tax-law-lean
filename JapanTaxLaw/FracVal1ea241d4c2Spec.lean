import JapanTaxLaw.FracVal1ea241d4c2

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1ea241d4c2

def specApply (base : Nat) : Nat := base * 25 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1ea241d4c2
