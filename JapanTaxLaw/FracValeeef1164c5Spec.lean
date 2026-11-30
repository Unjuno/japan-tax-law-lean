import JapanTaxLaw.FracValeeef1164c5

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValeeef1164c5

def specApply (base : Nat) : Nat := base * 33 / 57

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValeeef1164c5
