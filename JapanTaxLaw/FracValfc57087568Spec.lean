import JapanTaxLaw.FracValfc57087568

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracValfc57087568

def specApply (base : Nat) : Nat := base * 2 / 3

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracValfc57087568
