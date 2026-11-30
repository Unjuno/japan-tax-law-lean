import JapanTaxLaw.FracValfaa4bc3125

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValfaa4bc3125

def specApply (base : Nat) : Nat := base * 5 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValfaa4bc3125
