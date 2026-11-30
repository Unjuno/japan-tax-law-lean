import JapanTaxLaw.FracVal0f7aaac7a2

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0f7aaac7a2

def specApply (base : Nat) : Nat := base * 10 / 12

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0f7aaac7a2
