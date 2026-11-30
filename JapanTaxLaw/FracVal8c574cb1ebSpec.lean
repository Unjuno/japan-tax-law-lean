import JapanTaxLaw.FracVal8c574cb1eb

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8c574cb1eb

def specApply (base : Nat) : Nat := base * 55 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8c574cb1eb
