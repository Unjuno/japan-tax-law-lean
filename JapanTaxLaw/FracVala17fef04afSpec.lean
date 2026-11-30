import JapanTaxLaw.FracVala17fef04af

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVala17fef04af

def specApply (base : Nat) : Nat := base * 6 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVala17fef04af
