import JapanTaxLaw.FracValcafd5711c5

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValcafd5711c5

def specApply (base : Nat) : Nat := base * 40 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValcafd5711c5
