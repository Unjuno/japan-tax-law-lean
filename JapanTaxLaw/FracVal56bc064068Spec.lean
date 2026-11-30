import JapanTaxLaw.FracVal56bc064068

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal56bc064068

def specApply (base : Nat) : Nat := base * 2 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal56bc064068
