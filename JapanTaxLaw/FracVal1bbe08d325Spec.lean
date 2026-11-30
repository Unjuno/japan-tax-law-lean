import JapanTaxLaw.FracVal1bbe08d325

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal1bbe08d325

def specApply (base : Nat) : Nat := base * 23 / 67

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal1bbe08d325
