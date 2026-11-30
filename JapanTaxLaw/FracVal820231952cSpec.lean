import JapanTaxLaw.FracVal820231952c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal820231952c

def specApply (base : Nat) : Nat := base * 5 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal820231952c
