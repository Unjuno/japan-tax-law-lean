import JapanTaxLaw.FracValc9c27ee5a4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc9c27ee5a4

def specApply (base : Nat) : Nat := base * 100 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc9c27ee5a4
