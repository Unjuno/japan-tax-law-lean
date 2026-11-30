import JapanTaxLaw.FracValffa505e0e9

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValffa505e0e9

def specApply (base : Nat) : Nat := base * 15 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValffa505e0e9
