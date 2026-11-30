import JapanTaxLaw.FracVal718bfb21ff

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal718bfb21ff

def specApply (base : Nat) : Nat := base * 80 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal718bfb21ff
