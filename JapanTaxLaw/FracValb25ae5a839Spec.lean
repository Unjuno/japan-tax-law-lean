import JapanTaxLaw.FracValb25ae5a839

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValb25ae5a839

def specApply (base : Nat) : Nat := base * 1 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValb25ae5a839
