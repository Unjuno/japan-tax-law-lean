import JapanTaxLaw.FracVal3742b1e010

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal3742b1e010

def specApply (base : Nat) : Nat := base * 10 / 21

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal3742b1e010
