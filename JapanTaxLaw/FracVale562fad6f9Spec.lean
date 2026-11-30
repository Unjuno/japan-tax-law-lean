import JapanTaxLaw.FracVale562fad6f9

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVale562fad6f9

def specApply (base : Nat) : Nat := base * 70 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVale562fad6f9
