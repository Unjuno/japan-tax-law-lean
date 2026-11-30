import JapanTaxLaw.FracVal382a53f798

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal382a53f798

def specApply (base : Nat) : Nat := base * 6 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal382a53f798
