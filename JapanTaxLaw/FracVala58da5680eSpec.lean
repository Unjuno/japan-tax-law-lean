import JapanTaxLaw.FracVala58da5680e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVala58da5680e

def specApply (base : Nat) : Nat := base * 9 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVala58da5680e
