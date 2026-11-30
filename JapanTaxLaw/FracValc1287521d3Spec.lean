import JapanTaxLaw.FracValc1287521d3

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc1287521d3

def specApply (base : Nat) : Nat := base * 90 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc1287521d3
