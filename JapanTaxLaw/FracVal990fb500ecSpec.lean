import JapanTaxLaw.FracVal990fb500ec

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal990fb500ec

def specApply (base : Nat) : Nat := base * 55 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal990fb500ec
