import JapanTaxLaw.FracValbb2c8a2eca

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValbb2c8a2eca

def specApply (base : Nat) : Nat := base * 2 / 3

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValbb2c8a2eca
