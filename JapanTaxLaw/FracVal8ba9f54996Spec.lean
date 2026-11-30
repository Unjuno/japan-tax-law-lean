import JapanTaxLaw.FracVal8ba9f54996

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal8ba9f54996

def specApply (base : Nat) : Nat := base * 70 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal8ba9f54996
