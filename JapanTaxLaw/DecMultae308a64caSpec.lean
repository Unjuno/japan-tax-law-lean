import JapanTaxLaw.DecMultae308a64ca

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultae308a64ca

def specApply (base : Nat) : Nat := base * 15 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultae308a64ca
