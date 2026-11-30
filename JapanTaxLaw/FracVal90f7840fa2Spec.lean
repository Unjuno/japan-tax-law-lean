import JapanTaxLaw.FracVal90f7840fa2

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal90f7840fa2

def specApply (base : Nat) : Nat := base * 942 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal90f7840fa2
