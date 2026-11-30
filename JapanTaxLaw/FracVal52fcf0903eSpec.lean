import JapanTaxLaw.FracVal52fcf0903e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal52fcf0903e

def specApply (base : Nat) : Nat := base * 5 / 6

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal52fcf0903e
