import JapanTaxLaw.FracVal91c11b40ec

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal91c11b40ec

def specApply (base : Nat) : Nat := base * 15 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal91c11b40ec
