import JapanTaxLaw.DecMultf1893604b4

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultf1893604b4

def specApply (base : Nat) : Nat := base * 135 / 100

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultf1893604b4
