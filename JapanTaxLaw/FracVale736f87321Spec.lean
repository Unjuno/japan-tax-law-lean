import JapanTaxLaw.FracVale736f87321

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVale736f87321

def specApply (base : Nat) : Nat := base * 55 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVale736f87321
