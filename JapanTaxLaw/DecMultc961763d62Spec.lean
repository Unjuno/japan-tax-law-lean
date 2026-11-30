import JapanTaxLaw.DecMultc961763d62

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultc961763d62

def specApply (base : Nat) : Nat := base * 375 / 1000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultc961763d62
