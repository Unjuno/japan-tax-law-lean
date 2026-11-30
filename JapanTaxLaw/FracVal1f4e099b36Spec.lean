import JapanTaxLaw.FracVal1f4e099b36

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1f4e099b36

def specApply (base : Nat) : Nat := base * 4 / 10

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1f4e099b36
