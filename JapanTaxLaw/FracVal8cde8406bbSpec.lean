import JapanTaxLaw.FracVal8cde8406bb

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8cde8406bb

def specApply (base : Nat) : Nat := base * 7 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8cde8406bb
