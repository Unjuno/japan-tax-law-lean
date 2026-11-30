import JapanTaxLaw.DecMult51f5a7cd38

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMult51f5a7cd38

def specApply (base : Nat) : Nat := base * 30 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMult51f5a7cd38
