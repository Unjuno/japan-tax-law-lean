import JapanTaxLaw.FracVal11da07cfe3

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal11da07cfe3

def specApply (base : Nat) : Nat := base * 10 / 21

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal11da07cfe3
