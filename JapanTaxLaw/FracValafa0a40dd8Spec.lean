import JapanTaxLaw.FracValafa0a40dd8

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValafa0a40dd8

def specApply (base : Nat) : Nat := base * 1 / 2

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValafa0a40dd8
