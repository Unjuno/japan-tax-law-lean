import JapanTaxLaw.FracVal07088dcf8e

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.FracVal07088dcf8e

def specApply (base : Nat) : Nat := base * 946 / 1000

theorem agree (base : Nat) : specApply base = applyFraction base := by
  rfl

end JapanTaxLaw.FracVal07088dcf8e
