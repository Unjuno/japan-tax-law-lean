import JapanTaxLaw.FracValeec1e29615

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValeec1e29615

def specApply (base : Nat) : Nat := base * 45 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValeec1e29615
