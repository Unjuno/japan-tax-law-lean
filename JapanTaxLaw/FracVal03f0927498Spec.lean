import JapanTaxLaw.FracVal03f0927498

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal03f0927498

def specApply (base : Nat) : Nat := base * 876 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal03f0927498
