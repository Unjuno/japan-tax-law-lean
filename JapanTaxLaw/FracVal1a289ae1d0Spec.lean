import JapanTaxLaw.FracVal1a289ae1d0

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1a289ae1d0

def specApply (base : Nat) : Nat := base * 20 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1a289ae1d0
