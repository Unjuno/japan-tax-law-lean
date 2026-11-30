import JapanTaxLaw.FracValc983e57f6f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc983e57f6f

def specApply (base : Nat) : Nat := base * 30 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc983e57f6f
