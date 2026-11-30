import JapanTaxLaw.FracVal7f6b444f8f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal7f6b444f8f

def specApply (base : Nat) : Nat := base * 10 / 22

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal7f6b444f8f
