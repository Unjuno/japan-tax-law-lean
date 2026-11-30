import JapanTaxLaw.FracVal4d733dcdf8

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal4d733dcdf8

def specApply (base : Nat) : Nat := base * 10 / 17

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal4d733dcdf8
