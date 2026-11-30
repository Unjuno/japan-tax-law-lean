import JapanTaxLaw.FracValbace0a06e9

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValbace0a06e9

def specApply (base : Nat) : Nat := base * 10 / 22

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValbace0a06e9
