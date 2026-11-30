import JapanTaxLaw.FracValfff3e8b32a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValfff3e8b32a

def specApply (base : Nat) : Nat := base * 1 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValfff3e8b32a
