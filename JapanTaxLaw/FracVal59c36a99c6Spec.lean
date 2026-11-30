import JapanTaxLaw.FracVal59c36a99c6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal59c36a99c6

def specApply (base : Nat) : Nat := base * 75 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal59c36a99c6
