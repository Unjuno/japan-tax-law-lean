import JapanTaxLaw.FracVal77c075be2e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal77c075be2e

def specApply (base : Nat) : Nat := base * 1 / 5

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal77c075be2e
