import JapanTaxLaw.FracVale8cda8f3fe

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVale8cda8f3fe

def specApply (base : Nat) : Nat := base * 10 / 21

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVale8cda8f3fe
