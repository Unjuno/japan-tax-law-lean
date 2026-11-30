import JapanTaxLaw.FracVal3a988688da

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal3a988688da

def specApply (base : Nat) : Nat := base * 10 / 80

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal3a988688da
