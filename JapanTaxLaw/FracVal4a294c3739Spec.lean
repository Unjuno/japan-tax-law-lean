import JapanTaxLaw.FracVal4a294c3739

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal4a294c3739

def specApply (base : Nat) : Nat := base * 1 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal4a294c3739
