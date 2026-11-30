import JapanTaxLaw.FracVal5ff6f2eb01

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5ff6f2eb01

def specApply (base : Nat) : Nat := base * 1 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5ff6f2eb01
