import JapanTaxLaw.FracValda3231686e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValda3231686e

def specApply (base : Nat) : Nat := base * 10 / 21

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValda3231686e
