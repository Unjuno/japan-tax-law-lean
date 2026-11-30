import JapanTaxLaw.FracValf726cf85dd

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValf726cf85dd

def specApply (base : Nat) : Nat := base * 50 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValf726cf85dd
