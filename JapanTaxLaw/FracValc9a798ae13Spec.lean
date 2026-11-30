import JapanTaxLaw.FracValc9a798ae13

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc9a798ae13

def specApply (base : Nat) : Nat := base * 9 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc9a798ae13
