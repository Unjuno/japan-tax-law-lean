import JapanTaxLaw.DecMultfe4e85a802

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultfe4e85a802

def specApply (base : Nat) : Nat := base * 95 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultfe4e85a802
