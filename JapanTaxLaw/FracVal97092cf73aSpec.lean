import JapanTaxLaw.FracVal97092cf73a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal97092cf73a

def specApply (base : Nat) : Nat := base * 54 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal97092cf73a
