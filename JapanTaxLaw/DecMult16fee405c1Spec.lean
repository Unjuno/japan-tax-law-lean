import JapanTaxLaw.DecMult16fee405c1

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult16fee405c1

def specApply (base : Nat) : Nat := base * 7 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult16fee405c1
