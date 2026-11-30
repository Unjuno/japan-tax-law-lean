import JapanTaxLaw.FracValb7b3ab6927

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValb7b3ab6927

def specApply (base : Nat) : Nat := base * 2 / 3

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValb7b3ab6927
