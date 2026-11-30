import JapanTaxLaw.FracVal913e3e0e86

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal913e3e0e86

def specApply (base : Nat) : Nat := base * 60 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal913e3e0e86
