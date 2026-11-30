import JapanTaxLaw.FracVal5c9909e73d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5c9909e73d

def specApply (base : Nat) : Nat := base * 3 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5c9909e73d
