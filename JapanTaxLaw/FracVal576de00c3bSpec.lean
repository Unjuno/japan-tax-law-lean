import JapanTaxLaw.FracVal576de00c3b

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal576de00c3b

def specApply (base : Nat) : Nat := base * 1 / 4

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal576de00c3b
