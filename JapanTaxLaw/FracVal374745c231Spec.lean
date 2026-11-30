import JapanTaxLaw.FracVal374745c231

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal374745c231

def specApply (base : Nat) : Nat := base * 5 / 85

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal374745c231
