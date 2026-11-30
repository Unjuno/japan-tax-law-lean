import JapanTaxLaw.FracValad8ee8f326

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValad8ee8f326

def specApply (base : Nat) : Nat := base * 45 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValad8ee8f326
