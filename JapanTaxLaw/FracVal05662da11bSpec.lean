import JapanTaxLaw.FracVal05662da11b

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal05662da11b

def specApply (base : Nat) : Nat := base * 1 / 3

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal05662da11b
