import JapanTaxLaw.FracVal050ac35191

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal050ac35191

def specApply (base : Nat) : Nat := base * 50 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal050ac35191
