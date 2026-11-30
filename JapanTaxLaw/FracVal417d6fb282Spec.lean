import JapanTaxLaw.FracVal417d6fb282

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal417d6fb282

def specApply (base : Nat) : Nat := base * 416 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal417d6fb282
