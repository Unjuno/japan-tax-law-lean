import JapanTaxLaw.FracVald53f60b598

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVald53f60b598

def specApply (base : Nat) : Nat := base * 30 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVald53f60b598
