import JapanTaxLaw.FracVal5bc80e7340

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5bc80e7340

def specApply (base : Nat) : Nat := base * 10 / 22

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5bc80e7340
