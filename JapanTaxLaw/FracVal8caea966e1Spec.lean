import JapanTaxLaw.FracVal8caea966e1

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8caea966e1

def specApply (base : Nat) : Nat := base * 6 / 94

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8caea966e1
