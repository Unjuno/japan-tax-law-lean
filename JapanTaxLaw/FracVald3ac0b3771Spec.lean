import JapanTaxLaw.FracVald3ac0b3771

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVald3ac0b3771

def specApply (base : Nat) : Nat := base * 22 / 78

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVald3ac0b3771
