import JapanTaxLaw.FracVale68d1257ad

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVale68d1257ad

def specApply (base : Nat) : Nat := base * 10 / 22

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVale68d1257ad
