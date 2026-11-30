import JapanTaxLaw.FracVal8932d071c4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8932d071c4

def specApply (base : Nat) : Nat := base * 30 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8932d071c4
