import JapanTaxLaw.FracVal2540c35aae

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal2540c35aae

def specApply (base : Nat) : Nat := base * 892 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal2540c35aae
