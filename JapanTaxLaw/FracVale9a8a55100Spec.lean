import JapanTaxLaw.FracVale9a8a55100

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVale9a8a55100

def specApply (base : Nat) : Nat := base * 20 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVale9a8a55100
