import JapanTaxLaw.FracValfd2f780ffb

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValfd2f780ffb

def specApply (base : Nat) : Nat := base * 108 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValfd2f780ffb
