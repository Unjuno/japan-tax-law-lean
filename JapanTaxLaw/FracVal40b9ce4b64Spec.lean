import JapanTaxLaw.FracVal40b9ce4b64

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal40b9ce4b64

def specApply (base : Nat) : Nat := base * 15 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal40b9ce4b64
