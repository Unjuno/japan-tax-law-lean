import JapanTaxLaw.FracVal1f9a405322

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1f9a405322

def specApply (base : Nat) : Nat := base * 67 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1f9a405322
