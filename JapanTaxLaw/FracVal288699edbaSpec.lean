import JapanTaxLaw.FracVal288699edba

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal288699edba

def specApply (base : Nat) : Nat := base * 90 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal288699edba
