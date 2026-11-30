import JapanTaxLaw.FracVal229fe931fe

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal229fe931fe

def specApply (base : Nat) : Nat := base * 62 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal229fe931fe
