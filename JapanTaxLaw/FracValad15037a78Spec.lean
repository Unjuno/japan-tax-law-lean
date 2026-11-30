import JapanTaxLaw.FracValad15037a78

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValad15037a78

def specApply (base : Nat) : Nat := base * 115 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValad15037a78
