import JapanTaxLaw.DecMult51d9d76cf2

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult51d9d76cf2

def specApply (base : Nat) : Nat := base * 6 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult51d9d76cf2
