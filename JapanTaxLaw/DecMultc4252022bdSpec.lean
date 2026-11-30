import JapanTaxLaw.DecMultc4252022bd

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultc4252022bd

def specApply (base : Nat) : Nat := base * 104475 / 10000000

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultc4252022bd
