import JapanTaxLaw.FracVal6fa34f7614

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal6fa34f7614

def specApply (base : Nat) : Nat := base * 75 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal6fa34f7614
