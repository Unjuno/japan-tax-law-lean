import JapanTaxLaw.FracVal92633802ae

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal92633802ae

def specApply (base : Nat) : Nat := base * 90 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal92633802ae
