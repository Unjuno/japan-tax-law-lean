import JapanTaxLaw.FracVal4b1c537da0

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal4b1c537da0

def specApply (base : Nat) : Nat := base * 50 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal4b1c537da0
