import JapanTaxLaw.FracVal125da2990d

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal125da2990d

def specApply (base : Nat) : Nat := base * 7 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal125da2990d
