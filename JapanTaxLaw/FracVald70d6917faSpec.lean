import JapanTaxLaw.FracVald70d6917fa

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVald70d6917fa

def specApply (base : Nat) : Nat := base * 20 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVald70d6917fa
