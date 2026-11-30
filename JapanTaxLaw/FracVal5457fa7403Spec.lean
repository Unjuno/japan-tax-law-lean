import JapanTaxLaw.FracVal5457fa7403

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5457fa7403

def specApply (base : Nat) : Nat := base * 10 / 12

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5457fa7403
