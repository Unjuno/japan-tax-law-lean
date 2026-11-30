import JapanTaxLaw.FracVala7c3f99ead

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVala7c3f99ead

def specApply (base : Nat) : Nat := base * 10 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVala7c3f99ead
