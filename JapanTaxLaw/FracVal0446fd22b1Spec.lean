import JapanTaxLaw.FracVal0446fd22b1

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0446fd22b1

def specApply (base : Nat) : Nat := base * 108 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0446fd22b1
