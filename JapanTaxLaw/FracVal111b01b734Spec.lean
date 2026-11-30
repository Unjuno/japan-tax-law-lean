import JapanTaxLaw.FracVal111b01b734

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal111b01b734

def specApply (base : Nat) : Nat := base * 45 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal111b01b734
