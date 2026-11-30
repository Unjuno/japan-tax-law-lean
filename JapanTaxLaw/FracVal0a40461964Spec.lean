import JapanTaxLaw.FracVal0a40461964

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0a40461964

def specApply (base : Nat) : Nat := base * 10 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0a40461964
