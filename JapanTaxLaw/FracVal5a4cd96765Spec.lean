import JapanTaxLaw.FracVal5a4cd96765

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal5a4cd96765

def specApply (base : Nat) : Nat := base * 5 / 6

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal5a4cd96765
