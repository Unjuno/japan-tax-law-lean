import JapanTaxLaw.FracVal08fe31bada

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal08fe31bada

def specApply (base : Nat) : Nat := base * 85 / 100

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal08fe31bada
