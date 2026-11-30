import JapanTaxLaw.FracVal767cbafabf

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal767cbafabf

def specApply (base : Nat) : Nat := base * 20 / 70

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal767cbafabf
