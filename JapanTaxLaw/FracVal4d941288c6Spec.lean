import JapanTaxLaw.FracVal4d941288c6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal4d941288c6

def specApply (base : Nat) : Nat := base * 15 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal4d941288c6
