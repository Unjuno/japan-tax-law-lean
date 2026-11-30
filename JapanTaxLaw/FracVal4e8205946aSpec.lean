import JapanTaxLaw.FracVal4e8205946a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal4e8205946a

def specApply (base : Nat) : Nat := base * 9 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal4e8205946a
