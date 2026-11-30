import JapanTaxLaw.FracVal0effeca803

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0effeca803

def specApply (base : Nat) : Nat := base * 7 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0effeca803
