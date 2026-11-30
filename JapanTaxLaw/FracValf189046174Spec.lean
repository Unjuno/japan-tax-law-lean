import JapanTaxLaw.FracValf189046174

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValf189046174

def specApply (base : Nat) : Nat := base * 40 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValf189046174
