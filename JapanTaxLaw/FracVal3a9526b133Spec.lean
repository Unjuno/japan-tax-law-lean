import JapanTaxLaw.FracVal3a9526b133

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal3a9526b133

def specApply (base : Nat) : Nat := base * 60 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal3a9526b133
