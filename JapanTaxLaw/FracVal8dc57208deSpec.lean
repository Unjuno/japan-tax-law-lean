import JapanTaxLaw.FracVal8dc57208de

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8dc57208de

def specApply (base : Nat) : Nat := base * 6 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8dc57208de
