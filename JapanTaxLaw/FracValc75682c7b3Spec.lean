import JapanTaxLaw.FracValc75682c7b3

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValc75682c7b3

def specApply (base : Nat) : Nat := base * 892 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValc75682c7b3
