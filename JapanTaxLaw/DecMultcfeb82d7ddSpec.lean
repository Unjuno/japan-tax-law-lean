import JapanTaxLaw.DecMultcfeb82d7dd

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultcfeb82d7dd

def specApply (base : Nat) : Nat := base * 3 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultcfeb82d7dd
