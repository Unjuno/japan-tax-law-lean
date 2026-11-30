import JapanTaxLaw.FracVal6ff901eb7d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal6ff901eb7d

def specApply (base : Nat) : Nat := base * 1 / 2

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal6ff901eb7d
