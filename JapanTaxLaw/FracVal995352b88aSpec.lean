import JapanTaxLaw.FracVal995352b88a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal995352b88a

def specApply (base : Nat) : Nat := base * 23 / 67

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal995352b88a
