import JapanTaxLaw.FracVala7459b5f9d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVala7459b5f9d

def specApply (base : Nat) : Nat := base * 15 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVala7459b5f9d
