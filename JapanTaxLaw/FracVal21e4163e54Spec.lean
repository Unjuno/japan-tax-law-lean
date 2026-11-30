import JapanTaxLaw.FracVal21e4163e54

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal21e4163e54

def specApply (base : Nat) : Nat := base * 1 / 2

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal21e4163e54
