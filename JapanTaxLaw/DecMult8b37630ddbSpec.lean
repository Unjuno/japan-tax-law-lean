import JapanTaxLaw.DecMult8b37630ddb

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult8b37630ddb

def specApply (base : Nat) : Nat := base * 2 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult8b37630ddb
