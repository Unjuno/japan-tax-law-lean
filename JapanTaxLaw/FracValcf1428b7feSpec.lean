import JapanTaxLaw.FracValcf1428b7fe

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValcf1428b7fe

def specApply (base : Nat) : Nat := base * 20 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValcf1428b7fe
