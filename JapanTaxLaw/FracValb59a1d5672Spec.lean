import JapanTaxLaw.FracValb59a1d5672

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValb59a1d5672

def specApply (base : Nat) : Nat := base * 10 / 17

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValb59a1d5672
