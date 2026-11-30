import JapanTaxLaw.FracValff8025ff4c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValff8025ff4c

def specApply (base : Nat) : Nat := base * 416 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValff8025ff4c
