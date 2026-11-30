import JapanTaxLaw.DecMultd033645405

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.DecMultd033645405

def specApply (base : Nat) : Nat := base * 3 / 10

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.DecMultd033645405
