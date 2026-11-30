import JapanTaxLaw.FracValaf00749e76

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValaf00749e76

def specApply (base : Nat) : Nat := base * 1 / 5

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValaf00749e76
