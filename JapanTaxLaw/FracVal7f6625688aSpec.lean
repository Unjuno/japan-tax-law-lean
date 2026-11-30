import JapanTaxLaw.FracVal7f6625688a

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal7f6625688a

def specApply (base : Nat) : Nat := base * 85 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal7f6625688a
