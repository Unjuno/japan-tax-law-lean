import JapanTaxLaw.FracVal8a70e5337f

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8a70e5337f

def specApply (base : Nat) : Nat := base * 150 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8a70e5337f
