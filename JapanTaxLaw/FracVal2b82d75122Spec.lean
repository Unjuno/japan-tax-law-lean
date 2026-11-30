import JapanTaxLaw.FracVal2b82d75122

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal2b82d75122

def specApply (base : Nat) : Nat := base * 3 / 5

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal2b82d75122
