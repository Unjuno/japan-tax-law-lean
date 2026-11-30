import JapanTaxLaw.FracValaac35aa5d4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValaac35aa5d4

def specApply (base : Nat) : Nat := base * 946 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValaac35aa5d4
