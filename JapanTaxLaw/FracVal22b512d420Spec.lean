import JapanTaxLaw.FracVal22b512d420

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal22b512d420

def specApply (base : Nat) : Nat := base * 10 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal22b512d420
