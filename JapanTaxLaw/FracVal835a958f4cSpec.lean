import JapanTaxLaw.FracVal835a958f4c

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal835a958f4c

def specApply (base : Nat) : Nat := base * 80 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal835a958f4c
