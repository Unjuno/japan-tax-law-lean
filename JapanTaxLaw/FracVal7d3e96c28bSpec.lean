import JapanTaxLaw.FracVal7d3e96c28b

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal7d3e96c28b

def specApply (base : Nat) : Nat := base * 876 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal7d3e96c28b
