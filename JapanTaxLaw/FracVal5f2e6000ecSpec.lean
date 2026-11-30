import JapanTaxLaw.FracVal5f2e6000ec

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5f2e6000ec

def specApply (base : Nat) : Nat := base * 40 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5f2e6000ec
