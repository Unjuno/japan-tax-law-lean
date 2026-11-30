import JapanTaxLaw.FracVal15f751c5f6

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal15f751c5f6

def specApply (base : Nat) : Nat := base * 108 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal15f751c5f6
