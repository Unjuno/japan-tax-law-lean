import JapanTaxLaw.DecMult78e488e1cd

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult78e488e1cd

def specApply (base : Nat) : Nat := base * 1 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult78e488e1cd
