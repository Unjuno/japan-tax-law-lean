import JapanTaxLaw.FracVal7aa7b990b5

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal7aa7b990b5

def specApply (base : Nat) : Nat := base * 5 / 85

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal7aa7b990b5
