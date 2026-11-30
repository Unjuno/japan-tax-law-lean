import JapanTaxLaw.FracVal28c3c83ede

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal28c3c83ede

def specApply (base : Nat) : Nat := base * 9 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal28c3c83ede
