import JapanTaxLaw.FracVal44105858e5

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal44105858e5

def specApply (base : Nat) : Nat := base * 10 / 12

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal44105858e5
