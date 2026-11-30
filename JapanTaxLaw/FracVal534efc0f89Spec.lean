import JapanTaxLaw.FracVal534efc0f89

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal534efc0f89

def specApply (base : Nat) : Nat := base * 1 / 2

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal534efc0f89
