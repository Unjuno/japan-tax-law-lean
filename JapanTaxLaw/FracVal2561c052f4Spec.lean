import JapanTaxLaw.FracVal2561c052f4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal2561c052f4

def specApply (base : Nat) : Nat := base * 938 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal2561c052f4
