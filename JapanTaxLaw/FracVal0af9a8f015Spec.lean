import JapanTaxLaw.FracVal0af9a8f015

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0af9a8f015

def specApply (base : Nat) : Nat := base * 885 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0af9a8f015
