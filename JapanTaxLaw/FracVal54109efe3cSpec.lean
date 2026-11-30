import JapanTaxLaw.FracVal54109efe3c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal54109efe3c

def specApply (base : Nat) : Nat := base * 1 / 3

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal54109efe3c
