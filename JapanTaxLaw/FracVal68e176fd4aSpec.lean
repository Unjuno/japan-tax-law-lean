import JapanTaxLaw.FracVal68e176fd4a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal68e176fd4a

def specApply (base : Nat) : Nat := base * 58 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal68e176fd4a
