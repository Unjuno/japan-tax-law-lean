import JapanTaxLaw.FracValbe7446eb45

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValbe7446eb45

def specApply (base : Nat) : Nat := base * 5 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValbe7446eb45
