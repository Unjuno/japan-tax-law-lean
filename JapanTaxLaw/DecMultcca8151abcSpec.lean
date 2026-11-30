import JapanTaxLaw.DecMultcca8151abc

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultcca8151abc

def specApply (base : Nat) : Nat := base * 7 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultcca8151abc
