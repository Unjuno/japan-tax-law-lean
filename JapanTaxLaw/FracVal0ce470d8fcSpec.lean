import JapanTaxLaw.FracVal0ce470d8fc

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal0ce470d8fc

def specApply (base : Nat) : Nat := base * 30 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal0ce470d8fc
