import JapanTaxLaw.FracValb8ff6876cb

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValb8ff6876cb

def specApply (base : Nat) : Nat := base * 1 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValb8ff6876cb
