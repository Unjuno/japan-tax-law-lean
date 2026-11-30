import JapanTaxLaw.FracVal53af04ee43

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal53af04ee43

def specApply (base : Nat) : Nat := base * 40 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal53af04ee43
