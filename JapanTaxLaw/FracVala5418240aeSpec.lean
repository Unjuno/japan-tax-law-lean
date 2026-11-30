import JapanTaxLaw.FracVala5418240ae

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVala5418240ae

def specApply (base : Nat) : Nat := base * 10 / 21

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVala5418240ae
