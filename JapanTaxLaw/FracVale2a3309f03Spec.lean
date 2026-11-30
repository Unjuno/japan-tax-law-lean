import JapanTaxLaw.FracVale2a3309f03

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVale2a3309f03

def specApply (base : Nat) : Nat := base * 892 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVale2a3309f03
