import JapanTaxLaw.FracValc71b53b764

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc71b53b764

def specApply (base : Nat) : Nat := base * 1 / 5

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc71b53b764
