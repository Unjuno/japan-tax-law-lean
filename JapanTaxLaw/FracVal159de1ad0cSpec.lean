import JapanTaxLaw.FracVal159de1ad0c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal159de1ad0c

def specApply (base : Nat) : Nat := base * 55 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal159de1ad0c
