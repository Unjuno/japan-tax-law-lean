import JapanTaxLaw.DecMulte6ac8ce147

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMulte6ac8ce147

def specApply (base : Nat) : Nat := base * 7 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMulte6ac8ce147
