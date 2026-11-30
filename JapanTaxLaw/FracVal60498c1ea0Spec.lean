import JapanTaxLaw.FracVal60498c1ea0

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal60498c1ea0

def specApply (base : Nat) : Nat := base * 50 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal60498c1ea0
