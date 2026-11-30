import JapanTaxLaw.FracVal577c1efe07

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal577c1efe07

def specApply (base : Nat) : Nat := base * 70 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal577c1efe07
