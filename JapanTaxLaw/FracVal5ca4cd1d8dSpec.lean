import JapanTaxLaw.FracVal5ca4cd1d8d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5ca4cd1d8d

def specApply (base : Nat) : Nat := base * 54 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5ca4cd1d8d
