import JapanTaxLaw.FracVal9eb23839ac

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal9eb23839ac

def specApply (base : Nat) : Nat := base * 60 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal9eb23839ac
