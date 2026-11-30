import JapanTaxLaw.FracVal1d13edc7a3

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1d13edc7a3

def specApply (base : Nat) : Nat := base * 10 / 12

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1d13edc7a3
