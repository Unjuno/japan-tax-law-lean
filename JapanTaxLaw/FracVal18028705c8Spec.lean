import JapanTaxLaw.FracVal18028705c8

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal18028705c8

def specApply (base : Nat) : Nat := base * 885 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal18028705c8
